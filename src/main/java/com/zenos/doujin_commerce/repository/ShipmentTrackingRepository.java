package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.ShipmentTracking;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ShipmentTrackingRepository extends JpaRepository<ShipmentTracking, Long> {

    List<ShipmentTracking> findByShipmentIdOrderByEventTimeAscTrackingEventIdAsc(Long shipmentId);
}