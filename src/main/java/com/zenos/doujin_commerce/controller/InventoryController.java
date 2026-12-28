package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
import com.zenos.doujin_commerce.dto.InventoryRequest; 
import com.zenos.doujin_commerce.dto.InventoryResponse;  
import jakarta.validation.Valid;  
import com.zenos.doujin_commerce.entity.Inventory;
import com.zenos.doujin_commerce.service.InventoryService;
import org.springframework.http.HttpStatus;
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
  
    @PreAuthorize("hasAuthority('INVENTORY_ADJUST')")
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public InventoryResponse create(@Valid @RequestBody InventoryRequest request) {
        return InventoryResponse.from(service.create(request.toEntity()));
    }


    @PreAuthorize("hasAuthority('INVENTORY_ADJUST')")
    @PutMapping("/{id}")
    public InventoryResponse update(@PathVariable("id") Long id, @Valid @RequestBody InventoryRequest request) {
        return InventoryResponse.from(service.update(id, request.toEntity()));
    }

    @PreAuthorize("hasAuthority('INVENTORY_ADJUST')")
    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable("id") Long id) {
        service.delete(id);
    }
}