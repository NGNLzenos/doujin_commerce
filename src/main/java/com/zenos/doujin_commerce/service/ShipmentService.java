package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.entity.Shipment;
import com.zenos.doujin_commerce.repository.ShipmentRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@Service
public class ShipmentService {

    private final ShipmentRepository repository;

    public ShipmentService(ShipmentRepository repository) {
        this.repository = repository;
    }

    public List<Shipment> findAll() {
        return repository.findAll();
    }

    public Shipment findById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Shipment not found: " + id));
    }

    public Shipment create(Shipment shipment) {
        shipment.setShipmentId(null);
        return repository.save(shipment);
    }

    public Shipment update(Long id, Shipment shipment) {
        findById(id);
        shipment.setShipmentId(id);
        return repository.save(shipment);
    }

    public void delete(Long id) {
        repository.delete(findById(id));
    }
}
