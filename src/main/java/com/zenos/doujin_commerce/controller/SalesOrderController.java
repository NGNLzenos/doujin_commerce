package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
import com.zenos.doujin_commerce.dto.CreateOrderRequest;
import com.zenos.doujin_commerce.dto.SalesOrderResponse;
import jakarta.validation.Valid;
import com.zenos.doujin_commerce.service.OrderPlacementService;
import com.zenos.doujin_commerce.service.SalesOrderService;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/orders")
public class SalesOrderController {

    private final SalesOrderService service;
    private final OrderPlacementService placementService;

    public SalesOrderController(SalesOrderService service,
                                OrderPlacementService placementService) {
        this.service = service;
        this.placementService = placementService;
    }

    @PreAuthorize("hasAuthority('ORDER_VIEW')")
    @GetMapping
    public List<SalesOrderResponse> findAll() {
        return service.findAll().stream()
                .map(SalesOrderResponse::from)
                .toList();
    }

    @PreAuthorize("hasAuthority('ORDER_VIEW')")
    @GetMapping("/{id}")
    public SalesOrderResponse findById(@PathVariable("id") Long id) {
        return SalesOrderResponse.from(service.findById(id));
    }

    @PreAuthorize("hasAuthority('ORDER_CREATE')")
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public SalesOrderResponse create(@Valid @RequestBody CreateOrderRequest request) {
        return SalesOrderResponse.from(placementService.place(request));
    }
}