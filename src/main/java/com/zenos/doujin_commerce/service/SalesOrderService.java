package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.entity.SalesOrder;
import com.zenos.doujin_commerce.repository.SalesOrderRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class SalesOrderService {

    private static final int PAGE_SIZE = 10;

    private final SalesOrderRepository repository;

    public SalesOrderService(SalesOrderRepository repository) {
        this.repository = repository;
    }

    public List<SalesOrder> findAll() {
        return repository.findAll();
    }

    public Page<SalesOrder> search(Long locationId, Long channelId, String status,
                                   LocalDate fromDate, LocalDate toDate, int page) {
        String statusFilter = (status == null || status.isBlank()) ? null : status;
        LocalDateTime from = fromDate == null ? null : fromDate.atStartOfDay();
        LocalDateTime to = toDate == null ? null : toDate.plusDays(1).atStartOfDay();

        Pageable pageable = PageRequest.of(Math.max(page, 0), PAGE_SIZE,
                Sort.by(Sort.Direction.DESC, "orderDate", "orderId"));

        return repository.search(locationId, channelId, statusFilter, from, to, pageable);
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