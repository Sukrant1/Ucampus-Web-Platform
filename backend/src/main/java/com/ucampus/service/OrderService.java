package com.ucampus.service;

import com.ucampus.dto.order.CancelOrderRequest;
import com.ucampus.dto.order.OrderResponse;
import com.ucampus.dto.order.PlaceOrderRequest;
import com.ucampus.entity.Cart;
import com.ucampus.entity.CartItem;
import com.ucampus.entity.MenuItem;
import com.ucampus.entity.Order;
import com.ucampus.entity.OrderItem;
import com.ucampus.entity.Payment;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.entity.enums.PaymentStatus;
import com.ucampus.exception.BadRequestException;
import com.ucampus.exception.ForbiddenException;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.mapper.OrderMapper;
import com.ucampus.repository.CartItemRepository;
import com.ucampus.repository.CartRepository;
import com.ucampus.repository.MenuItemRepository;
import com.ucampus.repository.OrderRepository;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.EnumSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class OrderService {

    private static final Set<OrderStatus> ACTIVE_STATUSES = EnumSet.of(
            OrderStatus.PLACED,
            OrderStatus.ACCEPTED,
            OrderStatus.PREPARING,
            OrderStatus.READY_FOR_PICKUP
    );

    private final OrderRepository orderRepository;
    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final MenuItemRepository menuItemRepository;
    private final OrderMapper orderMapper;
    private final BigDecimal taxRate;

    public OrderService(
            OrderRepository orderRepository,
            CartRepository cartRepository,
            CartItemRepository cartItemRepository,
            MenuItemRepository menuItemRepository,
            OrderMapper orderMapper,
            @Value("${ucampus.business.tax-rate}") BigDecimal taxRate) {
        this.orderRepository = orderRepository;
        this.cartRepository = cartRepository;
        this.cartItemRepository = cartItemRepository;
        this.menuItemRepository = menuItemRepository;
        this.orderMapper = orderMapper;
        this.taxRate = taxRate;
    }

    @Transactional
    public OrderResponse placeOrder(Long userId, PlaceOrderRequest request) {
        Cart cart = cartRepository.findByUserId(userId)
                .orElseThrow(() -> new BadRequestException("Your cart is empty"));

        if (cart.getItems().isEmpty()) {
            throw new BadRequestException("Your cart is empty");
        }

        Order order = new Order();
        order.setOrderNumber(generateOrderNumber());
        order.setUser(cart.getUser());
        order.setCanteen(cart.getCanteen());
        order.setStatus(OrderStatus.PLACED);
        order.setPickupTimeSlot(request.pickupTimeSlot().trim());
        order.setSpecialInstructions(
                request.specialInstructions() != null ? request.specialInstructions().trim() : null);

        BigDecimal subtotal = BigDecimal.ZERO;

        for (CartItem cartItem : cart.getItems()) {
            MenuItem menuItem = cartItem.getMenuItem();
            if (!menuItem.isAvailable() || !menuItem.getCategory().isActive()) {
                throw new BadRequestException(menuItem.getName() + " is currently unavailable");
            }
            if (menuItem.getStockQuantity() != null && menuItem.getStockQuantity() < cartItem.getQuantity()) {
                throw new BadRequestException("Insufficient stock for " + menuItem.getName());
            }

            if (menuItem.getStockQuantity() != null) {
                menuItem.setStockQuantity(menuItem.getStockQuantity() - cartItem.getQuantity());
            }
            menuItem.setOrderCount(menuItem.getOrderCount() + cartItem.getQuantity());
            menuItemRepository.save(menuItem);

            BigDecimal lineTotal = menuItem.getPrice()
                    .multiply(BigDecimal.valueOf(cartItem.getQuantity()))
                    .setScale(2, RoundingMode.HALF_UP);
            subtotal = subtotal.add(lineTotal);

            OrderItem orderItem = new OrderItem();
            orderItem.setOrder(order);
            orderItem.setMenuItem(menuItem);
            orderItem.setItemNameSnapshot(menuItem.getName());
            orderItem.setUnitPriceSnapshot(menuItem.getPrice());
            orderItem.setQuantity(cartItem.getQuantity());
            orderItem.setLineTotal(lineTotal);
            order.getItems().add(orderItem);
        }

        subtotal = subtotal.setScale(2, RoundingMode.HALF_UP);
        BigDecimal taxAmount = subtotal.multiply(taxRate).setScale(2, RoundingMode.HALF_UP);
        BigDecimal totalAmount = subtotal.add(taxAmount).setScale(2, RoundingMode.HALF_UP);

        order.setSubtotal(subtotal);
        order.setTaxAmount(taxAmount);
        order.setTotalAmount(totalAmount);

        Payment payment = new Payment();
        payment.setOrder(order);
        payment.setPaymentMethod(request.paymentMethod());
        payment.setPaymentStatus(PaymentStatus.PENDING);
        payment.setAmount(totalAmount);
        order.setPayment(payment);

        Order savedOrder = orderRepository.save(order);

        List<CartItem> itemsToDelete = List.copyOf(cart.getItems());
        cart.getItems().clear();
        cartItemRepository.deleteAll(itemsToDelete);
        cartRepository.save(cart);

        return orderMapper.toResponse(savedOrder);
    }

    @Transactional(readOnly = true)
    public Page<OrderResponse> getMyOrders(Long userId, int page, int size) {
        int safePage = Math.max(page, 0);
        int safeSize = Math.min(Math.max(size, 1), 50);
        Pageable pageable = PageRequest.of(safePage, safeSize);
        return orderRepository.findByUserIdOrderByCreatedAtDesc(userId, pageable)
                .map(orderMapper::toResponse);
    }

    @Transactional(readOnly = true)
    public OrderResponse getActiveOrder(Long userId) {
        return orderRepository.findFirstByUserIdAndStatusInOrderByCreatedAtDesc(userId, ACTIVE_STATUSES)
                .flatMap(order -> orderRepository.findWithDetailsById(order.getId()))
                .map(orderMapper::toResponse)
                .orElse(null);
    }

    @Transactional(readOnly = true)
    public OrderResponse getOrderById(Long userId, Long orderId) {
        Order order = orderRepository.findWithDetailsById(orderId)
                .orElseThrow(() -> new ResourceNotFoundException("Order not found"));
        if (!order.getUser().getId().equals(userId)) {
            throw new ForbiddenException("You do not have access to this order");
        }
        return orderMapper.toResponse(order);
    }

    @Transactional
    public OrderResponse cancelOrder(Long userId, Long orderId, CancelOrderRequest request) {
        Order order = orderRepository.findWithDetailsById(orderId)
                .orElseThrow(() -> new ResourceNotFoundException("Order not found"));
        if (!order.getUser().getId().equals(userId)) {
            throw new ForbiddenException("You do not have access to this order");
        }
        if (!order.getStatus().canTransitionTo(OrderStatus.CANCELLED)) {
            throw new BadRequestException("Order cannot be cancelled in its current status: " + order.getStatus());
        }

        order.setStatus(OrderStatus.CANCELLED);
        String reason = (request != null && request.reason() != null && !request.reason().isBlank())
                ? request.reason().trim()
                : "Cancelled by student";
        order.setCancellationReason(reason);

        for (OrderItem orderItem : order.getItems()) {
            MenuItem menuItem = orderItem.getMenuItem();
            if (menuItem.getStockQuantity() != null) {
                menuItem.setStockQuantity(menuItem.getStockQuantity() + orderItem.getQuantity());
                menuItemRepository.save(menuItem);
            }
        }

        if (order.getPayment() != null && order.getPayment().getPaymentStatus() == PaymentStatus.SUCCESS) {
            order.getPayment().setPaymentStatus(PaymentStatus.REFUNDED);
        }

        Order saved = orderRepository.save(order);
        return orderMapper.toResponse(saved);
    }

    private String generateOrderNumber() {
        String datePart = LocalDate.now().format(DateTimeFormatter.BASIC_ISO_DATE);
        String randomPart = UUID.randomUUID().toString().replace("-", "").substring(0, 6).toUpperCase();
        return "UC-" + datePart + "-" + randomPart;
    }
}
