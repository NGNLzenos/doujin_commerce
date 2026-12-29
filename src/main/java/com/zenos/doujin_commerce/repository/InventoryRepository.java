package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.Inventory;
import jakarta.persistence.LockModeType;
import org.springframework.data.domain.Page;                
import org.springframework.data.domain.Pageable;            
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface InventoryRepository extends JpaRepository<Inventory, Long> {

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("select i from Inventory i where i.variantId = :variantId and i.locationId = :locationId")
    Optional<Inventory> findForUpdate(@Param("variantId") Long variantId,
                                      @Param("locationId") Long locationId);

    interface LowStock {
        String getLocationName();
        String getSku();
        String getVariantName();
        Integer getAvailable();
    }

    @Query("""
        SELECT l.locationName AS locationName,
               v.sku AS sku,
               v.variantName AS variantName,
               (i.quantity - i.reservedQuantity) AS available
        FROM Inventory i
        JOIN ProductVariant v ON v.variantId = i.variantId
        JOIN Location l ON l.locationId = i.locationId
        WHERE l.locationType = 'WAREHOUSE'
          AND (i.quantity - i.reservedQuantity) < :threshold
        ORDER BY (i.quantity - i.reservedQuantity)
    """)
    List<LowStock> findLowStock(@Param("threshold") int threshold);

    @Query("""
        SELECT i FROM Inventory i
        WHERE (:locationId IS NULL OR i.locationId = :locationId)
          AND (:keyword IS NULL OR i.variantId IN (
                SELECT v.variantId FROM ProductVariant v
                WHERE v.sku LIKE CONCAT('%', :keyword, '%')))
    """)
    Page<Inventory> search(@Param("locationId") Long locationId,
                           @Param("keyword") String keyword,
                           Pageable pageable);
}