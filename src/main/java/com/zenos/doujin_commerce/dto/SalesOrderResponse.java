package com.zenos.doujin_commerce.dto;

import com.zenos.doujin_commerce.entity.SalesOrder;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record SalesOrderResponse(
        Long orderId,
        String orderNumber,
        Long customerId,
        Long channelId,
        Long fulfillmentLocationId,
        LocalDateTime orderDate,
        String orderStatus,
        String paymentStatus,
        BigDecimal subtotal,
        BigDecimal discountAmount,
        BigDecimal shippingFee,
        BigDecimal totalAmount,
        String currency,
        String shippingMethod,
        String trackingNumber,
        LocalDateTime createdAt,
        LocalDateTime updatedAt
) {
    public static SalesOrderResponse from(SalesOrder salesOrder) {
        return new SalesOrderResponse(
                salesOrder.getOrderId(),
                salesOrder.getOrderNumber(),
                salesOrder.getCustomerId(),
                salesOrder.getChannelId(),
                salesOrder.getFulfillmentLocationId(),
                salesOrder.getOrderDate(),
                salesOrder.getOrderStatus(),
                salesOrder.getPaymentStatus(),
                salesOrder.getSubtotal(),
                salesOrder.getDiscountAmount(),
                salesOrder.getShippingFee(),
                salesOrder.getTotalAmount(),
                salesOrder.getCurrency(),
                salesOrder.getShippingMethod(),
                salesOrder.getTrackingNumber(),
                salesOrder.getCreatedAt(),
                salesOrder.getUpdatedAt());
    }
}