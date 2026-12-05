package com.ucampus.dto.admin;

import java.math.BigDecimal;

public record TopSellingItemResponse(
        Long menuItemId,
        String itemName,
        long totalQuantity,
        BigDecimal totalRevenue
) {
}
