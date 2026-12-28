package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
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
    public List<Inventory> findAll() {
        return service.findAll();
    }
 
    @PreAuthorize("hasAuthority('INVENTORY_VIEW')")
    @GetMapping("/{id}")
    public Inventory findById(@PathVariable("id") Long id) {
        return service.findById(id);
    }
  
    @PreAuthorize("hasAuthority('INVENTORY_ADJUST')")
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Inventory create(@RequestBody Inventory inventory) {
        return service.create(inventory);
    }

    @PreAuthorize("hasAuthority('INVENTORY_ADJUST')")
    @PutMapping("/{id}")
    public Inventory update(@PathVariable("id") Long id, @RequestBody Inventory inventory) {
        return service.update(id, inventory);
    }

    @PreAuthorize("hasAuthority('INVENTORY_ADJUST')")
    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable("id") Long id) {
        service.delete(id);
    }
}