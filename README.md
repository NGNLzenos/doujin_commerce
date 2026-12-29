# Doujin Commerce Management System

同人商品跨境電商、庫存、物流與權限管理系統。

本專案以實際同人商品代理與販售流程為背景，將商品從中國生產、日本活動販售、台灣庫存與展場販售，到線上訂單與物流紀錄整合至關聯式資料庫中。

## 技術棧

- Java 21、Spring Boot 4.1
- Spring Security、Spring Data JPA、Thymeleaf
- MySQL（Docker 使用 8.4）
- JUnit 5、MockMvc
- Docker Compose

## 主要功能

- 管理員登入（BCrypt），依 RBAC 資料表控管網頁與 API 權限
- 下單交易：扣庫存並寫入庫存異動紀錄，任一品項不足則整筆回滾，以資料列鎖防止超賣
- 跨倉物流：建立、出貨、簽收，阻擋重複簽收
- 營運儀表板：各通路營收、手續費、成本、利潤與低庫存預警（日幣暫以固定匯率 5:1 換算台幣）
- 訂單與庫存的多條件篩選與分頁

## REST API（HTTP Basic）

| 路徑                                        | 功能       |
| ------------------------------------------- | ---------- |
| `GET /api/inventories`、`/{id}`             | 查詢庫存   |
| `GET /api/orders`、`/{id}`                  | 查詢訂單   |
| `POST /api/orders`                          | 下單       |
| `GET /api/shipments`、`/{id}`               | 查詢物流   |
| `POST /api/shipments`                       | 建立物流單 |
| `POST /api/shipments/{id}/ship`、`/receive` | 出貨、簽收 |

## 快速啟動（Docker）

需要先安裝並開啟 Docker Desktop。以下指令為 PowerShell。

```powershell
Copy-Item .env.example .env
# 編輯 .env，把 change_me 換成自訂的資料庫密碼（只用英文和數字）
docker compose up --build
```

開啟 <http://localhost:8080>。

| Demo 帳號     | Demo 密碼  | 角色                               |
| ------------- | ---------- | ---------------------------------- |
| `owner`       | `demo1234` | 系統負責人（全部權限）             |
| `event_staff` | `demo1234` | 展場販售人員（看不到物流與儀表板） |

帳號僅供本機展示，請勿用於正式環境。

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

## 執行測試

1. 另外建立 `doujin_commerce_test` 資料庫，匯入同一份備份 SQL
2. 執行 `.\mvnw.cmd test`

測試涵蓋下單扣庫存、庫存不足回滾、重複簽收與權限控管。
