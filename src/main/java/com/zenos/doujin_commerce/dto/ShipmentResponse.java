package com.zenos.doujin_commerce.dto;

import com.zenos.doujin_commerce.entity.Shipment;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record ShipmentResponse(
        Long shipmentId,
        String shipmentNumber,
        Long originLocationId,
        Long destinationLocationId,
        String carrierName,
        String trackingNumber,
        String status,
        BigDecimal shippingCost,
        BigDecimal customsDuty,
        BigDecimal otherFee,
        String currency,
        LocalDateTime shippedAt,
        LocalDateTime estimatedArrivalAt,
        LocalDateTime arrivedAt,
        String note,
        LocalDateTime createdAt,
        LocalDateTime updatedAt
) {
    public static ShipmentResponse from(Shipment shipment) {
        return new ShipmentResponse(
                shipment.getShipmentId(),
                shipment.getShipmentNumber(),
                shipment.getOriginLocationId(),
                shipment.getDestinationLocationId(),
                shipment.getCarrierName(),
                shipment.getTrackingNumber(),
                shipment.getStatus(),
                shipment.getShippingCost(),
                shipment.getCustomsDuty(),
                shipment.getOtherFee(),
                shipment.getCurrency(),
                shipment.getShippedAt(),
                shipment.getEstimatedArrivalAt(),
                shipment.getArrivedAt(),
                shipment.getNote(),
                shipment.getCreatedAt(),
                shipment.getUpdatedAt());
    }
}