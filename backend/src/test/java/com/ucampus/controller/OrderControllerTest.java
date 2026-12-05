package com.ucampus.controller;

import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.startsWith;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ucampus.dto.auth.LoginRequest;
import com.ucampus.dto.auth.RegisterRequest;
import com.ucampus.dto.cart.AddToCartRequest;
import com.ucampus.dto.order.CancelOrderRequest;
import com.ucampus.dto.order.PlaceOrderRequest;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.Category;
import com.ucampus.entity.MenuItem;
import com.ucampus.entity.Role;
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
class OrderControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private CartItemRepository cartItemRepository;

    @Autowired
    private CartRepository cartRepository;

    @Autowired
    private MenuItemRepository menuItemRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private CanteenRepository canteenRepository;

    private MenuItem dosa;

    @BeforeEach
    void setup() {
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
        category.setName("South Indian");
        category.setDisplayOrder(1);
        category.setActive(true);
        category = categoryRepository.save(category);

        dosa = new MenuItem();
        dosa.setCanteen(canteen);
        dosa.setCategory(category);
        dosa.setName("Masala Dosa");
        dosa.setDescription("Crispy rice crepe");
        dosa.setPrice(new BigDecimal("80.00"));
        dosa.setVegetarian(true);
        dosa.setAvailable(true);
        dosa.setStockQuantity(10);
        dosa = menuItemRepository.save(dosa);
    }

    private Cookie registerAndLogin(String email, String studentId) throws Exception {
        RegisterRequest register = new RegisterRequest(
                "Order Student", email, studentId, "9876543210", "StrongPass123", "StrongPass123");
        mockMvc.perform(post("/api/v1/auth/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(register)))
                .andExpect(status().isCreated());

        LoginRequest login = new LoginRequest(email, "StrongPass123");
        MvcResult result = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(login)))
                .andExpect(status().isOk())
                .andReturn();

        return result.getResponse().getCookie("UCAMPUS_TOKEN");
    }

    @Test
    void checkoutTrackAndCancelOrderFlow() throws Exception {
        Cookie studentCookie = registerAndLogin("order.student@university.edu", "STU2026201");

        // Empty cart checkout returns 400
        PlaceOrderRequest emptyCheckout = new PlaceOrderRequest("12:30 PM - 12:45 PM", PaymentMethod.CASH_ON_PICKUP, null);
        mockMvc.perform(post("/api/v1/orders")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(emptyCheckout)))
                .andExpect(status().isBadRequest());

        // Add 2x Masala Dosa to cart
        mockMvc.perform(post("/api/v1/cart/items")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new AddToCartRequest(dosa.getId(), 2))))
                .andExpect(status().isOk());

        // Place order (2 * 80 = 160.00, 5% tax = 8.00, total = 168.00)
        PlaceOrderRequest checkout = new PlaceOrderRequest(
                "12:30 PM - 12:45 PM", PaymentMethod.MOCK_ONLINE, "Extra sambar");
        MvcResult orderResult = mockMvc.perform(post("/api/v1/orders")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(checkout)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.orderNumber", startsWith("UC-")))
                .andExpect(jsonPath("$.data.status").value("PLACED"))
                .andExpect(jsonPath("$.data.subtotal").value(160.0))
                .andExpect(jsonPath("$.data.taxAmount").value(8.0))
                .andExpect(jsonPath("$.data.totalAmount").value(168.0))
                .andExpect(jsonPath("$.data.items", hasSize(1)))
                .andExpect(jsonPath("$.data.payment.paymentMethod").value("MOCK_ONLINE"))
                .andExpect(jsonPath("$.data.payment.paymentStatus").value("PENDING"))
                .andReturn();

        JsonNode orderJson = objectMapper.readTree(orderResult.getResponse().getContentAsString());
        long orderId = orderJson.path("data").path("id").asLong();

        // Stock decremented from 10 to 8
        assertEquals(8, menuItemRepository.findById(dosa.getId()).orElseThrow().getStockQuantity());

        // Cart is cleared
        mockMvc.perform(get("/api/v1/cart").cookie(studentCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.items", hasSize(0)));

        // Active order & history
        mockMvc.perform(get("/api/v1/orders/active").cookie(studentCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.id").value(orderId));

        mockMvc.perform(get("/api/v1/orders").cookie(studentCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.content", hasSize(1)));

        // Another student cannot view or cancel this order
        Cookie otherCookie = registerAndLogin("other.order@university.edu", "STU2026202");
        mockMvc.perform(get("/api/v1/orders/" + orderId).cookie(otherCookie))
                .andExpect(status().isForbidden());

        // Student cancels order -> status CANCELLED and stock restored to 10
        mockMvc.perform(patch("/api/v1/orders/" + orderId + "/cancel")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new CancelOrderRequest("Changed my mind"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.status").value("CANCELLED"))
                .andExpect(jsonPath("$.data.cancellationReason").value("Changed my mind"));

        assertEquals(10, menuItemRepository.findById(dosa.getId()).orElseThrow().getStockQuantity());
    }
}
