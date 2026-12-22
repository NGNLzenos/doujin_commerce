package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.entity.SalesOrder;
import com.zenos.doujin_commerce.repository.SalesOrderRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@Service
public class SalesOrderService {

    private final SalesOrderRepository repository;

    public SalesOrderService(SalesOrderRepository repository) {
        this.repository = repository;
    }

    public List<SalesOrder> findAll() {
        return repository.findAll();
    }

    public SalesOrder findById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "SalesOrder not found: " + id));
    }

    public SalesOrder create(SalesOrder salesOrder) {
        salesOrder.setOrderId(null);
        return repository.save(salesOrder);
    }

    public SalesOrder update(Long id, SalesOrder salesOrder) {
        findById(id);
        salesOrder.setOrderId(id);
        return repository.save(salesOrder);
    }

    public void delete(Long id) {
        repository.delete(findById(id));
    }
}
