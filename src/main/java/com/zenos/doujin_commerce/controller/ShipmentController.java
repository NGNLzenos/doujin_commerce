package com.zenos.doujin_commerce.controller;

import com.zenos.doujin_commerce.entity.Shipment;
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

    @GetMapping
    public List<Shipment> findAll() {
        return service.findAll();
    }

    @GetMapping("/{id}")
    public Shipment findById(@PathVariable("id") Long id) {
        return service.findById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Shipment create(@RequestBody Shipment shipment) {
        return service.create(shipment);
    }

    @PutMapping("/{id}")
    public Shipment update(@PathVariable("id") Long id, @RequestBody Shipment shipment) {
        return service.update(id, shipment);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable("id") Long id) {
        service.delete(id);
    }
}
