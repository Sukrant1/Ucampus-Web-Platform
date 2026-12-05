package com.ucampus.dto.cart;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;

public record AddToCartRequest(
        @NotNull(message = "Menu item ID is required")
        Long menuItemId,

        @Min(value = 1, message = "Quantity must be at least 1")
        @Max(value = 20, message = "Maximum 20 units per item allowed")
        int quantity,

        Boolean replaceCart
) {
    public AddToCartRequest(Long menuItemId, int quantity) {
        this(menuItemId, quantity, false);
    }
}
