package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.SalesOrderItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.math.BigDecimal;
import java.util.List;

public interface SalesOrderItemRepository extends JpaRepository<SalesOrderItem, Long> {

    List<SalesOrderItem> findByOrderId(Long orderId);

    interface ChannelCost {
        Long getChannelId();
        BigDecimal getCost();
    }

    @Query("""
        SELECT o.channelId AS channelId,
               SUM(i.quantity * COALESCE(v.manufacturingCost, 0)) AS cost
        FROM SalesOrderItem i
        JOIN SalesOrder o ON o.orderId = i.orderId
        JOIN ProductVariant v ON v.variantId = i.variantId
        WHERE o.orderStatus <> 'CANCELLED'
        GROUP BY o.channelId
    """)
    List<ChannelCost> findChannelCost();

    interface VariantChannelSales {
        Long getVariantId();
        Long getChannelId();
        Long getQuantity();
    }

    @Query("""
        SELECT i.variantId AS variantId,
               o.channelId AS channelId,
               SUM(i.quantity) AS quantity
        FROM SalesOrderItem i
        JOIN SalesOrder o ON o.orderId = i.orderId
        WHERE o.orderStatus <> 'CANCELLED'
        GROUP BY i.variantId, o.channelId
    """)
    List<VariantChannelSales> findVariantChannelSales();
}