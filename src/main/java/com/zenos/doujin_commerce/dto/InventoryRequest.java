package com.zenos.doujin_commerce.dto;

import com.zenos.doujin_commerce.entity.Inventory;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

public record InventoryRequest(
        @NotNull(message = "variantId 必填")
        @Positive(message = "variantId 必須大於 0")
        Long variantId,

        @NotNull(message = "locationId 必填")
        @Positive(message = "locationId 必須大於 0")
        Long locationId,

        @NotNull(message = "quantity 必填")
        @Min(value = 0, message = "quantity 不可小於 0")
        Integer quantity,

        @NotNull(message = "reservedQuantity 必填")
        @Min(value = 0, message = "reservedQuantity 不可小於 0")
        Integer reservedQuantity
) {
    public Inventory toEntity() {
        Inventory inventory = new Inventory();
        inventory.setVariantId(variantId);
        inventory.setLocationId(locationId);
        inventory.setQuantity(quantity);
        inventory.setReservedQuantity(reservedQuantity);
        return inventory;
    }
}