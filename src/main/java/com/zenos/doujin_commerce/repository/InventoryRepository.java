package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.Inventory;
import org.springframework.data.jpa.repository.JpaRepository;

public interface InventoryRepository extends JpaRepository<Inventory, Long> {
}