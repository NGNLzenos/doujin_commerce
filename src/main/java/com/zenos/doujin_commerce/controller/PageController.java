package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
import com.zenos.doujin_commerce.service.InventoryService;
import com.zenos.doujin_commerce.service.SalesOrderService;
import com.zenos.doujin_commerce.service.ShipmentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {

    private final InventoryService inventoryService;
    private final SalesOrderService salesOrderService;
    private final ShipmentService shipmentService;

    public PageController(InventoryService inventoryService,
                          SalesOrderService salesOrderService,
                          ShipmentService shipmentService) {
        this.inventoryService = inventoryService;
        this.salesOrderService = salesOrderService;
        this.shipmentService = shipmentService;
    }

    @PreAuthorize("hasAuthority('INVENTORY_VIEW')")
    @GetMapping("/inventories")
    public String inventories(Model model) {
        model.addAttribute("inventories", inventoryService.findAll());
        return "inventories";
    }

    @PreAuthorize("hasAuthority('ORDER_VIEW')")
    @GetMapping("/orders")
    public String orders(Model model) {
        model.addAttribute("orders", salesOrderService.findAll());
        return "orders";
    }

    @PreAuthorize("hasAuthority('SHIPMENT_VIEW')")
    @GetMapping("/shipments")
    public String shipments(Model model) {
        model.addAttribute("shipments", shipmentService.findAll());
        return "shipments";
    }
}