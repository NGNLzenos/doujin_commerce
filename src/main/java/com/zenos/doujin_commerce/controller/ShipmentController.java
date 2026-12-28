package com.zenos.doujin_commerce.controller;

import org.springframework.security.access.prepost.PreAuthorize;
import com.zenos.doujin_commerce.dto.ShipmentRequest;
import com.zenos.doujin_commerce.dto.ShipmentResponse;
import jakarta.validation.Valid;
import com.zenos.doujin_commerce.service.ShipmentService;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/shipments")
public class ShipmentController {

    private final ShipmentService service;

    public ShipmentController(ShipmentService service) {
        this.service = service;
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
    public ShipmentResponse create(@Valid @RequestBody ShipmentRequest request) {
        return ShipmentResponse.from(service.create(request.toEntity()));
    }

    @PreAuthorize("hasAuthority('SHIPMENT_EDIT')")
    @PutMapping("/{id}")
    public ShipmentResponse update(@PathVariable("id") Long id,
                                   @Valid @RequestBody ShipmentRequest request) {
        return ShipmentResponse.from(service.update(id, request.toEntity()));
    }

    @PreAuthorize("hasAuthority('SHIPMENT_EDIT')")
    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable("id") Long id) {
        service.delete(id);
    }
}