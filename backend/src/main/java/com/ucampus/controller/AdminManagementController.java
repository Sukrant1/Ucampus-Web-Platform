package com.ucampus.controller;

import com.ucampus.dto.ApiResponse;
import com.ucampus.dto.admin.UpdateUserStatusRequest;
import com.ucampus.dto.auth.UserProfileResponse;
import com.ucampus.dto.staff.StaffOrderResponse;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.security.CustomUserDetails;
import com.ucampus.service.AdminManagementService;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/admin")
public class AdminManagementController {

    private final AdminManagementService adminManagementService;

    public AdminManagementController(AdminManagementService adminManagementService) {
        this.adminManagementService = adminManagementService;
    }

    @GetMapping("/orders")
    public ResponseEntity<ApiResponse<Page<StaffOrderResponse>>> getOrders(
            @RequestParam(required = false) OrderStatus status,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ResponseEntity.ok(ApiResponse.ok(adminManagementService.getOrders(status, page, size)));
    }

    @GetMapping("/users")
    public ResponseEntity<ApiResponse<Page<UserProfileResponse>>> getUsers(
            @RequestParam(required = false) RoleName role,
            @RequestParam(required = false) String search,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ResponseEntity.ok(ApiResponse.ok(adminManagementService.getUsers(role, search, page, size)));
    }

    @PatchMapping("/users/{id}/status")
    public ResponseEntity<ApiResponse<UserProfileResponse>> updateUserStatus(
            @AuthenticationPrincipal CustomUserDetails adminDetails,
            @PathVariable Long id,
            @RequestBody UpdateUserStatusRequest request) {
        UserProfileResponse updated = adminManagementService.updateUserStatus(
                adminDetails.getId(), id, request.active());
        return ResponseEntity.ok(ApiResponse.ok("User status updated", updated));
    }
}
