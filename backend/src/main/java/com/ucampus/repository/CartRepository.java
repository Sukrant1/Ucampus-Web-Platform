package com.ucampus.repository;

import com.ucampus.entity.Cart;
import java.util.Optional;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CartRepository extends JpaRepository<Cart, Long> {
    @EntityGraph(attributePaths = {"items", "items.menuItem", "items.menuItem.category"})
    Optional<Cart> findByUserId(Long userId);
}
