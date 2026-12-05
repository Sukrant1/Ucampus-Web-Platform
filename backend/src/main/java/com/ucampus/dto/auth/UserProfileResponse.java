package com.ucampus.dto.auth;

import java.time.Instant;
import java.util.List;

public record UserProfileResponse(
        Long id,
        String fullName,
        String email,
        String studentId,
        String phone,
        boolean active,
        List<String> roles,
        Instant createdAt
) {
}
