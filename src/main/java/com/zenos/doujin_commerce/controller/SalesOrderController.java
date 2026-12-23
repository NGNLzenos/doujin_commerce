package com.zenos.doujin_commerce.controller;

import com.zenos.doujin_commerce.entity.SalesOrder;
import com.zenos.doujin_commerce.service.SalesOrderService;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/orders")
public class SalesOrderController {

    private final SalesOrderService service;

    public SalesOrderController(SalesOrderService service) {
        this.service = service;
    }

    @GetMapping
    public List<SalesOrder> findAll() {
        return service.findAll();
    }

    @GetMapping("/{id}")
    public SalesOrder findById(@PathVariable("id") Long id) {
        return service.findById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public SalesOrder create(@RequestBody SalesOrder salesOrder) {
        return service.create(salesOrder);
    }

    @PutMapping("/{id}")
    public SalesOrder update(@PathVariable("id") Long id, @RequestBody SalesOrder salesOrder) {
        return service.update(id, salesOrder);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable("id") Long id) {
        service.delete(id);
    }
}
