package com.ucampus.controller;

import static org.hamcrest.Matchers.hasSize;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.ucampus.dto.auth.LoginRequest;
import com.ucampus.dto.auth.RegisterRequest;
import com.ucampus.dto.cart.AddToCartRequest;
import com.ucampus.dto.order.PlaceOrderRequest;
import com.ucampus.dto.staff.UpdateOrderStatusRequest;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.Category;
import com.ucampus.entity.MenuItem;
import com.ucampus.entity.Role;
import com.ucampus.entity.User;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.entity.enums.PaymentMethod;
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
class StaffOrderControllerTest {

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

    private MenuItem burger;
    private Cookie staffCookie;
    private Cookie studentCookie;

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

        Category category = new Category();
        category.setCanteen(canteen);
        category.setName("Snacks");
        category.setDisplayOrder(1);
        category.setActive(true);
        category = categoryRepository.save(category);

        burger = new MenuItem();
        burger.setCanteen(canteen);
        burger.setCategory(category);
        burger.setName("Veg Burger");
        burger.setDescription("Crispy patty");
        burger.setPrice(new BigDecimal("70.00"));
        burger.setVegetarian(true);
        burger.setAvailable(true);
        burger.setStockQuantity(10);
        burger = menuItemRepository.save(burger);

        User staff = new User();
        staff.setFullName("Kitchen Staff");
        staff.setEmail("staff@ucampus.edu");
        staff.setPhone("9999000002");
        staff.setPasswordHash(passwordEncoder.encode("StaffPass123"));
        staff.setActive(true);
        staff.setCanteen(canteen);
        staff.setRoles(Set.of(roleRepository.findByName(RoleName.ROLE_STAFF).orElseThrow()));
        userRepository.save(staff);

        staffCookie = login("staff@ucampus.edu", "StaffPass123");
        studentCookie = registerAndLoginStudent("staff.test.student@university.edu", "STU2026401");
    }

    private Cookie login(String email, String password) throws Exception {
        MvcResult result = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new LoginRequest(email, password))))
                .andExpect(status().isOk())
                .andReturn();
        return result.getResponse().getCookie("UCAMPUS_TOKEN");
    }

    private Cookie registerAndLoginStudent(String email, String studentId) throws Exception {
        mockMvc.perform(post("/api/v1/auth/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new RegisterRequest(
                                "Student One", email, studentId, "9876543210", "StrongPass123", "StrongPass123"))))
                .andExpect(status().isCreated());
        return login(email, "StrongPass123");
    }

    private long placeStudentOrder() throws Exception {
        mockMvc.perform(post("/api/v1/cart/items")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new AddToCartRequest(burger.getId(), 2))))
                .andExpect(status().isOk());

        MvcResult result = mockMvc.perform(post("/api/v1/orders")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new PlaceOrderRequest("1:00 PM - 1:15 PM", PaymentMethod.CASH_ON_PICKUP, null))))
                .andExpect(status().isCreated())
                .andReturn();
        return objectMapper.readTree(result.getResponse().getContentAsString()).path("data").path("id").asLong();
    }

    @Test
    void staffQueueAndStateTransitions() throws Exception {
        long orderId = placeStudentOrder();

        // Student cannot access staff endpoint
        mockMvc.perform(get("/api/v1/staff/orders").cookie(studentCookie))
                .andExpect(status().isForbidden());

        // Staff sees order in queue
        mockMvc.perform(get("/api/v1/staff/orders").cookie(staffCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data", hasSize(1)))
                .andExpect(jsonPath("$.data[0].status").value("PLACED"));

        // Invalid skip PLACED -> READY_FOR_PICKUP returns 400
        mockMvc.perform(patch("/api/v1/staff/orders/" + orderId + "/status")
                        .with(csrf())
                        .cookie(staffCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new UpdateOrderStatusRequest(OrderStatus.READY_FOR_PICKUP, null))))
                .andExpect(status().isBadRequest());

        // Valid progression: ACCEPTED -> PREPARING -> READY_FOR_PICKUP -> COMPLETED
        for (OrderStatus next : new OrderStatus[]{
                OrderStatus.ACCEPTED, OrderStatus.PREPARING, OrderStatus.READY_FOR_PICKUP, OrderStatus.COMPLETED}) {
            mockMvc.perform(patch("/api/v1/staff/orders/" + orderId + "/status")
                            .with(csrf())
                            .cookie(staffCookie)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content(objectMapper.writeValueAsString(new UpdateOrderStatusRequest(next, null))))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.data.status").value(next.name()));
        }

        // Cash on pickup should now be marked SUCCESS
        mockMvc.perform(get("/api/v1/orders/" + orderId).cookie(studentCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.payment.paymentStatus").value("SUCCESS"));
    }

    @Test
    void rejectRequiresReasonAndRestoresStock() throws Exception {
        long orderId = placeStudentOrder();
        assertEquals(8, menuItemRepository.findById(burger.getId()).orElseThrow().getStockQuantity());

        // Missing reason -> 400
        mockMvc.perform(patch("/api/v1/staff/orders/" + orderId + "/status")
                        .with(csrf())
                        .cookie(staffCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new UpdateOrderStatusRequest(OrderStatus.REJECTED, "  "))))
                .andExpect(status().isBadRequest());

        // Valid reject -> REJECTED and stock restored to 10
        mockMvc.perform(patch("/api/v1/staff/orders/" + orderId + "/status")
                        .with(csrf())
                        .cookie(staffCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new UpdateOrderStatusRequest(OrderStatus.REJECTED, "Out of buns"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.status").value("REJECTED"))
                .andExpect(jsonPath("$.data.rejectionReason").value("Out of buns"));

        assertEquals(10, menuItemRepository.findById(burger.getId()).orElseThrow().getStockQuantity());
    }
}
