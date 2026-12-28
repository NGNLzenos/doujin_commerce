package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
import com.zenos.doujin_commerce.dto.InventoryResponse;
import com.zenos.doujin_commerce.service.InventoryService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/inventories")
public class InventoryController {

    private final InventoryService service;

    public InventoryController(InventoryService service) {
        this.service = service;
    }

    @PreAuthorize("hasAuthority('INVENTORY_VIEW')")
    @GetMapping
    public List<InventoryResponse> findAll() {
        return service.findAll().stream()
                .map(InventoryResponse::from)
                .toList();
    }

    @PreAuthorize("hasAuthority('INVENTORY_VIEW')")
    @GetMapping("/{id}")
    public InventoryResponse findById(@PathVariable("id") Long id) {
        return InventoryResponse.from(service.findById(id));
    }
}