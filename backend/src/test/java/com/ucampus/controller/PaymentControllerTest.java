package com.ucampus.controller;

import static org.hamcrest.Matchers.notNullValue;
import static org.hamcrest.Matchers.startsWith;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ucampus.dto.auth.LoginRequest;
import com.ucampus.dto.auth.RegisterRequest;
import com.ucampus.dto.cart.AddToCartRequest;
import com.ucampus.dto.order.PlaceOrderRequest;
import com.ucampus.dto.payment.InitiatePaymentRequest;
import com.ucampus.dto.payment.VerifyPaymentRequest;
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
class PaymentControllerTest {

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

    private MenuItem coffee;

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
        category.setName("Beverages");
        category.setDisplayOrder(1);
        category.setActive(true);
        category = categoryRepository.save(category);

        coffee = new MenuItem();
        coffee.setCanteen(canteen);
        coffee.setCategory(category);
        coffee.setName("Cold Coffee");
        coffee.setDescription("Chilled coffee");
        coffee.setPrice(new BigDecimal("50.00"));
        coffee.setVegetarian(true);
        coffee.setAvailable(true);
        coffee = menuItemRepository.save(coffee);
    }

    private Cookie registerAndLogin(String email, String studentId) throws Exception {
        RegisterRequest register = new RegisterRequest(
                "Payment Student", email, studentId, "9876543210", "StrongPass123", "StrongPass123");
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

    private long createOrderForStudent(Cookie studentCookie, PaymentMethod method) throws Exception {
        mockMvc.perform(post("/api/v1/cart/items")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new AddToCartRequest(coffee.getId(), 2))))
                .andExpect(status().isOk());

        MvcResult orderResult = mockMvc.perform(post("/api/v1/orders")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new PlaceOrderRequest("1:00 PM - 1:15 PM", method, null))))
                .andExpect(status().isCreated())
                .andReturn();

        JsonNode root = objectMapper.readTree(orderResult.getResponse().getContentAsString());
        return root.path("data").path("id").asLong();
    }

    @Test
    void mockOnlineInitiateAndVerifySuccessAndFailure() throws Exception {
        Cookie studentCookie = registerAndLogin("pay.online@university.edu", "STU2026301");
        long orderId = createOrderForStudent(studentCookie, PaymentMethod.MOCK_ONLINE);

        // Initiate MOCK_ONLINE
        MvcResult initResult = mockMvc.perform(post("/api/v1/payments/initiate")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new InitiatePaymentRequest(orderId, PaymentMethod.MOCK_ONLINE))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.paymentMethod").value("MOCK_ONLINE"))
                .andExpect(jsonPath("$.data.paymentStatus").value("PENDING"))
                .andExpect(jsonPath("$.data.providerReference", startsWith("MOCK-")))
                .andReturn();

        String ref = objectMapper.readTree(initResult.getResponse().getContentAsString())
                .path("data").path("providerReference").asText();

        // Verify failure first
        mockMvc.perform(post("/api/v1/payments/verify")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new VerifyPaymentRequest(orderId, ref, false))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.paymentStatus").value("FAILED"));

        // Verify success
        mockMvc.perform(post("/api/v1/payments/verify")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new VerifyPaymentRequest(orderId, ref, true))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.paymentStatus").value("SUCCESS"))
                .andExpect(jsonPath("$.data.paidAt", notNullValue()));

        // Re-verifying already paid order returns 400
        mockMvc.perform(post("/api/v1/payments/verify")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new VerifyPaymentRequest(orderId, ref, true))))
                .andExpect(status().isBadRequest());
    }

    @Test
    void cashOnPickupAndOwnershipCheck() throws Exception {
        Cookie studentCookie = registerAndLogin("pay.cash@university.edu", "STU2026302");
        long orderId = createOrderForStudent(studentCookie, PaymentMethod.CASH_ON_PICKUP);

        MvcResult initResult = mockMvc.perform(post("/api/v1/payments/initiate")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new InitiatePaymentRequest(orderId, PaymentMethod.CASH_ON_PICKUP))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.paymentStatus").value("PENDING"))
                .andExpect(jsonPath("$.data.providerReference", startsWith("COP-")))
                .andReturn();

        String ref = objectMapper.readTree(initResult.getResponse().getContentAsString())
                .path("data").path("providerReference").asText();

        // Student cannot self-verify CASH_ON_PICKUP
        mockMvc.perform(post("/api/v1/payments/verify")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new VerifyPaymentRequest(orderId, ref, true))))
                .andExpect(status().isBadRequest());

        // Another student gets 403
        Cookie otherCookie = registerAndLogin("pay.other@university.edu", "STU2026303");
        mockMvc.perform(post("/api/v1/payments/initiate")
                        .with(csrf())
                        .cookie(otherCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new InitiatePaymentRequest(orderId, PaymentMethod.MOCK_ONLINE))))
                .andExpect(status().isForbidden());
    }

    @Test
    void razorpayInitiateAndVerifyFlow() throws Exception {
        Cookie studentCookie = registerAndLogin("pay.rzp@university.edu", "STU2026304");
        long orderId = createOrderForStudent(studentCookie, PaymentMethod.RAZORPAY);

        MvcResult initResult = mockMvc.perform(post("/api/v1/payments/initiate")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new InitiatePaymentRequest(orderId, PaymentMethod.RAZORPAY))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.paymentMethod").value("RAZORPAY"))
                .andExpect(jsonPath("$.data.paymentStatus").value("PENDING"))
                .andExpect(jsonPath("$.data.providerReference", startsWith("order_rzp_")))
                .andReturn();

        String ref = objectMapper.readTree(initResult.getResponse().getContentAsString())
                .path("data").path("providerReference").asText();

        mockMvc.perform(post("/api/v1/payments/verify")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new VerifyPaymentRequest(orderId, ref, true))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.paymentStatus").value("SUCCESS"))
                .andExpect(jsonPath("$.data.paidAt", notNullValue()));
    }
}
