package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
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

    @PreAuthorize("hasAuthority('ORDER_VIEW')")
    @GetMapping
    public List<SalesOrder> findAll() {
        return service.findAll();
    }

    @PreAuthorize("hasAuthority('ORDER_VIEW')")
    @GetMapping("/{id}")
    public SalesOrder findById(@PathVariable("id") Long id) {
        return service.findById(id);
    }

    @PreAuthorize("hasAuthority('ORDER_CREATE')")@PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public SalesOrder create(@RequestBody SalesOrder salesOrder) {
        return service.create(salesOrder);
    }

    @PreAuthorize("hasAuthority('ORDER_EDIT')")
    @PutMapping("/{id}")
    public SalesOrder update(@PathVariable("id") Long id, @RequestBody SalesOrder salesOrder) {
        return service.update(id, salesOrder);
    }

    @PreAuthorize("hasAuthority('ORDER_EDIT')")
    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable("id") Long id) {
        service.delete(id);
    }
}
