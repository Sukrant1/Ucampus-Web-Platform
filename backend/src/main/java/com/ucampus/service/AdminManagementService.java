package com.ucampus.service;

import com.ucampus.dto.auth.UserProfileResponse;
import com.ucampus.dto.staff.StaffOrderResponse;
import com.ucampus.entity.Order;
import com.ucampus.entity.User;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.exception.BadRequestException;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.mapper.UserMapper;
import com.ucampus.repository.OrderRepository;
import com.ucampus.repository.UserRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AdminManagementService {

    private final OrderRepository orderRepository;
    private final UserRepository userRepository;
    private final StaffOrderService staffOrderService;
    private final UserMapper userMapper;

    public AdminManagementService(
            OrderRepository orderRepository,
            UserRepository userRepository,
            StaffOrderService staffOrderService,
            UserMapper userMapper) {
        this.orderRepository = orderRepository;
        this.userRepository = userRepository;
        this.staffOrderService = staffOrderService;
        this.userMapper = userMapper;
    }

    @Transactional(readOnly = true)
    public Page<StaffOrderResponse> getOrders(OrderStatus status, int page, int size) {
        int safePage = Math.max(page, 0);
        int safeSize = Math.min(Math.max(size, 1), 50);
        Pageable pageable = PageRequest.of(safePage, safeSize, Sort.by(Sort.Direction.DESC, "createdAt"));

        Specification<Order> spec = (root, query, cb) ->
                status == null ? cb.conjunction() : cb.equal(root.get("status"), status);

        return orderRepository.findAll(spec, pageable).map(staffOrderService::toStaffResponse);
    }

    @Transactional(readOnly = true)
    public Page<UserProfileResponse> getUsers(RoleName role, String search, int page, int size) {
        int safePage = Math.max(page, 0);
        int safeSize = Math.min(Math.max(size, 1), 50);
        Pageable pageable = PageRequest.of(safePage, safeSize, Sort.by(Sort.Direction.DESC, "createdAt"));
        String normalizedSearch = (search == null || search.isBlank()) ? null : search.trim();
        return userRepository.searchUsers(role, normalizedSearch, pageable)
                .map(userMapper::toProfileResponse);
    }

    @Transactional
    public UserProfileResponse updateUserStatus(Long adminUserId, Long targetUserId, boolean active) {
        if (adminUserId.equals(targetUserId) && !active) {
            throw new BadRequestException("You cannot deactivate your own admin account");
        }
        User user = userRepository.findById(targetUserId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        user.setActive(active);
        return userMapper.toProfileResponse(userRepository.save(user));
    }
}
