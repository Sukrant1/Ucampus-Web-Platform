package com.ucampus.controller;

import static org.hamcrest.Matchers.hasSize;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ucampus.dto.auth.LoginRequest;
import com.ucampus.dto.auth.RegisterRequest;
import com.ucampus.dto.cart.AddToCartRequest;
import com.ucampus.dto.cart.UpdateCartItemRequest;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.Category;
import com.ucampus.entity.MenuItem;
import com.ucampus.entity.Role;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.repository.CanteenRepository;
import com.ucampus.repository.CartItemRepository;
import com.ucampus.repository.CartRepository;
import com.ucampus.repository.CategoryRepository;
import com.ucampus.repository.MenuItemRepository;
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
class CartControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private UserRepository userRepository;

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
    private MenuItem unavailableItem;
    private MenuItem limitedStockItem;

    @BeforeEach
    void setup() {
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

        dosa = createItem(canteen, category, "Masala Dosa", "60.00", true, null);
        unavailableItem = createItem(canteen, category, "Special Thali", "120.00", false, null);
        limitedStockItem = createItem(canteen, category, "Filter Coffee", "30.00", true, 3);
    }

    private MenuItem createItem(
            Canteen canteen, Category category, String name, String price, boolean available, Integer stock) {
        MenuItem item = new MenuItem();
        item.setCanteen(canteen);
        item.setCategory(category);
        item.setName(name);
        item.setDescription(name + " description");
        item.setPrice(new BigDecimal(price));
        item.setVegetarian(true);
        item.setAvailable(available);
        item.setStockQuantity(stock);
        return menuItemRepository.save(item);
    }

    private Cookie registerAndLogin(String email, String studentId) throws Exception {
        RegisterRequest register = new RegisterRequest(
                "Test Student", email, studentId, "9876543210", "StrongPass123", "StrongPass123");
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
    void cartLifecycleAndOwnershipIsolation() throws Exception {
        // Unauthenticated request returns 401
        mockMvc.perform(get("/api/v1/cart"))
                .andExpect(status().isUnauthorized());

        Cookie studentCookie = registerAndLogin("cart.student@university.edu", "STU2026101");

        // Initially empty cart
        mockMvc.perform(get("/api/v1/cart").cookie(studentCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.items", hasSize(0)))
                .andExpect(jsonPath("$.data.totalItems").value(0))
                .andExpect(jsonPath("$.data.totalAmount").value(0.0));

        // Add 2x Masala Dosa (60.00 each -> subtotal 120.00, 5% tax = 6.00, total = 126.00)
        MvcResult addResult = mockMvc.perform(post("/api/v1/cart/items")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new AddToCartRequest(dosa.getId(), 2))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.items", hasSize(1)))
                .andExpect(jsonPath("$.data.totalItems").value(2))
                .andExpect(jsonPath("$.data.subtotal").value(120.0))
                .andExpect(jsonPath("$.data.taxAmount").value(6.0))
                .andExpect(jsonPath("$.data.totalAmount").value(126.0))
                .andReturn();

        JsonNode root = objectMapper.readTree(addResult.getResponse().getContentAsString());
        long cartItemId = root.path("data").path("items").get(0).path("id").asLong();

        // Update quantity to 3 (subtotal 180.00, tax 9.00, total 189.00)
        mockMvc.perform(put("/api/v1/cart/items/" + cartItemId)
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new UpdateCartItemRequest(3))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.totalItems").value(3))
                .andExpect(jsonPath("$.data.subtotal").value(180.0))
                .andExpect(jsonPath("$.data.taxAmount").value(9.0))
                .andExpect(jsonPath("$.data.totalAmount").value(189.0));

        // Another student cannot modify or delete first student's cart item
        Cookie otherStudentCookie = registerAndLogin("other.student@university.edu", "STU2026102");
        mockMvc.perform(put("/api/v1/cart/items/" + cartItemId)
                        .with(csrf())
                        .cookie(otherStudentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new UpdateCartItemRequest(1))))
                .andExpect(status().isNotFound());

        mockMvc.perform(delete("/api/v1/cart/items/" + cartItemId)
                        .with(csrf())
                        .cookie(otherStudentCookie))
                .andExpect(status().isNotFound());

        // First student deletes the item
        mockMvc.perform(delete("/api/v1/cart/items/" + cartItemId)
                        .with(csrf())
                        .cookie(studentCookie))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.items", hasSize(0)))
                .andExpect(jsonPath("$.data.totalItems").value(0));
    }

    @Test
    void addUnavailableOrExceedingStockReturnsBadRequest() throws Exception {
        Cookie studentCookie = registerAndLogin("stock.student@university.edu", "STU2026103");

        // Unavailable item -> 400
        mockMvc.perform(post("/api/v1/cart/items")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new AddToCartRequest(unavailableItem.getId(), 1))))
                .andExpect(status().isBadRequest());

        // Exceeds stock (stock is 3, requesting 4) -> 400
        mockMvc.perform(post("/api/v1/cart/items")
                        .with(csrf())
                        .cookie(studentCookie)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new AddToCartRequest(limitedStockItem.getId(), 4))))
                .andExpect(status().isBadRequest());
    }
}
