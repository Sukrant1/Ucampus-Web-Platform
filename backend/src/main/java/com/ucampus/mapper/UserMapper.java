package com.ucampus.mapper;

import com.ucampus.dto.auth.UserProfileResponse;
import com.ucampus.entity.User;
import java.util.List;
import org.springframework.stereotype.Component;

@Component
public class UserMapper {

    public UserProfileResponse toProfileResponse(User user) {
        List<String> roles = user.getRoles().stream()
                .map(role -> role.getName().name())
                .sorted()
                .toList();

        return new UserProfileResponse(
                user.getId(),
                user.getFullName(),
                user.getEmail(),
                user.getStudentId(),
                user.getPhone(),
                user.isActive(),
                roles,
                user.getCreatedAt()
        );
    }
}
