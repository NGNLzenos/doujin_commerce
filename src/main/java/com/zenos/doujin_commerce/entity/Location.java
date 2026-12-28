package com.zenos.doujin_commerce.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "locations")
@Getter
@Setter
public class Location {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "location_id")
    private Long locationId;

    @Column(name = "location_name", nullable = false, length = 150)
    private String locationName;

    @Column(name = "location_type", nullable = false, length = 30)
    private String locationType;

    @Column(name = "status", nullable = false, length = 20)
    private String status;
}