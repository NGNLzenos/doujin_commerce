package com.zenos.doujin_commerce.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

// 建立物流單。狀態、出貨時間、簽收時間都由系統決定，所以這裡沒有
public record CreateShipmentRequest(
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

        @NotBlank(message = "currency 必填")
        @Pattern(regexp = "[A-Z]{3}", message = "currency 必須是 3 個大寫字母")
        String currency,

        @DecimalMin(value = "0", message = "shippingCost 不可小於 0")
        BigDecimal shippingCost,

        @DecimalMin(value = "0", message = "customsDuty 不可小於 0")
        BigDecimal customsDuty,

        @DecimalMin(value = "0", message = "otherFee 不可小於 0")
        BigDecimal otherFee,

        LocalDateTime estimatedArrivalAt,

        @Size(max = 500, message = "note 最多 500 字")
        String note,

        @NotEmpty(message = "至少要有一項商品")
        List<@NotNull @Valid Item> items
) {
    public record Item(
            @NotNull(message = "variantId 必填")
            @Positive(message = "variantId 必須大於 0")
            Long variantId,

            @NotNull(message = "quantity 必填")
            @Min(value = 1, message = "quantity 至少為 1")
            Integer quantity
    ) {
    }
}