package com.ucampus.dto.menu;

import java.math.BigDecimal;

public record MenuItemResponse(
        Long id,
        Long categoryId,
        String categoryName,
        String name,
        String description,
        BigDecimal price,
        String imageUrl,
        boolean vegetarian,
        boolean available,
        boolean featured,
        boolean special,
        Integer stockQuantity,
        int orderCount
) {
}
