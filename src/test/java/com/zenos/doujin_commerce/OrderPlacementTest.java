package com.zenos.doujin_commerce;

import com.zenos.doujin_commerce.dto.CreateOrderRequest;
import com.zenos.doujin_commerce.entity.SalesOrder;
import com.zenos.doujin_commerce.service.OrderPlacementService;
import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;   // 新增

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;     // 新增

@SpringBootTest
@ActiveProfiles({"local", "test"})
class OrderPlacementTest {

    @Autowired
    private OrderPlacementService orderPlacementService;

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    private EntityManager entityManager;

    @Test
    @Transactional
    void placingOrderDeductsStock() {
        int before = stockOf(4L, 3L);

        CreateOrderRequest request = new CreateOrderRequest(
                4L, 3L, null, List.of(new CreateOrderRequest.Item(4L, 2)));
        SalesOrder order = orderPlacementService.place(request);
        entityManager.flush();

        assertEquals(before - 2, stockOf(4L, 3L));
        assertEquals("COMPLETED", order.getOrderStatus());
        assertEquals("TWD", order.getCurrency());

        int change = jdbcTemplate.queryForObject(
                "SELECT quantity_change FROM inventory_transactions "
                        + "WHERE reference_type = 'ORDER' AND reference_id = ?",
                Integer.class, order.getOrderId());
        assertEquals(-2, change);
    }

    // 整個方法新增。注意：這裡不能加 @Transactional
    @Test
    void insufficientStockRollsBackWholeOrder() {
        int stock4 = stockOf(4L, 3L);
        int stock5 = stockOf(5L, 3L);
        int orders = orderCount();

        // 第一項夠、第二項故意不夠
        CreateOrderRequest request = new CreateOrderRequest(4L, 3L, null, List.of(
                new CreateOrderRequest.Item(4L, 1),
                new CreateOrderRequest.Item(5L, 99999)));

        assertThrows(ResponseStatusException.class,
                () -> orderPlacementService.place(request));

        assertEquals(stock4, stockOf(4L, 3L));
        assertEquals(stock5, stockOf(5L, 3L));
        assertEquals(orders, orderCount());
    }

    private int stockOf(Long variantId, Long locationId) {
        return jdbcTemplate.queryForObject(
                "SELECT quantity FROM inventories WHERE variant_id = ? AND location_id = ?",
                Integer.class, variantId, locationId);
    }

    private int orderCount() {   // 新增
        return jdbcTemplate.queryForObject("SELECT COUNT(*) FROM sales_orders", Integer.class);
    }
}