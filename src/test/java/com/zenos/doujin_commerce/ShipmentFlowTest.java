package com.zenos.doujin_commerce;

import com.zenos.doujin_commerce.dto.CreateShipmentRequest;
import com.zenos.doujin_commerce.entity.Shipment;
import com.zenos.doujin_commerce.service.ShipmentFlowService;
import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

@SpringBootTest
@ActiveProfiles({"local", "test"})
class ShipmentFlowTest {

    @Autowired
    private ShipmentFlowService shipmentFlowService;

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    private EntityManager entityManager;

    @Test
    @Transactional
    void receivingTwiceIsRejected() {
        // ① 準備：台灣倉(3) → FF展場(5)，商品 4 兩個
        int originBefore = stockOf(4L, 3L);
        int destinationBefore = stockOf(4L, 5L);

        CreateShipmentRequest request = new CreateShipmentRequest(
                3L, 5L, null, null, "TWD", null, null, null, null, null,
                List.of(new CreateShipmentRequest.Item(4L, 2)));

        Shipment shipment = shipmentFlowService.create(request);
        Long id = shipment.getShipmentId();

        // ② 出貨、第一次簽收
        shipmentFlowService.ship(id);
        shipmentFlowService.receive(id);

        // ③ 第二次簽收要被擋
        ResponseStatusException error = assertThrows(ResponseStatusException.class,
                () -> shipmentFlowService.receive(id));
        assertEquals(409, error.getStatusCode().value());

        // ④ 庫存只加減一次
        entityManager.flush();
        assertEquals(originBefore - 2, stockOf(4L, 3L));
        assertEquals(destinationBefore + 2, stockOf(4L, 5L));
    }

    private int stockOf(Long variantId, Long locationId) {
        return jdbcTemplate.queryForObject(
                "SELECT quantity FROM inventories WHERE variant_id = ? AND location_id = ?",
                Integer.class, variantId, locationId);
    }
}