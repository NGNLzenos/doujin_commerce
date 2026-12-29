package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.dto.CreateShipmentRequest;
import com.zenos.doujin_commerce.entity.*;
import com.zenos.doujin_commerce.repository.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.UUID;

@Service
public class ShipmentFlowService {

    private static final String PENDING = "PENDING";
    private static final String IN_TRANSIT = "IN_TRANSIT";
    private static final String DELIVERED = "DELIVERED";

    private final ShipmentRepository shipmentRepository;
    private final ShipmentItemRepository itemRepository;
    private final ShipmentTrackingRepository trackingRepository;
    private final InventoryRepository inventoryRepository;
    private final InventoryTransactionRepository transactionRepository;
    private final LocationRepository locationRepository;
    private final ProductVariantRepository variantRepository;

    public ShipmentFlowService(ShipmentRepository shipmentRepository,
                               ShipmentItemRepository itemRepository,
                               ShipmentTrackingRepository trackingRepository,
                               InventoryRepository inventoryRepository,
                               InventoryTransactionRepository transactionRepository,
                               LocationRepository locationRepository,
                               ProductVariantRepository variantRepository) {
        this.shipmentRepository = shipmentRepository;
        this.itemRepository = itemRepository;
        this.trackingRepository = trackingRepository;
        this.inventoryRepository = inventoryRepository;
        this.transactionRepository = transactionRepository;
        this.locationRepository = locationRepository;
        this.variantRepository = variantRepository;
    }

