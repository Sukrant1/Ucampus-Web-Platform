package com.ucampus.dto.staff;

import com.ucampus.dto.order.OrderItemResponse;
import com.ucampus.dto.order.PaymentSummaryResponse;
import com.ucampus.entity.enums.OrderStatus;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public record StaffOrderResponse(
        Long id,
        String orderNumber,
        Long canteenId,
        String canteenName,
        OrderStatus status,
        String customerName,
        String customerEmail,
        String customerPhone,
        String studentId,
        BigDecimal totalAmount,
        String pickupTimeSlot,
        String specialInstructions,
        String rejectionReason,
        Instant createdAt,
        List<OrderItemResponse> items,
        PaymentSummaryResponse payment
) {
}
