package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.SalesOrder;
import org.springframework.data.domain.Page;                
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;


import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public interface SalesOrderRepository extends JpaRepository<SalesOrder, Long> {

    // 查詢結果的「外型」：一列資料有這四格
    interface ChannelRevenue {
        Long getChannelId();
        String getCurrency();
        Long getOrderCount();
        BigDecimal getRevenue();
    }

    @Query("""
        SELECT o.channelId AS channelId,
               o.currency AS currency,
               COUNT(o) AS orderCount,
               SUM(o.totalAmount - o.shippingFee) AS revenue
        FROM SalesOrder o
        WHERE o.orderStatus <> 'CANCELLED'
        GROUP BY o.channelId, o.currency
    """)
    List<ChannelRevenue> findChannelRevenue();

    @Query("""
        SELECT o FROM SalesOrder o
        WHERE (:locationId IS NULL OR o.fulfillmentLocationId = :locationId)
          AND (:channelId IS NULL OR o.channelId = :channelId)
          AND (:status IS NULL OR o.orderStatus = :status)
          AND (:fromDate IS NULL OR o.orderDate >= :fromDate)
          AND (:toDate IS NULL OR o.orderDate < :toDate)
    """)
    Page<SalesOrder> search(@Param("locationId") Long locationId,
                            @Param("channelId") Long channelId,
                            @Param("status") String status,
                            @Param("fromDate") LocalDateTime fromDate,
                            @Param("toDate") LocalDateTime toDate,
                            Pageable pageable);
}