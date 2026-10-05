USE doujin_commerce_db;

-- =====================================================
-- A. Integrity Checks
-- =====================================================

-- 1. 檢查負庫存 / reserved_quantity 異常
SELECT
    pv.sku,
    l.location_name,
    i.quantity,
    i.reserved_quantity
FROM inventories i
JOIN product_variants pv
    ON i.variant_id = pv.variant_id
JOIN locations l
    ON i.location_id = l.location_id
WHERE i.quantity < 0
   OR i.reserved_quantity < 0
   OR i.reserved_quantity > i.quantity;


-- 2. 檢查訂單主檔金額與明細是否一致
SELECT
    so.order_number,
    so.subtotal,
    SUM(soi.subtotal) AS calculated_subtotal,
    so.total_amount,
    SUM(soi.subtotal)
        - so.discount_amount
        + so.shipping_fee AS calculated_total
FROM sales_orders so
JOIN sales_order_items soi
    ON so.order_id = soi.order_id
GROUP BY
    so.order_id,
    so.order_number,
    so.subtotal,
    so.discount_amount,
    so.shipping_fee,
    so.total_amount
HAVING
       so.subtotal <> SUM(soi.subtotal)
    OR so.total_amount <>
       SUM(soi.subtotal)
       - so.discount_amount
       + so.shipping_fee;


-- 3. 檢查 shipment 是否沒有 shipment_items
SELECT
    s.shipment_id,
    s.shipment_number
FROM shipments s
LEFT JOIN shipment_items si
    ON s.shipment_id = si.shipment_id
GROUP BY
    s.shipment_id,
    s.shipment_number
HAVING COUNT(si.shipment_item_id) = 0;


-- 4. 檢查 TRANSFER_OUT / TRANSFER_IN 是否成對
SELECT
    s.shipment_number,
    SUM(
        CASE
            WHEN it.transaction_type = 'TRANSFER_OUT'
            THEN 1 ELSE 0
        END
    ) AS transfer_out_count,
    SUM(
        CASE
            WHEN it.transaction_type = 'TRANSFER_IN'
            THEN 1 ELSE 0
        END
    ) AS transfer_in_count
FROM shipments s
LEFT JOIN inventory_transactions it
    ON it.reference_type = 'SHIPMENT'
   AND it.reference_id = s.shipment_id
GROUP BY
    s.shipment_id,
    s.shipment_number
HAVING transfer_out_count <> transfer_in_count
    OR transfer_out_count = 0;


-- 5. 檢查訂單 item 數量與 SALE transaction 數量
SELECT
    so.order_id,
    so.order_number,
    COUNT(DISTINCT soi.order_item_id) AS item_count,
    COUNT(DISTINCT it.transaction_id) AS sale_transaction_count
FROM sales_orders so
JOIN sales_order_items soi
    ON so.order_id = soi.order_id
LEFT JOIN inventory_transactions it
    ON it.reference_type = 'ORDER'
   AND it.reference_id = so.order_id
   AND it.transaction_type = 'SALE'
GROUP BY
    so.order_id,
    so.order_number
HAVING item_count <> sale_transaction_count;


-- =====================================================
-- B. Inventory Reports
-- =====================================================

-- 6. 目前各地庫存
SELECT
    pv.sku,
    p.product_name,
    l.country_code,
    l.location_name,
    i.quantity,
    i.reserved_quantity,
    i.quantity - i.reserved_quantity AS available_quantity
FROM inventories i
JOIN product_variants pv
    ON i.variant_id = pv.variant_id
JOIN products p
    ON pv.product_id = p.product_id
JOIN locations l
    ON i.location_id = l.location_id
ORDER BY
    pv.sku,
    l.country_code,
    l.location_name;


-- 7. 只看目前有庫存的地點
SELECT
    pv.sku,
    l.location_name,
    i.quantity
FROM inventories i
JOIN product_variants pv
    ON i.variant_id = pv.variant_id
JOIN locations l
    ON i.location_id = l.location_id
WHERE i.quantity > 0
ORDER BY
    pv.sku,
    l.location_name;


-- 8. C107 最終庫存
SELECT
    pv.sku,
    l.location_name,
    i.quantity
FROM inventories i
JOIN product_variants pv
    ON i.variant_id = pv.variant_id
JOIN locations l
    ON i.location_id = l.location_id
WHERE pv.sku LIKE 'KYA-C107-%'
ORDER BY
    pv.sku,
    l.location_name;


-- 9. C108 最終庫存
SELECT
    pv.sku,
    l.location_name,
    i.quantity
FROM inventories i
JOIN product_variants pv
    ON i.variant_id = pv.variant_id
JOIN locations l
    ON i.location_id = l.location_id
WHERE pv.sku LIKE 'KYA-C108-%'
ORDER BY
    pv.sku,
    l.location_name;


