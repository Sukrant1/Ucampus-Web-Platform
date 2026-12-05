package com.ucampus.dto.admin;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public record SalesReportResponse(
        int days,
        Instant since,
        BigDecimal revenue,
        long completedOrders,
        List<TopSellingItemResponse> topSellingItems
) {
}