    // ① 建立物流單：只登記要運什麼，還不動庫存
    @Transactional
    public Shipment create(CreateShipmentRequest request) {
        if (request.originLocationId().equals(request.destinationLocationId())) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "起點和終點不能相同");
        }
        findLocation(request.originLocationId());
        findLocation(request.destinationLocationId());

        Shipment shipment = new Shipment();
        shipment.setShipmentNumber("SHP-" + System.currentTimeMillis() + "-"
                + UUID.randomUUID().toString().substring(0, 4));
        shipment.setOriginLocationId(request.originLocationId());
        shipment.setDestinationLocationId(request.destinationLocationId());
        shipment.setCarrierName(request.carrierName());
        shipment.setTrackingNumber(request.trackingNumber());
        shipment.setStatus(PENDING);
        shipment.setCurrency(request.currency());
        shipment.setShippingCost(orZero(request.shippingCost()));
        shipment.setCustomsDuty(orZero(request.customsDuty()));
        shipment.setOtherFee(orZero(request.otherFee()));
        shipment.setEstimatedArrivalAt(request.estimatedArrivalAt());
        shipment.setNote(request.note());
        Shipment saved = shipmentRepository.save(shipment);

        Map<Long, Integer> quantities = new TreeMap<>();
        for (CreateShipmentRequest.Item item : request.items()) {
            quantities.merge(item.variantId(), item.quantity(), Integer::sum);
        }
        for (Map.Entry<Long, Integer> entry : quantities.entrySet()) {
            if (!variantRepository.existsById(entry.getKey())) {
                throw new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "找不到商品規格：" + entry.getKey());
            }
            ShipmentItem item = new ShipmentItem();
            item.setShipmentId(saved.getShipmentId());
            item.setVariantId(entry.getKey());
            item.setQuantity(entry.getValue());
            itemRepository.save(item);
        }
        return saved;
    }

    // ② 確認出貨：PENDING → IN_TRANSIT，扣起點庫存
    @Transactional
    public Shipment ship(Long shipmentId) {
        Shipment shipment = lockShipment(shipmentId);
        if (!PENDING.equals(shipment.getStatus())) {
            throw new ResponseStatusException(HttpStatus.CONFLICT,
                    "只有待出貨的物流單能出貨，目前狀態：" + shipment.getStatus());
        }

        for (Map.Entry<Long, Integer> entry : itemQuantities(shipmentId).entrySet()) {
            Long variantId = entry.getKey();
            int quantity = entry.getValue();
            Inventory inventory = inventoryRepository
                    .findForUpdate(variantId, shipment.getOriginLocationId())
                    .orElseThrow(() -> new ResponseStatusException(
                            HttpStatus.CONFLICT, "起點倉沒有商品 " + variantId + " 的庫存"));
            int available = inventory.getQuantity() - inventory.getReservedQuantity();
            if (available < quantity) {
                throw new ResponseStatusException(HttpStatus.CONFLICT,
                        "商品 " + variantId + " 起點倉庫存不足，可用 " + available);
            }
            inventory.setQuantity(inventory.getQuantity() - quantity);
            writeLedger(shipment, variantId, shipment.getOriginLocationId(),
                    "TRANSFER_OUT", -quantity, "調撥出庫 ");
        }

        shipment.setStatus(IN_TRANSIT);
        shipment.setShippedAt(LocalDateTime.now());
        addTracking(shipment, "PICKED_UP", shipment.getOriginLocationId(), "起點倉確認出貨");
        return shipment;
    }

    // ③ 確認簽收：IN_TRANSIT → DELIVERED，加終點庫存
    @Transactional
    public Shipment receive(Long shipmentId) {
        Shipment shipment = lockShipment(shipmentId);
        if (DELIVERED.equals(shipment.getStatus())) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "這張物流單已簽收，不可重複簽收");
        }
        if (!IN_TRANSIT.equals(shipment.getStatus())) {
            throw new ResponseStatusException(HttpStatus.CONFLICT,
                    "只有運送中的物流單能簽收，目前狀態：" + shipment.getStatus());
        }

        for (Map.Entry<Long, Integer> entry : itemQuantities(shipmentId).entrySet()) {
            Long variantId = entry.getKey();
            int quantity = entry.getValue();
            // 終點倉可能還沒放過這個商品，沒有就先開一列
            Inventory inventory = inventoryRepository
                    .findForUpdate(variantId, shipment.getDestinationLocationId())
                    .orElseGet(() -> {
                        Inventory created = new Inventory();
                        created.setVariantId(variantId);
                        created.setLocationId(shipment.getDestinationLocationId());
                        return inventoryRepository.save(created);
                    });
            inventory.setQuantity(inventory.getQuantity() + quantity);
            writeLedger(shipment, variantId, shipment.getDestinationLocationId(),
                    "TRANSFER_IN", quantity, "調撥入庫 ");
        }

        shipment.setStatus(DELIVERED);
        shipment.setArrivedAt(LocalDateTime.now());
        addTracking(shipment, DELIVERED, shipment.getDestinationLocationId(), "終點倉確認簽收入庫");
        return shipment;
    }

    private Shipment lockShipment(Long id) {
        return shipmentRepository.findForUpdate(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Shipment not found: " + id));
    }

    private Location findLocation(Long id) {
        return locationRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "找不到倉庫：" + id));
    }

    // 同商品合併，並依商品編號排序，讓鎖定順序固定
    private Map<Long, Integer> itemQuantities(Long shipmentId) {
        List<ShipmentItem> items = itemRepository.findByShipmentId(shipmentId);
        if (items.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "這張物流單沒有商品明細");
        }
        Map<Long, Integer> quantities = new TreeMap<>();
        for (ShipmentItem item : items) {
            quantities.merge(item.getVariantId(), item.getQuantity(), Integer::sum);
        }
        return quantities;
    }

    private void writeLedger(Shipment shipment, Long variantId, Long locationId,
                             String type, int change, String notePrefix) {
        InventoryTransaction record = new InventoryTransaction();
        record.setVariantId(variantId);
        record.setLocationId(locationId);
        record.setTransactionType(type);
        record.setQuantityChange(change);
        record.setReferenceType("SHIPMENT");
        record.setReferenceId(shipment.getShipmentId());
        record.setNote(notePrefix + shipment.getShipmentNumber());
        transactionRepository.save(record);
    }

    private void addTracking(Shipment shipment, String status, Long locationId, String description) {
        ShipmentTracking event = new ShipmentTracking();
        event.setShipmentId(shipment.getShipmentId());
        event.setStatus(status);
        event.setLocationDescription(findLocation(locationId).getLocationName());
        event.setDescription(description);
        event.setEventTime(LocalDateTime.now());
        trackingRepository.save(event);
    }

    private BigDecimal orZero(BigDecimal value) {
        return value == null ? BigDecimal.ZERO : value;
    }
}