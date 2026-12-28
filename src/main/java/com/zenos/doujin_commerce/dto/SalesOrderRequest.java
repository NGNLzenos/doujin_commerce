package com.zenos.doujin_commerce.dto;

import com.zenos.doujin_commerce.entity.SalesOrder;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record SalesOrderRequest(
        @NotBlank(message = "orderNumber 必填")
        @Size(max = 50, message = "orderNumber 最多 50 字")
        String orderNumber,

        @Positive(message = "customerId 必須大於 0")
        Long customerId,

        @NotNull(message = "channelId 必填")
        @Positive(message = "channelId 必須大於 0")
        Long channelId,

        @NotNull(message = "fulfillmentLocationId 必填")
        @Positive(message = "fulfillmentLocationId 必須大於 0")
        Long fulfillmentLocationId,

        @NotNull(message = "orderDate 必填")
        LocalDateTime orderDate,

        @NotBlank(message = "orderStatus 必填")
        @Size(max = 30, message = "orderStatus 最多 30 字")
        String orderStatus,

        @NotBlank(message = "paymentStatus 必填")
        @Size(max = 30, message = "paymentStatus 最多 30 字")
        String paymentStatus,

        @NotNull(message = "subtotal 必填")
        @DecimalMin(value = "0", message = "subtotal 不可小於 0")
        BigDecimal subtotal,

        @NotNull(message = "discountAmount 必填")
        @DecimalMin(value = "0", message = "discountAmount 不可小於 0")
        BigDecimal discountAmount,

        @NotNull(message = "shippingFee 必填")
        @DecimalMin(value = "0", message = "shippingFee 不可小於 0")
        BigDecimal shippingFee,

        @NotNull(message = "totalAmount 必填")
        @DecimalMin(value = "0", message = "totalAmount 不可小於 0")
        BigDecimal totalAmount,

        @NotBlank(message = "currency 必填")
        @Pattern(regexp = "[A-Z]{3}", message = "currency 必須是 3 個大寫字母")
        String currency,

        @Size(max = 100, message = "shippingMethod 最多 100 字")
        String shippingMethod,

        @Size(max = 100, message = "trackingNumber 最多 100 字")
        String trackingNumber
) {
    public SalesOrder toEntity() {
        SalesOrder salesOrder = new SalesOrder();
        salesOrder.setOrderNumber(orderNumber);
        salesOrder.setCustomerId(customerId);
        salesOrder.setChannelId(channelId);
        salesOrder.setFulfillmentLocationId(fulfillmentLocationId);
        salesOrder.setOrderDate(orderDate);
        salesOrder.setOrderStatus(orderStatus);
        salesOrder.setPaymentStatus(paymentStatus);
        salesOrder.setSubtotal(subtotal);
        salesOrder.setDiscountAmount(discountAmount);
        salesOrder.setShippingFee(shippingFee);
        salesOrder.setTotalAmount(totalAmount);
        salesOrder.setCurrency(currency);
        salesOrder.setShippingMethod(shippingMethod);
        salesOrder.setTrackingNumber(trackingNumber);
        return salesOrder;
    }
}