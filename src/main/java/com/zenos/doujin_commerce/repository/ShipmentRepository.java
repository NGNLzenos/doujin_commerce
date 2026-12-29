package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.Shipment;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface ShipmentRepository extends JpaRepository<Shipment, Long> {

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("select s from Shipment s where s.shipmentId = :shipmentId")
    Optional<Shipment> findForUpdate(@Param("shipmentId") Long shipmentId);
}
