package com.ucampus.repository;

import com.ucampus.entity.CartItem;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CartItemRepository extends JpaRepository<CartItem, Long> {
    Optional<CartItem> findByCartIdAndMenuItemId(Long cartId, Long menuItemId);
    Optional<CartItem> findByIdAndCartUserId(Long id, Long userId);
}
