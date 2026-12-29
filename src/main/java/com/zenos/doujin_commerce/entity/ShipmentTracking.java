package com.zenos.doujin_commerce.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.time.LocalDateTime;

@Entity
@Table(name = "shipment_tracking")
@Getter
@Setter
public class ShipmentTracking {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "tracking_event_id")
    private Long trackingEventId;

    @Column(name = "shipment_id", nullable = false)
    private Long shipmentId;

    @Column(name = "status", nullable = false, length = 30)
    private String status;

    @Column(name = "location_description", length = 200)
    private String locationDescription;

    @Column(name = "description", length = 500)
    private String description;

    @Column(name = "event_time", nullable = false)
    private LocalDateTime eventTime;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private LocalDateTime createdAt;
}