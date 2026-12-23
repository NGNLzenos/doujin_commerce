# Doujin Commerce Management System

同人商品跨境電商、庫存、物流與權限管理系統。

本專案以實際同人商品代理與販售流程為背景，將商品從中國生產、日本活動販售、台灣庫存與展場販售，到線上訂單與物流紀錄整合至關聯式資料庫中。

跨境多倉、多通路的同人周邊進銷存與物流後台系統。目前已完成資料庫設計、基本後台頁面、REST API、管理員登入與 Docker 啟動。

## 技術棧

- Java 21、Spring Boot 4.1
- Spring Security、Spring Data JPA、Thymeleaf
- MySQL（Docker 使用 8.4）
- Docker Compose

## 快速啟動（Docker）

需要先安裝並開啟 Docker Desktop。以下指令為 PowerShell。

```powershell
Copy-Item .env.example .env
# 編輯 .env，把 change_me 換成自訂的資料庫密碼（只用英文和數字）
docker compose up --build
```

開啟 <http://localhost:8080>。

| Demo 帳號 | Demo 密碼  |
| --------- | ---------- |
| `owner`   | `demo1234` |

此帳號僅供本機展示，請勿用於正式環境。

資料庫只在第一次啟動時匯入。`docker compose down -v` 會刪除容器資料庫，下次啟動重新匯入。

## 本機開發啟動

1. 在 MySQL 建立 `doujin_commerce_db` 並匯入 `backup/doujin_commerce_full_backup.sql`
2. 建立 `src/main/resources/application-local.properties`（不會進 Git）：

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/doujin_commerce_db
spring.datasource.username=你的帳號
spring.datasource.password=你的密碼
```

3. 執行 `.\mvnw.cmd spring-boot:run`

## 目前功能

- 管理員表單登入與登出（BCrypt）
- 商品、庫存、訂單、物流列表頁
- 庫存、訂單、物流的 CRUD REST API（`/api/inventories`、`/api/orders`、`/api/shipments`，使用 HTTP Basic）

## 後續規劃（階段三）

- 以 5 張 RBAC 資料表實作角色權限（目前登入者一律為 ADMIN）
- 下單交易與防超賣
- 跨倉物流調撥
- 營運報表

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