-- =====================================================
-- C. Sales Reports
-- =====================================================

-- 10. 各通路營收
-- 注意：不同 currency 不應直接相加
SELECT
    sc.channel_name,
    so.currency,
    COUNT(DISTINCT so.order_id) AS order_count,
    SUM(so.total_amount) AS revenue
FROM sales_orders so
JOIN sales_channels sc
    ON so.channel_id = sc.channel_id
GROUP BY
    sc.channel_name,
    so.currency
ORDER BY
    so.currency,
    revenue DESC;


-- 11. 商品銷量排行
SELECT
    pv.sku,
    p.product_name,
    SUM(soi.quantity) AS total_sold
FROM sales_order_items soi
JOIN product_variants pv
    ON soi.variant_id = pv.variant_id
JOIN products p
    ON pv.product_id = p.product_id
GROUP BY
    pv.variant_id,
    pv.sku,
    p.product_name
ORDER BY total_sold DESC;


-- 12. C107 / C108 COMIKET 銷售比較
SELECT
    CASE
        WHEN pv.sku LIKE 'KYA-C107-%' THEN 'C107'
        WHEN pv.sku LIKE 'KYA-C108-%' THEN 'C108'
        ELSE 'OTHER'
    END AS season,
    SUM(soi.quantity) AS total_units_sold,
    SUM(soi.subtotal) AS revenue_jpy
FROM sales_order_items soi
JOIN sales_orders so
    ON soi.order_id = so.order_id
JOIN sales_channels sc
    ON so.channel_id = sc.channel_id
JOIN product_variants pv
    ON soi.variant_id = pv.variant_id
WHERE sc.channel_name = 'COMIKET'
GROUP BY season
ORDER BY season;


-- 13. 台灣各通路營收
SELECT
    sc.channel_name,
    COUNT(DISTINCT so.order_id) AS order_count,
    SUM(so.total_amount) AS revenue_twd
FROM sales_orders so
JOIN sales_channels sc
    ON so.channel_id = sc.channel_id
WHERE so.currency = 'TWD'
GROUP BY sc.channel_name
ORDER BY revenue_twd DESC;


-- =====================================================
-- D. Logistics / RBAC Reports
-- =====================================================

-- 14. 所有物流歷史
SELECT
    s.shipment_number,
    ol.location_name AS origin,
    dl.location_name AS destination,
    s.status,
    s.currency,
    s.shipping_cost,
    s.customs_duty,
    s.other_fee,
    s.shipped_at,
    s.arrived_at
FROM shipments s
JOIN locations ol
    ON s.origin_location_id = ol.location_id
JOIN locations dl
    ON s.destination_location_id = dl.location_id
ORDER BY s.shipment_id;


-- 15. 每批 shipment 商品數量
SELECT
    s.shipment_number,
    COUNT(si.shipment_item_id) AS sku_count,
    SUM(si.quantity) AS total_quantity
FROM shipments s
JOIN shipment_items si
    ON s.shipment_id = si.shipment_id
GROUP BY
    s.shipment_id,
    s.shipment_number
ORDER BY s.shipment_id;


-- 16. Shipment tracking timeline
SELECT
    s.shipment_number,
    st.status,
    st.location_description,
    st.description,
    st.event_time
FROM shipment_tracking st
JOIN shipments s
    ON st.shipment_id = s.shipment_id
ORDER BY
    s.shipment_id,
    st.event_time,
    st.tracking_event_id;


-- 17. Admin → Role
SELECT
    a.username,
    a.display_name,
    r.role_code,
    r.role_name
FROM admins a
JOIN admin_roles ar
    ON a.admin_id = ar.admin_id
JOIN roles r
    ON ar.role_id = r.role_id
ORDER BY a.admin_id;


-- 18. Role → Permission
SELECT
    r.role_code,
    p.permission_code,
    p.permission_name
FROM roles r
JOIN role_permissions rp
    ON r.role_id = rp.role_id
JOIN permissions p
    ON rp.permission_id = p.permission_id
ORDER BY
    r.role_code,
    p.permission_code;


-- 19. 每個角色擁有多少權限
SELECT
    r.role_code,
    COUNT(rp.permission_id) AS permission_count
FROM roles r
LEFT JOIN role_permissions rp
    ON r.role_id = rp.role_id
GROUP BY
    r.role_id,
    r.role_code
ORDER BY permission_count DESC;


-- 20. 完整 Admin → Role → Permission
SELECT
    a.username,
    a.display_name,
    r.role_code,
    p.permission_code
FROM admins a
JOIN admin_roles ar
    ON a.admin_id = ar.admin_id
JOIN roles r
    ON ar.role_id = r.role_id
JOIN role_permissions rp
    ON r.role_id = rp.role_id
JOIN permissions p
    ON rp.permission_id = p.permission_id
ORDER BY
    a.username,
    p.permission_code;