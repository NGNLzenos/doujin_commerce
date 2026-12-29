package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.SalesOrder;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.math.BigDecimal;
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
}