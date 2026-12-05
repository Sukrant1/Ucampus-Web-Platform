package com.ucampus.repository;

import com.ucampus.entity.OrderItem;
import java.util.List;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface OrderItemRepository extends JpaRepository<OrderItem, Long> {

    @Query("""
            SELECT oi.menuItem.id, oi.itemNameSnapshot, SUM(oi.quantity) as totalQty, SUM(oi.lineTotal) as totalRevenue
            FROM OrderItem oi
            WHERE oi.order.canteen.id = :canteenId
              AND oi.order.status = 'COMPLETED'
            GROUP BY oi.menuItem.id, oi.itemNameSnapshot
            ORDER BY totalQty DESC
            """)
    List<Object[]> findTopSellingItems(@Param("canteenId") Long canteenId, Pageable pageable);
}
