package com.ucampus.dto.admin;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;

public record MenuItemRequest(
        @NotNull(message = "Category ID is required")
        Long categoryId,

        @NotBlank(message = "Item name is required")
        @Size(max = 120, message = "Item name must not exceed 120 characters")
        String name,

        @Size(max = 500, message = "Description must not exceed 500 characters")
        String description,

        @NotNull(message = "Price is required")
        @DecimalMin(value = "0.01", message = "Price must be greater than zero")
        BigDecimal price,

        @Size(max = 255, message = "Image URL must not exceed 255 characters")
        String imageUrl,

        boolean vegetarian,
        boolean available,
        boolean featured,
        boolean special,

        @Min(value = 0, message = "Stock quantity cannot be negative")
        Integer stockQuantity
) {
}
