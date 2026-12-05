package com.ucampus.mapper;

import com.ucampus.dto.order.OrderItemResponse;
import com.ucampus.dto.order.OrderResponse;
import com.ucampus.dto.order.PaymentSummaryResponse;
import com.ucampus.entity.Order;
import com.ucampus.entity.OrderItem;
import com.ucampus.entity.Payment;
import java.util.List;
import org.springframework.stereotype.Component;

@Component
public class OrderMapper {

    public OrderResponse toResponse(Order order) {
        List<OrderItemResponse> itemResponses = order.getItems().stream()
                .map(this::toItemResponse)
                .toList();

        PaymentSummaryResponse paymentResponse = toPaymentSummary(order.getPayment());

        return new OrderResponse(
                order.getId(),
                order.getOrderNumber(),
                order.getCanteen().getId(),
                order.getCanteen().getName(),
                order.getStatus(),
                order.getSubtotal(),
                order.getTaxAmount(),
                order.getTotalAmount(),
                order.getPickupTimeSlot(),
                order.getSpecialInstructions(),
                order.getRejectionReason(),
                order.getCancellationReason(),
                order.getCreatedAt(),
                itemResponses,
                paymentResponse
        );
    }

    private OrderItemResponse toItemResponse(OrderItem item) {
        return new OrderItemResponse(
                item.getId(),
                item.getMenuItem().getId(),
                item.getItemNameSnapshot(),
                item.getUnitPriceSnapshot(),
                item.getQuantity(),
                item.getLineTotal()
        );
    }

    private PaymentSummaryResponse toPaymentSummary(Payment payment) {
        if (payment == null) {
            return null;
        }
        return new PaymentSummaryResponse(
                payment.getId(),
                payment.getPaymentMethod(),
                payment.getPaymentStatus(),
                payment.getAmount(),
                payment.getProviderReference(),
                payment.getPaidAt()
        );
    }
}
