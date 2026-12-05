package com.ucampus.dto.cart;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;

public record UpdateCartItemRequest(
        @Min(value = 1, message = "Quantity must be at least 1")
        @Max(value = 20, message = "Maximum 20 units per item allowed")
        int quantity
) {
}
