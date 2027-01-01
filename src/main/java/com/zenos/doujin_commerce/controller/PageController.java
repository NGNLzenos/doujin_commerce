package com.zenos.doujin_commerce.controller;

import com.zenos.doujin_commerce.entity.Inventory;
import com.zenos.doujin_commerce.entity.Location;
import com.zenos.doujin_commerce.entity.ProductVariant;
import com.zenos.doujin_commerce.entity.SalesChannel;
import com.zenos.doujin_commerce.entity.SalesOrder;
import com.zenos.doujin_commerce.repository.LocationRepository;
import com.zenos.doujin_commerce.repository.ProductVariantRepository;
import com.zenos.doujin_commerce.repository.SalesChannelRepository;
import com.zenos.doujin_commerce.service.InventoryService;
import com.zenos.doujin_commerce.service.SalesOrderService;
import com.zenos.doujin_commerce.service.ShipmentService;
import org.springframework.data.domain.Page;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
public class PageController {

    private final InventoryService inventoryService;
    private final SalesOrderService salesOrderService;
    private final ShipmentService shipmentService;
    private final SalesChannelRepository channelRepository;
    private final LocationRepository locationRepository;
    private final ProductVariantRepository variantRepository;

    public PageController(InventoryService inventoryService,
                          SalesOrderService salesOrderService,
                          ShipmentService shipmentService,
                          SalesChannelRepository channelRepository,
                          LocationRepository locationRepository,
                          ProductVariantRepository variantRepository) {
        this.inventoryService = inventoryService;
        this.salesOrderService = salesOrderService;
        this.shipmentService = shipmentService;
        this.channelRepository = channelRepository;
        this.locationRepository = locationRepository;
        this.variantRepository = variantRepository;
    }

    @PreAuthorize("hasAuthority('INVENTORY_VIEW')")
    @GetMapping("/inventories")
    public String inventories(
            @RequestParam(required = false) Long locationId,
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "0") int page,
            Model model) {

        Page<Inventory> result = inventoryService.search(locationId, keyword, page);

        model.addAttribute("inventories", result.getContent());
        model.addAttribute("page", result);
        model.addAttribute("locations", locationRepository.findAll());
        model.addAttribute("locationMap", locationNames());
        model.addAttribute("skuMap", skuNames());
        return "inventories";
    }

    @PreAuthorize("hasAuthority('ORDER_VIEW')")
    @GetMapping("/orders")
    public String orders(
            @RequestParam(required = false) Long locationId,
            @RequestParam(required = false) Long channelId,
            @RequestParam(required = false) String status,
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fromDate,
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate toDate,
            @RequestParam(defaultValue = "0") int page,
            Model model) {

        Page<SalesOrder> result = salesOrderService.search(
                locationId, channelId, status, fromDate, toDate, page);

        model.addAttribute("orders", result.getContent());
        model.addAttribute("page", result);
        model.addAttribute("channels", channelRepository.findAll());
        model.addAttribute("locations", locationRepository.findAll());
        model.addAttribute("locationMap", locationNames());
        model.addAttribute("channelMap", channelNames());
        return "orders";
    }

    @PreAuthorize("hasAuthority('SHIPMENT_VIEW')")
    @GetMapping("/shipments")
    public String shipments(Model model) {
        model.addAttribute("shipments", shipmentService.findAll());
        model.addAttribute("locationMap", locationNames());
        return "shipments";
    }

    // 以下三個方法：把整張表轉成「ID → 名稱」的對照表
    private Map<Long, String> locationNames() {
        return locationRepository.findAll().stream()
                .collect(Collectors.toMap(Location::getLocationId, Location::getLocationName));
    }

    private Map<Long, String> channelNames() {
        return channelRepository.findAll().stream()
                .collect(Collectors.toMap(SalesChannel::getChannelId, SalesChannel::getChannelName));
    }

    private Map<Long, String> skuNames() {
        return variantRepository.findAll().stream()
                .collect(Collectors.toMap(ProductVariant::getVariantId, ProductVariant::getSku));
    }
}