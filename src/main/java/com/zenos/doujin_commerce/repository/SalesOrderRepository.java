package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.SalesOrder;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SalesOrderRepository extends JpaRepository<SalesOrder, Long> {
}
