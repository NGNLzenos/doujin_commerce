# Doujin Commerce Management System

同人商品跨境電商、庫存、物流與權限管理系統。

本專案以實際同人商品代理與販售流程為背景，將商品從中國生產、日本活動販售、台灣庫存與展場販售，到線上訂單與物流紀錄整合至關聯式資料庫中。

目前階段完成 MySQL Database Design，後續將開發 Backend API 與管理系統介面。

---

## Project Background

實際商業流程包含：

中國工廠
↓
日本倉庫
↓
COMIKET
↓
日本剩貨
↓
台灣倉庫
├─ FF
├─ TICA
├─ 官方網站
└─ 買動漫

系統需要處理：

- 商品與 SKU
- 生產工廠
- 多地點庫存
- 跨國物流
- 展場銷售
- 官方網站訂單
- 第三方電商平台訂單
- 顧客資料
- 庫存異動紀錄
- 管理員角色與權限

---

## Main Business Flow

### Production

商品由中國工廠生產。

庫存透過 `inventory_transactions` 紀錄：

- PRODUCTION
- TRANSFER_OUT
- TRANSFER_IN
- SALE

---

### Japan Sales

部分商品由中國工廠運送至日本。

流程：

China Factory
→ Japan Warehouse
→ COMIKET Event

活動結束後剩餘商品：

COMIKET
→ Japan Warehouse

---

### Taiwan Sales

日本剩餘庫存與部分中國剩餘庫存會轉運至台灣。

Taiwan Warehouse 可供：

- FF
- TICA
- 官方網站
- 買動漫

等通路販售。

---

## Database Design

目前資料庫共包含 20 張資料表。

### Product

- artists
- product_categories
- products
- product_variants
- factories

### Inventory

- locations
- inventories
- inventory_transactions

### Sales

- sales_channels
- customers
- sales_orders
- sales_order_items

### Logistics

- shipments
- shipment_items
- shipment_tracking

### RBAC

- admins
- roles
- permissions
- admin_roles
- role_permissions

---

## Inventory Design

`inventories` 儲存各 SKU 在各地點目前的庫存狀態。

每個：

`variant_id + location_id`

只能存在一筆庫存紀錄。

實際庫存異動歷程則存放於：

`inventory_transactions`

例如：

```text
PRODUCTION      +1000
TRANSFER_OUT    -1000
TRANSFER_IN     +1000
SALE            -650
```
