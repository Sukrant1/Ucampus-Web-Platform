package com.ucampus.controller;

import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.cookie;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.ucampus.dto.auth.LoginRequest;
import com.ucampus.dto.auth.RegisterRequest;
import com.ucampus.entity.Role;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.repository.RoleRepository;
import jakarta.servlet.http.Cookie;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class AuthControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private RoleRepository roleRepository;

    @BeforeEach
    void ensureRolesExist() {
        for (RoleName roleName : RoleName.values()) {
            roleRepository.findByName(roleName)
                    .orElseGet(() -> roleRepository.save(new Role(roleName)));
        }
    }

    @Test
    void registerLoginAndAccessProtectedEndpoints() throws Exception {
        RegisterRequest register = new RegisterRequest(
                "Aarav Sharma",
                "aarav.sharma@university.edu",
                "STU2026001",
                "9876543210",
                "StrongPass123",
                "StrongPass123"
        );

        mockMvc.perform(post("/api/v1/auth/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(register)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.roles[0]").value("ROLE_STUDENT"));

        // Duplicate email should fail with 409 Conflict
        mockMvc.perform(post("/api/v1/auth/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(register)))
                .andExpect(status().isConflict());

        // Login should set HttpOnly cookie
        LoginRequest login = new LoginRequest("aarav.sharma@university.edu", "StrongPass123");
        MvcResult loginResult = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(login)))
                .andExpect(status().isOk())
                .andExpect(cookie().httpOnly("UCAMPUS_TOKEN", true))
                .andExpect(jsonPath("$.data.email").value("aarav.sharma@university.edu"))
                .andReturn();

        Cookie authCookie = loginResult.getResponse().getCookie("UCAMPUS_TOKEN");

        // Unauthenticated /me returns 401
        mockMvc.perform(get("/api/v1/auth/me"))
                .andExpect(status().isUnauthorized());

        // Authenticated /me returns 200
        mockMvc.perform(get("/api/v1/auth/me").cookie(authCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.studentId").value("STU2026001"));

        // Student accessing admin endpoint returns 403
        mockMvc.perform(get("/api/v1/admin/dashboard").cookie(authCookie))
                .andExpect(status().isForbidden());

        // Logout clears cookie
        mockMvc.perform(post("/api/v1/auth/logout").with(csrf()).cookie(authCookie))
                .andExpect(status().isOk())
                .andExpect(cookie().maxAge("UCAMPUS_TOKEN", 0));
    }

    @Test
    void loginWithInvalidPasswordReturns401() throws Exception {
        LoginRequest badLogin = new LoginRequest("nobody@university.edu", "WrongPass123");
        mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(badLogin)))
                .andExpect(status().isUnauthorized());
    }
}
