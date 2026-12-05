package com.ucampus.dto.cart;

import java.math.BigDecimal;
import java.util.List;

public record CartResponse(
        Long cartId,
        Long canteenId,
        String canteenName,
        List<CartItemResponse> items,
        int totalItems,
        BigDecimal subtotal,
        BigDecimal taxRate,
        BigDecimal taxAmount,
        BigDecimal totalAmount,
        boolean hasUnavailableItems
) {
}
