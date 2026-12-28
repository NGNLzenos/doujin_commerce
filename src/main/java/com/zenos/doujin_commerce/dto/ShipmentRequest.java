package com.zenos.doujin_commerce.dto;

import com.zenos.doujin_commerce.entity.Shipment;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record ShipmentRequest(
        @NotBlank(message = "shipmentNumber 必填")
        @Size(max = 50, message = "shipmentNumber 最多 50 字")
        String shipmentNumber,

        @NotNull(message = "originLocationId 必填")
        @Positive(message = "originLocationId 必須大於 0")
        Long originLocationId,

        @NotNull(message = "destinationLocationId 必填")
        @Positive(message = "destinationLocationId 必須大於 0")
        Long destinationLocationId,

        @Size(max = 100, message = "carrierName 最多 100 字")
        String carrierName,

        @Size(max = 150, message = "trackingNumber 最多 150 字")
        String trackingNumber,

        @NotBlank(message = "status 必填")
        @Size(max = 30, message = "status 最多 30 字")
        String status,

        @NotNull(message = "shippingCost 必填")
        @DecimalMin(value = "0", message = "shippingCost 不可小於 0")
        BigDecimal shippingCost,

        @NotNull(message = "customsDuty 必填")
        @DecimalMin(value = "0", message = "customsDuty 不可小於 0")
        BigDecimal customsDuty,

        @NotNull(message = "otherFee 必填")
        @DecimalMin(value = "0", message = "otherFee 不可小於 0")
        BigDecimal otherFee,

        @NotBlank(message = "currency 必填")
        @Pattern(regexp = "[A-Z]{3}", message = "currency 必須是 3 個大寫字母")
        String currency,

        LocalDateTime shippedAt,

        LocalDateTime estimatedArrivalAt,

        LocalDateTime arrivedAt,

        @Size(max = 500, message = "note 最多 500 字")
        String note
) {
    public Shipment toEntity() {
        Shipment shipment = new Shipment();
        shipment.setShipmentNumber(shipmentNumber);
        shipment.setOriginLocationId(originLocationId);
        shipment.setDestinationLocationId(destinationLocationId);
        shipment.setCarrierName(carrierName);
        shipment.setTrackingNumber(trackingNumber);
        shipment.setStatus(status);
        shipment.setShippingCost(shippingCost);
        shipment.setCustomsDuty(customsDuty);
        shipment.setOtherFee(otherFee);
        shipment.setCurrency(currency);
        shipment.setShippedAt(shippedAt);
        shipment.setEstimatedArrivalAt(estimatedArrivalAt);
        shipment.setArrivedAt(arrivedAt);
        shipment.setNote(note);
        return shipment;
    }
}