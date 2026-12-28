package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.dto.CreateOrderRequest;
import com.zenos.doujin_commerce.entity.*;
import com.zenos.doujin_commerce.repository.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.*;

@Service
public class OrderPlacementService {

    // 示範用固定倍率：日幣 = 台幣定價 × 5
    private static final BigDecimal JPY_RATE = new BigDecimal("5");

    private final SalesOrderRepository orderRepository;
    private final SalesOrderItemRepository itemRepository;
    private final InventoryRepository inventoryRepository;
    private final InventoryTransactionRepository transactionRepository;
    private final ProductVariantRepository variantRepository;
    private final SalesChannelRepository channelRepository;

    public OrderPlacementService(SalesOrderRepository orderRepository,
                                 SalesOrderItemRepository itemRepository,
                                 InventoryRepository inventoryRepository,
                                 InventoryTransactionRepository transactionRepository,
                                 ProductVariantRepository variantRepository,
                                 SalesChannelRepository channelRepository) {
        this.orderRepository = orderRepository;
        this.itemRepository = itemRepository;
        this.inventoryRepository = inventoryRepository;
        this.transactionRepository = transactionRepository;
        this.variantRepository = variantRepository;
        this.channelRepository = channelRepository;
    }

    @Transactional
    public SalesOrder place(CreateOrderRequest request) {
        // ① 查通路，決定幣別
        SalesChannel channel = channelRepository.findById(request.channelId())
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "找不到通路: " + request.channelId()));
        boolean japan = "JP".equals(channel.getCountryCode());

        // ② 合併重複商品，並依 variantId 由小到大排序
        Map<Long, Integer> quantities = new TreeMap<>();
        for (CreateOrderRequest.Item item : request.items()) {
            quantities.merge(item.variantId(), item.quantity(), Integer::sum);
        }

        // ③ 鎖庫存、檢查、扣庫存、算每項金額
        List<SalesOrderItem> items = new ArrayList<>();
        BigDecimal subtotal = BigDecimal.ZERO;
        for (Map.Entry<Long, Integer> entry : quantities.entrySet()) {
            Long variantId = entry.getKey();
            int quantity = entry.getValue();

            ProductVariant variant = variantRepository.findById(variantId)
                    .orElseThrow(() -> new ResponseStatusException(
                            HttpStatus.NOT_FOUND, "找不到商品: " + variantId));
            if (variant.getDefaultPrice() == null) {
                throw new ResponseStatusException(
                        HttpStatus.CONFLICT, variant.getSku() + " 尚未定價");
            }

            Inventory inventory = inventoryRepository
                    .findForUpdate(variantId, request.locationId())
                    .orElseThrow(() -> new ResponseStatusException(
                            HttpStatus.CONFLICT, variant.getSku() + " 在此倉庫沒有庫存"));

            int available = inventory.getQuantity() - inventory.getReservedQuantity();
            if (available < quantity) {
                throw new ResponseStatusException(HttpStatus.CONFLICT,
                        variant.getSku() + " 庫存不足，可用 " + available);
            }
            inventory.setQuantity(inventory.getQuantity() - quantity);

            BigDecimal unitPrice = japan
                    ? variant.getDefaultPrice().multiply(JPY_RATE)
                    : variant.getDefaultPrice();
            BigDecimal lineTotal = unitPrice.multiply(BigDecimal.valueOf(quantity));

            SalesOrderItem orderItem = new SalesOrderItem();
            orderItem.setVariantId(variantId);
            orderItem.setQuantity(quantity);
            orderItem.setUnitPrice(unitPrice);
            orderItem.setSubtotal(lineTotal);
            items.add(orderItem);

            subtotal = subtotal.add(lineTotal);
        }

        // ④ 建立訂單
        SalesOrder order = new SalesOrder();
        order.setOrderNumber("SO-" + System.currentTimeMillis()
                + "-" + UUID.randomUUID().toString().substring(0, 4));
        order.setCustomerId(request.customerId());
        order.setChannelId(channel.getChannelId());
        order.setFulfillmentLocationId(request.locationId());
        order.setOrderDate(LocalDateTime.now());
        order.setOrderStatus("COMPLETED");
        order.setPaymentStatus("PAID");
        order.setSubtotal(subtotal);
        order.setTotalAmount(subtotal);
        order.setCurrency(japan ? "JPY" : "TWD");
        SalesOrder saved = orderRepository.save(order);

        // ⑤ 寫明細和流水帳
        for (SalesOrderItem orderItem : items) {
            orderItem.setOrderId(saved.getOrderId());
            itemRepository.save(orderItem);

            InventoryTransaction record = new InventoryTransaction();
            record.setVariantId(orderItem.getVariantId());
            record.setLocationId(request.locationId());
            record.setTransactionType("SALE");
            record.setQuantityChange(-orderItem.getQuantity());
            record.setReferenceType("ORDER");
            record.setReferenceId(saved.getOrderId());
            record.setNote("銷售出庫 " + saved.getOrderNumber());
            transactionRepository.save(record);
        }
        return saved;
    }
}