package com.zenos.doujin_commerce.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.math.BigDecimal;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "sales_channels")
@Getter
@Setter
public class SalesChannel {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "channel_id")
    private Long channelId;

    @Column(name = "channel_name", nullable = false, unique = true, length = 100)
    private String channelName;

    @Column(name = "channel_type", nullable = false, length = 20)
    private String channelType;

    @JdbcTypeCode(SqlTypes.CHAR)
    @Column(name = "country_code", length = 2)
    private String countryCode;

    @Column(name = "location_id")
    private Long locationId;

    @Column(name = "platform_fee_rate", precision = 5, scale = 2)
    private BigDecimal platformFeeRate;

    @Column(name = "status", nullable = false, length = 20)
    private String status;
}