package com.zenos.doujin_commerce.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

import java.util.List;

public record CreateOrderRequest(
        @NotNull(message = "channelId 必填")
        @Positive(message = "channelId 必須大於 0")
        Long channelId,

        @NotNull(message = "locationId 必填")
        @Positive(message = "locationId 必須大於 0")
        Long locationId,

        @Positive(message = "customerId 必須大於 0")
        Long customerId,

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