package com.ucampus.service;

import com.ucampus.dto.admin.AdminDashboardResponse;
import com.ucampus.dto.admin.SalesReportResponse;
import com.ucampus.dto.admin.TopSellingItemResponse;
import com.ucampus.dto.staff.StaffOrderResponse;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.repository.MenuItemRepository;
import com.ucampus.repository.OrderItemRepository;
import com.ucampus.repository.OrderRepository;
import com.ucampus.repository.UserRepository;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.time.temporal.ChronoUnit;
import java.util.List;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AdminDashboardService {

    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final MenuItemRepository menuItemRepository;
    private final UserRepository userRepository;
    private final CanteenService canteenService;
    private final StaffOrderService staffOrderService;

    public AdminDashboardService(
            OrderRepository orderRepository,
            OrderItemRepository orderItemRepository,
            MenuItemRepository menuItemRepository,
            UserRepository userRepository,
            CanteenService canteenService,
            StaffOrderService staffOrderService) {
        this.orderRepository = orderRepository;
        this.orderItemRepository = orderItemRepository;
        this.menuItemRepository = menuItemRepository;
        this.userRepository = userRepository;
        this.canteenService = canteenService;
        this.staffOrderService = staffOrderService;
    }

    @Transactional(readOnly = true)
    public AdminDashboardResponse getDashboard() {
        Canteen canteen = canteenService.getDefaultActiveCanteen();
        Long canteenId = canteen.getId();

        long totalOrders = orderRepository.countByCanteenId(canteenId);
        long pendingOrders = orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.PLACED);
        long activeOrders = pendingOrders
                + orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.ACCEPTED)
                + orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.PREPARING)
                + orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.READY_FOR_PICKUP);
        long completedOrders = orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.COMPLETED);
        long cancelledOrRejected = orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.CANCELLED)
                + orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.REJECTED);

        BigDecimal totalRevenue = safeAmount(
                orderRepository.sumTotalAmountByCanteenAndStatus(canteenId, OrderStatus.COMPLETED));
        Instant startOfToday = LocalDate.now(ZoneOffset.UTC).atStartOfDay(ZoneOffset.UTC).toInstant();
        BigDecimal todayRevenue = safeAmount(orderRepository.sumCompletedRevenueSince(canteenId, startOfToday));

        long availableMenuItems = menuItemRepository.countByCanteenIdAndAvailableTrue(canteenId);
        long totalStudents = userRepository.countByRoleName(RoleName.ROLE_STUDENT);

        List<TopSellingItemResponse> topItems = getTopSellingItems(canteenId, 5);
        List<StaffOrderResponse> recentOrders = orderRepository.findTop10ByCanteenIdOrderByCreatedAtDesc(canteenId)
                .stream()
                .map(staffOrderService::toStaffResponse)
                .toList();

        return new AdminDashboardResponse(
                totalOrders,
                pendingOrders,
                activeOrders,
                completedOrders,
                cancelledOrRejected,
                totalRevenue,
                todayRevenue,
                availableMenuItems,
                totalStudents,
                topItems,
                recentOrders
        );
    }

    @Transactional(readOnly = true)
    public SalesReportResponse getSalesReport(int days) {
        int safeDays = Math.min(Math.max(days, 1), 365);
        Canteen canteen = canteenService.getDefaultActiveCanteen();
        Long canteenId = canteen.getId();

        Instant since = Instant.now().minus(safeDays, ChronoUnit.DAYS);
        BigDecimal revenue = safeAmount(orderRepository.sumCompletedRevenueSince(canteenId, since));
        long completedOrders = orderRepository.countByCanteenIdAndStatus(canteenId, OrderStatus.COMPLETED);
        List<TopSellingItemResponse> topItems = getTopSellingItems(canteenId, 10);

        return new SalesReportResponse(safeDays, since, revenue, completedOrders, topItems);
    }

    private List<TopSellingItemResponse> getTopSellingItems(Long canteenId, int limit) {
        return orderItemRepository.findTopSellingItems(canteenId, PageRequest.of(0, limit))
                .stream()
                .map(row -> new TopSellingItemResponse(
                        ((Number) row[0]).longValue(),
                        (String) row[1],
                        ((Number) row[2]).longValue(),
                        safeAmount((BigDecimal) row[3])
                ))
                .toList();
    }

    private BigDecimal safeAmount(BigDecimal value) {
        return (value == null ? BigDecimal.ZERO : value).setScale(2, RoundingMode.HALF_UP);
    }
}
