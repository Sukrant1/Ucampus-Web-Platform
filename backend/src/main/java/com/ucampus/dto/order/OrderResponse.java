package com.ucampus.dto.order;

import com.ucampus.entity.enums.OrderStatus;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public record OrderResponse(
        Long id,
        String orderNumber,
        Long canteenId,
        String canteenName,
        OrderStatus status,
        BigDecimal subtotal,
        BigDecimal taxAmount,
        BigDecimal totalAmount,
        String pickupTimeSlot,
        String specialInstructions,
        String rejectionReason,
        String cancellationReason,
        Instant createdAt,
        List<OrderItemResponse> items,
        PaymentSummaryResponse payment
) {
}
