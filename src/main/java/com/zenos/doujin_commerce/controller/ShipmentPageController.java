package com.zenos.doujin_commerce.controller;

import com.zenos.doujin_commerce.entity.Location;
import com.zenos.doujin_commerce.entity.Shipment;
import com.zenos.doujin_commerce.entity.ProductVariant;
import com.zenos.doujin_commerce.repository.LocationRepository;
import com.zenos.doujin_commerce.repository.ProductVariantRepository;
import com.zenos.doujin_commerce.repository.ShipmentItemRepository;
import com.zenos.doujin_commerce.repository.ShipmentTrackingRepository;
import com.zenos.doujin_commerce.service.ShipmentFlowService;
import com.zenos.doujin_commerce.service.ShipmentService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.stream.Collectors;

@Controller
public class ShipmentPageController {

    private final ShipmentService shipmentService;
    private final ShipmentFlowService flowService;
    private final ShipmentItemRepository itemRepository;
    private final ShipmentTrackingRepository trackingRepository;
    private final LocationRepository locationRepository;
    private final ProductVariantRepository variantRepository;

    public ShipmentPageController(ShipmentService shipmentService,
                                  ShipmentFlowService flowService,
                                  ShipmentItemRepository itemRepository,
                                  ShipmentTrackingRepository trackingRepository,
                                  LocationRepository locationRepository,
                                  ProductVariantRepository variantRepository) {
        this.shipmentService = shipmentService;
        this.flowService = flowService;
        this.itemRepository = itemRepository;
        this.trackingRepository = trackingRepository;
        this.locationRepository = locationRepository;
        this.variantRepository = variantRepository;
    }

    @PreAuthorize("hasAuthority('SHIPMENT_VIEW')")
    @GetMapping("/shipments/{id}")
    public String detail(@PathVariable("id") Long id, Model model) {
        Shipment shipment = shipmentService.findById(id);
        model.addAttribute("shipment", shipment);

        // 逾期：還沒簽收、有填預計抵達、而且時間已過
        boolean overdue = !"DELIVERED".equals(shipment.getStatus())
                && shipment.getEstimatedArrivalAt() != null
                && shipment.getEstimatedArrivalAt().isBefore(LocalDateTime.now(ZoneId.of("Asia/Taipei")));
        model.addAttribute("overdue", overdue);
        model.addAttribute("items", itemRepository.findByShipmentId(id));
        model.addAttribute("events",
                trackingRepository.findByShipmentIdOrderByEventTimeAscTrackingEventIdAsc(id));
        model.addAttribute("skuMap", variantRepository.findAll().stream()
                .collect(Collectors.toMap(ProductVariant::getVariantId, ProductVariant::getSku)));
        model.addAttribute("locationMap", locationRepository.findAll().stream()
                .collect(Collectors.toMap(Location::getLocationId, Location::getLocationName)));
        return "shipment-detail";
    }

    @PreAuthorize("hasAuthority('SHIPMENT_EDIT')")
    @PostMapping("/shipments/{id}/ship")
    public String ship(@PathVariable("id") Long id, RedirectAttributes redirect) {
        try {
            flowService.ship(id);
            redirect.addFlashAttribute("success", "已確認出貨");
        } catch (ResponseStatusException e) {
            redirect.addFlashAttribute("error", e.getReason());
        }
        return "redirect:/shipments/" + id;
    }

    @PreAuthorize("hasAuthority('SHIPMENT_EDIT')")
    @PostMapping("/shipments/{id}/receive")
    public String receive(@PathVariable("id") Long id, RedirectAttributes redirect) {
        try {
            flowService.receive(id);
            redirect.addFlashAttribute("success", "已確認簽收入庫");
        } catch (ResponseStatusException e) {
            redirect.addFlashAttribute("error", e.getReason());
        }
        return "redirect:/shipments/" + id;
    }
}