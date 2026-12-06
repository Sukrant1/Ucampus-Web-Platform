package com.ucampus.repository;

import com.ucampus.entity.Order;
import com.ucampus.entity.enums.OrderStatus;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface OrderRepository extends JpaRepository<Order, Long>, JpaSpecificationExecutor<Order> {

    @EntityGraph(attributePaths = {"items", "payment", "canteen"})
    Optional<Order> findWithDetailsById(Long id);

    @EntityGraph(attributePaths = {"items", "payment"})
    Page<Order> findByUserIdOrderByCreatedAtDesc(Long userId, Pageable pageable);

    Optional<Order> findFirstByUserIdAndStatusInOrderByCreatedAtDesc(Long userId, Collection<OrderStatus> statuses);

    @EntityGraph(attributePaths = {"items", "payment", "user", "canteen"})
    List<Order> findByCanteenIdAndStatusInOrderByCreatedAtAsc(Long canteenId, Collection<OrderStatus> statuses);

    @EntityGraph(attributePaths = {"items", "payment", "user", "canteen"})
    List<Order> findByStatusInOrderByCreatedAtAsc(Collection<OrderStatus> statuses);

    long countByCanteenIdAndStatus(Long canteenId, OrderStatus status);

    long countByCanteenId(Long canteenId);

    @Query("""
            SELECT COALESCE(SUM(o.totalAmount), 0)
            FROM Order o
            WHERE o.canteen.id = :canteenId
              AND o.status = :status
            """)
    BigDecimal sumTotalAmountByCanteenAndStatus(@Param("canteenId") Long canteenId,
                                                @Param("status") OrderStatus status);

    @Query("""
            SELECT COALESCE(SUM(o.totalAmount), 0)
            FROM Order o
            WHERE o.canteen.id = :canteenId
              AND o.status = 'COMPLETED'
              AND o.createdAt >= :since
            """)
    BigDecimal sumCompletedRevenueSince(@Param("canteenId") Long canteenId,
                                        @Param("since") Instant since);

    @EntityGraph(attributePaths = {"user", "payment", "canteen", "items"})
    List<Order> findTop10ByCanteenIdOrderByCreatedAtDesc(Long canteenId);

    long countByStatus(OrderStatus status);

    @Query("SELECT COALESCE(SUM(o.totalAmount), 0) FROM Order o WHERE o.status = :status")
    BigDecimal sumTotalAmountByStatus(@Param("status") OrderStatus status);

    @Query("SELECT COALESCE(SUM(o.totalAmount), 0) FROM Order o WHERE o.status = 'COMPLETED' AND o.createdAt >= :since")
    BigDecimal sumAllCompletedRevenueSince(@Param("since") Instant since);

    @EntityGraph(attributePaths = {"user", "payment", "canteen", "items"})
    List<Order> findTop10ByOrderByCreatedAtDesc();
}
