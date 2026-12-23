package com.zenos.doujin_commerce.controller;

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

    @GetMapping
    public List<Inventory> findAll() {
        return service.findAll();
    }

    @GetMapping("/{id}")
    public Inventory findById(@PathVariable("id") Long id) {
        return service.findById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Inventory create(@RequestBody Inventory inventory) {
        return service.create(inventory);
    }

    @PutMapping("/{id}")
    public Inventory update(@PathVariable("id") Long id, @RequestBody Inventory inventory) {
        return service.update(id, inventory);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable("id") Long id) {
        service.delete(id);
    }
}