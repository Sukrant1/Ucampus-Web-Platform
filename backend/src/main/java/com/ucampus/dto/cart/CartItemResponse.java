package com.ucampus.dto.cart;

import java.math.BigDecimal;

public record CartItemResponse(
        Long id,
        Long menuItemId,
        String name,
        String categoryName,
        String imageUrl,
        BigDecimal unitPrice,
        int quantity,
        BigDecimal lineTotal,
        boolean available,
        boolean vegetarian
) {
}
