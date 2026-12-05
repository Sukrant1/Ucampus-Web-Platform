package com.ucampus.service;

import com.ucampus.dto.cart.AddToCartRequest;
import com.ucampus.dto.cart.CartItemResponse;
import com.ucampus.dto.cart.CartResponse;
import com.ucampus.dto.cart.UpdateCartItemRequest;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.Cart;
import com.ucampus.entity.CartItem;
import com.ucampus.entity.MenuItem;
import com.ucampus.entity.User;
import com.ucampus.exception.BadRequestException;
import com.ucampus.exception.ConflictException;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.repository.CartItemRepository;
import com.ucampus.repository.CartRepository;
import com.ucampus.repository.MenuItemRepository;
import com.ucampus.repository.UserRepository;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CartService {

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final MenuItemRepository menuItemRepository;
    private final UserRepository userRepository;
    private final CanteenService canteenService;
    private final BigDecimal taxRate;

    public CartService(
            CartRepository cartRepository,
            CartItemRepository cartItemRepository,
            MenuItemRepository menuItemRepository,
            UserRepository userRepository,
            CanteenService canteenService,
            @Value("${ucampus.business.tax-rate}") BigDecimal taxRate) {
        this.cartRepository = cartRepository;
        this.cartItemRepository = cartItemRepository;
        this.menuItemRepository = menuItemRepository;
        this.userRepository = userRepository;
        this.canteenService = canteenService;
        this.taxRate = taxRate;
    }

    @Transactional(readOnly = true)
    public CartResponse getCart(Long userId) {
        return cartRepository.findByUserId(userId)
                .map(this::buildCartResponse)
                .orElseGet(() -> new CartResponse(
                        null, null, null, List.of(), 0,
                        BigDecimal.ZERO.setScale(2, RoundingMode.HALF_UP),
                        taxRate,
                        BigDecimal.ZERO.setScale(2, RoundingMode.HALF_UP),
                        BigDecimal.ZERO.setScale(2, RoundingMode.HALF_UP),
                        false
                ));
    }

    @Transactional
    public CartResponse addItem(Long userId, AddToCartRequest request) {
        MenuItem menuItem = menuItemRepository.findById(request.menuItemId())
                .orElseThrow(() -> new ResourceNotFoundException("Menu item not found"));

        if (!menuItem.isAvailable() || !menuItem.getCategory().isActive()) {
            throw new BadRequestException("This item is currently unavailable");
        }

        Cart cart = getOrCreateCart(userId, menuItem.getCanteen());
        if (!cart.getCanteen().getId().equals(menuItem.getCanteen().getId())) {
            if (!cart.getItems().isEmpty() && !Boolean.TRUE.equals(request.replaceCart())) {
                throw new ConflictException(
                        "Your cart contains items from " + cart.getCanteen().getName()
                                + ". Clear cart to order from " + menuItem.getCanteen().getName() + "?");
            }
            List<CartItem> oldItems = List.copyOf(cart.getItems());
            cart.getItems().clear();
            cartItemRepository.deleteAll(oldItems);
            cart.setCanteen(menuItem.getCanteen());
            cart = cartRepository.save(cart);
        }
        CartItem cartItem = cartItemRepository.findByCartIdAndMenuItemId(cart.getId(), menuItem.getId())
                .orElse(null);

        int newQty = (cartItem != null ? cartItem.getQuantity() : 0) + request.quantity();
        if (newQty > 20) {
            throw new BadRequestException("Maximum 20 units per item allowed");
        }
        if (menuItem.getStockQuantity() != null && newQty > menuItem.getStockQuantity()) {
            throw new BadRequestException("Only " + menuItem.getStockQuantity() + " units left in stock");
        }

        if (cartItem == null) {
            cartItem = new CartItem();
            cartItem.setCart(cart);
            cartItem.setMenuItem(menuItem);
            cart.getItems().add(cartItem);
        }
        cartItem.setQuantity(newQty);
        cartItemRepository.save(cartItem);

        return buildCartResponse(cartRepository.findByUserId(userId).orElse(cart));
    }

    @Transactional
    public CartResponse updateItemQuantity(Long userId, Long cartItemId, UpdateCartItemRequest request) {
        CartItem item = cartItemRepository.findByIdAndCartUserId(cartItemId, userId)
                .orElseThrow(() -> new ResourceNotFoundException("Cart item not found"));

        MenuItem menuItem = item.getMenuItem();
        if (!menuItem.isAvailable()) {
            throw new BadRequestException("This item is currently unavailable");
        }
        if (menuItem.getStockQuantity() != null && request.quantity() > menuItem.getStockQuantity()) {
            throw new BadRequestException("Only " + menuItem.getStockQuantity() + " units left in stock");
        }

        item.setQuantity(request.quantity());
        cartItemRepository.save(item);
        return getCart(userId);
    }

    @Transactional
    public CartResponse removeItem(Long userId, Long cartItemId) {
        CartItem item = cartItemRepository.findByIdAndCartUserId(cartItemId, userId)
                .orElseThrow(() -> new ResourceNotFoundException("Cart item not found"));
        Cart cart = item.getCart();
        cart.getItems().remove(item);
        cartItemRepository.delete(item);
        return getCart(userId);
    }

    @Transactional
    public CartResponse clearCart(Long userId) {
        cartRepository.findByUserId(userId).ifPresent(cart -> {
            List<CartItem> itemsToDelete = List.copyOf(cart.getItems());
            cart.getItems().clear();
            cartItemRepository.deleteAll(itemsToDelete);
            cartRepository.save(cart);
        });
        return getCart(userId);
    }

    private Cart getOrCreateCart(Long userId, Canteen canteen) {
        return cartRepository.findByUserId(userId).orElseGet(() -> {
            User user = userRepository.findById(userId)
                    .orElseThrow(() -> new ResourceNotFoundException("User not found"));
            Cart newCart = new Cart();
            newCart.setUser(user);
            newCart.setCanteen(canteen != null ? canteen : canteenService.getDefaultActiveCanteen());
            return cartRepository.save(newCart);
        });
    }

    private CartResponse buildCartResponse(Cart cart) {
        BigDecimal subtotal = BigDecimal.ZERO;
        int totalItems = 0;
        boolean hasUnavailable = false;

        List<CartItemResponse> itemResponses = new java.util.ArrayList<>();
        for (CartItem ci : cart.getItems()) {
            MenuItem mi = ci.getMenuItem();
            boolean available = mi.isAvailable()
                    && mi.getCategory().isActive()
                    && (mi.getStockQuantity() == null || mi.getStockQuantity() >= ci.getQuantity());
            if (!available) {
                hasUnavailable = true;
            }
            BigDecimal lineTotal = mi.getPrice()
                    .multiply(BigDecimal.valueOf(ci.getQuantity()))
                    .setScale(2, RoundingMode.HALF_UP);
            subtotal = subtotal.add(lineTotal);
            totalItems += ci.getQuantity();

            itemResponses.add(new CartItemResponse(
                    ci.getId(),
                    mi.getId(),
                    mi.getName(),
                    mi.getCategory().getName(),
                    mi.getImageUrl(),
                    mi.getPrice(),
                    ci.getQuantity(),
                    lineTotal,
                    available,
                    mi.isVegetarian()
            ));
        }

        subtotal = subtotal.setScale(2, RoundingMode.HALF_UP);
        BigDecimal taxAmount = subtotal.multiply(taxRate).setScale(2, RoundingMode.HALF_UP);
        BigDecimal totalAmount = subtotal.add(taxAmount).setScale(2, RoundingMode.HALF_UP);

        return new CartResponse(
                cart.getId(),
                cart.getCanteen() != null ? cart.getCanteen().getId() : null,
                cart.getCanteen() != null ? cart.getCanteen().getName() : null,
                itemResponses,
                totalItems,
                subtotal,
                taxRate,
                taxAmount,
                totalAmount,
                hasUnavailable
        );
    }
}
