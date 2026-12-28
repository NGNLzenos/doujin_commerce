package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.Inventory;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface InventoryRepository extends JpaRepository<Inventory, Long> {

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("select i from Inventory i where i.variantId = :variantId and i.locationId = :locationId")
    Optional<Inventory> findForUpdate(@Param("variantId") Long variantId,
                                      @Param("locationId") Long locationId);
}