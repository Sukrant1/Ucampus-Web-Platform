package com.ucampus.controller;

import static org.hamcrest.Matchers.hasSize;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.ucampus.dto.admin.CategoryRequest;
import com.ucampus.dto.admin.MenuItemRequest;
import com.ucampus.dto.admin.UpdateAvailabilityRequest;
import com.ucampus.dto.admin.UpdateUserStatusRequest;
import com.ucampus.dto.auth.LoginRequest;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.Role;
import com.ucampus.entity.User;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.repository.CanteenRepository;
import com.ucampus.repository.CartItemRepository;
import com.ucampus.repository.CartRepository;
import com.ucampus.repository.CategoryRepository;
import com.ucampus.repository.MenuItemRepository;
import com.ucampus.repository.OrderRepository;
import com.ucampus.repository.RoleRepository;
import com.ucampus.repository.UserRepository;
import jakarta.servlet.http.Cookie;
import java.math.BigDecimal;
import java.time.LocalTime;
import java.util.Set;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class AdminControllerTest {

    @Autowired private MockMvc mockMvc;
    @Autowired private ObjectMapper objectMapper;
    @Autowired private PasswordEncoder passwordEncoder;
    @Autowired private RoleRepository roleRepository;
    @Autowired private UserRepository userRepository;
    @Autowired private OrderRepository orderRepository;
    @Autowired private CartItemRepository cartItemRepository;
    @Autowired private CartRepository cartRepository;
    @Autowired private MenuItemRepository menuItemRepository;
    @Autowired private CategoryRepository categoryRepository;
    @Autowired private CanteenRepository canteenRepository;

    private Cookie adminCookie;
    private Cookie staffCookie;
    private User adminUser;
    private User staffUser;

    @BeforeEach
    void setup() throws Exception {
        orderRepository.deleteAll();
        cartItemRepository.deleteAll();
        cartRepository.deleteAll();
        userRepository.deleteAll();
        menuItemRepository.deleteAll();
        categoryRepository.deleteAll();
        canteenRepository.deleteAll();

        for (RoleName roleName : RoleName.values()) {
            roleRepository.findByName(roleName)
                    .orElseGet(() -> roleRepository.save(new Role(roleName)));
        }

        Canteen canteen = new Canteen();
        canteen.setName("Central Campus Canteen");
        canteen.setCode("MAIN_CANTEEN");
        canteen.setLocation("Ground Floor");
        canteen.setOpeningTime(LocalTime.of(8, 0));
        canteen.setClosingTime(LocalTime.of(21, 0));
        canteen.setActive(true);
        canteen = canteenRepository.save(canteen);

        adminUser = new User();
        adminUser.setFullName("Admin User");
        adminUser.setEmail("admin@ucampus.edu");
        adminUser.setPhone("9999000001");
        adminUser.setPasswordHash(passwordEncoder.encode("AdminPass123"));
        adminUser.setActive(true);
        adminUser.setCanteen(canteen);
        adminUser.setRoles(Set.of(roleRepository.findByName(RoleName.ROLE_ADMIN).orElseThrow()));
        adminUser = userRepository.save(adminUser);

        staffUser = new User();
        staffUser.setFullName("Staff User");
        staffUser.setEmail("staff@ucampus.edu");
        staffUser.setPhone("9999000002");
        staffUser.setPasswordHash(passwordEncoder.encode("StaffPass123"));
        staffUser.setActive(true);
        staffUser.setCanteen(canteen);
        staffUser.setRoles(Set.of(roleRepository.findByName(RoleName.ROLE_STAFF).orElseThrow()));
        staffUser = userRepository.save(staffUser);

        adminCookie = login("admin@ucampus.edu", "AdminPass123");
        staffCookie = login("staff@ucampus.edu", "StaffPass123");
    }

    private Cookie login(String email, String password) throws Exception {
        MvcResult result = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new LoginRequest(email, password))))
                .andExpect(status().isOk())
                .andReturn();
        return result.getResponse().getCookie("UCAMPUS_TOKEN");
    }

    @Test
    void adminMenuCategoryUserAndDashboardFlows() throws Exception {
        // Staff cannot access admin endpoints -> 403
        mockMvc.perform(get("/api/v1/admin/dashboard").cookie(staffCookie))
                .andExpect(status().isForbidden());

        // Dashboard & sales report
        mockMvc.perform(get("/api/v1/admin/dashboard").cookie(adminCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.totalOrders").value(0));

        mockMvc.perform(get("/api/v1/admin/reports/sales?days=7").cookie(adminCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.days").value(7));

        // Create category
        MvcResult catResult = mockMvc.perform(post("/api/v1/admin/categories")
                        .with(csrf())
                        .cookie(adminCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new CategoryRequest("Desserts", "Sweet treats", 1, true))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.data.name").value("Desserts"))
                .andReturn();

        long categoryId = objectMapper.readTree(catResult.getResponse().getContentAsString())
                .path("data").path("id").asLong();

        // Create menu item
        MvcResult itemResult = mockMvc.perform(post("/api/v1/admin/menu")
                        .with(csrf())
                        .cookie(adminCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new MenuItemRequest(
                                categoryId, "Gulab Jamun", "Warm syrup dumplings",
                                new BigDecimal("40.00"), null, true, true, false, false, 50))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.data.name").value("Gulab Jamun"))
                .andReturn();

        long itemId = objectMapper.readTree(itemResult.getResponse().getContentAsString())
                .path("data").path("id").asLong();

        // Deleting category with items returns 409 Conflict
        mockMvc.perform(delete("/api/v1/admin/categories/" + categoryId)
                        .with(csrf())
                        .cookie(adminCookie))
                .andExpect(status().isConflict());

        // Toggle availability & update menu item
        mockMvc.perform(patch("/api/v1/admin/menu/" + itemId + "/availability")
                        .with(csrf())
                        .cookie(adminCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new UpdateAvailabilityRequest(false))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.available").value(false));

        mockMvc.perform(put("/api/v1/admin/menu/" + itemId)
                        .with(csrf())
                        .cookie(adminCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new MenuItemRequest(
                                categoryId, "Hot Gulab Jamun", "Updated desc",
                                new BigDecimal("45.00"), null, true, true, true, false, 40))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.name").value("Hot Gulab Jamun"));

        // Delete item then delete empty category
        mockMvc.perform(delete("/api/v1/admin/menu/" + itemId).with(csrf()).cookie(adminCookie))
                .andExpect(status().isOk());
        mockMvc.perform(delete("/api/v1/admin/categories/" + categoryId).with(csrf()).cookie(adminCookie))
                .andExpect(status().isOk());

        // List users & toggle staff status; prevent self-deactivation
        mockMvc.perform(get("/api/v1/admin/users").cookie(adminCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.content", hasSize(2)));

        mockMvc.perform(patch("/api/v1/admin/users/" + staffUser.getId() + "/status")
                        .with(csrf())
                        .cookie(adminCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new UpdateUserStatusRequest(false))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.active").value(false));

        mockMvc.perform(patch("/api/v1/admin/users/" + adminUser.getId() + "/status")
                        .with(csrf())
                        .cookie(adminCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new UpdateUserStatusRequest(false))))
                .andExpect(status().isBadRequest());
    }
}
