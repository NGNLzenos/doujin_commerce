package com.zenos.doujin_commerce.dto;

import com.zenos.doujin_commerce.entity.Inventory;

import java.time.LocalDateTime;

public record InventoryResponse(
        Long inventoryId,
        Long variantId,
        Long locationId,
        Integer quantity,
        Integer reservedQuantity,
        LocalDateTime updatedAt
) {
    public static InventoryResponse from(Inventory inventory) {
        return new InventoryResponse(
                inventory.getInventoryId(),
                inventory.getVariantId(),
                inventory.getLocationId(),
                inventory.getQuantity(),
                inventory.getReservedQuantity(),
                inventory.getUpdatedAt());
    }
}