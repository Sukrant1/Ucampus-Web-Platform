package com.ucampus.service;

import com.ucampus.dto.auth.LoginRequest;
import com.ucampus.dto.auth.RegisterRequest;
import com.ucampus.dto.auth.UserProfileResponse;
import com.ucampus.entity.Role;
import com.ucampus.entity.User;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.exception.BadRequestException;
import com.ucampus.exception.ConflictException;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.mapper.UserMapper;
import com.ucampus.repository.RoleRepository;
import com.ucampus.repository.UserRepository;
import com.ucampus.security.CustomUserDetails;
import java.util.Set;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;
    private final UserMapper userMapper;

    public AuthService(
            UserRepository userRepository,
            RoleRepository roleRepository,
            PasswordEncoder passwordEncoder,
            AuthenticationManager authenticationManager,
            UserMapper userMapper) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
        this.authenticationManager = authenticationManager;
        this.userMapper = userMapper;
    }

    @Transactional
    public UserProfileResponse registerStudent(RegisterRequest request) {
        if (!request.password().equals(request.confirmPassword())) {
            throw new BadRequestException("Password and confirm password do not match");
        }

        String normalizedEmail = request.email().trim().toLowerCase();
        String normalizedStudentId = request.studentId().trim().toUpperCase();

        if (userRepository.existsByEmailIgnoreCase(normalizedEmail)) {
            throw new ConflictException("An account with this email already exists");
        }
        if (userRepository.existsByStudentIdIgnoreCase(normalizedStudentId)) {
            throw new ConflictException("An account with this Student ID already exists");
        }

        Role studentRole = roleRepository.findByName(RoleName.ROLE_STUDENT)
                .orElseThrow(() -> new ResourceNotFoundException("Student role is not configured"));

        User user = new User();
        user.setFullName(request.fullName().trim());
        user.setEmail(normalizedEmail);
        user.setStudentId(normalizedStudentId);
        user.setPhone(request.phone().trim());
        user.setPasswordHash(passwordEncoder.encode(request.password()));
        user.setActive(true);
        user.setRoles(Set.of(studentRole));

        User saved = userRepository.save(user);
        return userMapper.toProfileResponse(saved);
    }

    @Transactional(readOnly = true)
    public CustomUserDetails authenticate(LoginRequest request) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                        request.email().trim().toLowerCase(),
                        request.password()
                )
        );
        return (CustomUserDetails) authentication.getPrincipal();
    }
}
