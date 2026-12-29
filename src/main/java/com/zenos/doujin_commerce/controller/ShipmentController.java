package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
import com.zenos.doujin_commerce.dto.CreateShipmentRequest;
import com.zenos.doujin_commerce.dto.ShipmentResponse;
import jakarta.validation.Valid;
import com.zenos.doujin_commerce.service.ShipmentFlowService;
import com.zenos.doujin_commerce.service.ShipmentService;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/shipments")
public class ShipmentController {

    private final ShipmentService service;
    private final ShipmentFlowService flowService;

    public ShipmentController(ShipmentService service, ShipmentFlowService flowService) {
        this.service = service;
        this.flowService = flowService;
    }

    @PreAuthorize("hasAuthority('SHIPMENT_VIEW')")
    @GetMapping
    public List<ShipmentResponse> findAll() {
        return service.findAll().stream()
                .map(ShipmentResponse::from)
                .toList();
    }

    @PreAuthorize("hasAuthority('SHIPMENT_VIEW')")
    @GetMapping("/{id}")
    public ShipmentResponse findById(@PathVariable("id") Long id) {
        return ShipmentResponse.from(service.findById(id));
    }

    @PreAuthorize("hasAuthority('SHIPMENT_EDIT')")
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public ShipmentResponse create(@Valid @RequestBody CreateShipmentRequest request) {
        return ShipmentResponse.from(flowService.create(request));
    }

    @PreAuthorize("hasAuthority('SHIPMENT_EDIT')")
    @PostMapping("/{id}/ship")
    public ShipmentResponse ship(@PathVariable("id") Long id) {
        return ShipmentResponse.from(flowService.ship(id));
    }

    @PreAuthorize("hasAuthority('SHIPMENT_EDIT')")
    @PostMapping("/{id}/receive")
    public ShipmentResponse receive(@PathVariable("id") Long id) {
        return ShipmentResponse.from(flowService.receive(id));
    }
}