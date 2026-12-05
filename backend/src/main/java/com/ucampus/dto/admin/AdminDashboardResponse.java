package com.ucampus.dto.admin;

import com.ucampus.dto.staff.StaffOrderResponse;
import java.math.BigDecimal;
import java.util.List;

public record AdminDashboardResponse(
        long totalOrders,
        long pendingOrders,
        long activeOrders,
        long completedOrders,
        long cancelledOrRejectedOrders,
        BigDecimal totalRevenue,
        BigDecimal todayRevenue,
        long availableMenuItems,
        long totalStudents,
        List<TopSellingItemResponse> topSellingItems,
        List<StaffOrderResponse> recentOrders
) {
}
