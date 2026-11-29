# Hợp đồng API (REST API Contracts): AgriLog AI MVP

**Base URL**: `/api/v1` | **Auth**: JWT Bearer Token (`Authorization: Bearer <access_token>`)  
**Swagger UI**: `/docs` | **OpenAPI Schema**: `/openapi.json`

---

## 1. Quy ước Chung & Phân quyền (RBAC — FR-001)

* **Roles:** `farmer` (Nông dân), `coop_staff` (Cán bộ kỹ thuật HTX), `admin` (Quản trị viên).
* **Error Format:**
  ```json
  {
    "detail": "Mô tả lỗi rõ ràng bằng tiếng Việt",
    "code": "PHI_LOCKED | RATE_LIMITED | VALIDATION_ERROR | FORBIDDEN"
  }
  ```

---

## 2. Nhóm Endpoints

### 2.1. Authentication & Profile (`/auth`)
| Method | Endpoint | Role | Mô tả |
|---|---|---|---|
| `POST` | `/auth/register` | Public | Đăng ký tài khoản hộ nông dân mới (`full_name`, `phone`, `password`). |
| `POST` | `/auth/login` | Public | Đăng nhập bằng SĐT + mật khẩu, trả về `access_token`, `user`. |
| `GET` | `/auth/me` | All | Lấy thông tin người dùng hiện tại. |
| `PATCH` | `/auth/fcm-token` | All | Cập nhật `fcm_token` để nhận Push Notification (FR-007). |

### 2.2. Thửa ruộng & Cây trồng (`/farms`, `/crops`)
| Method | Endpoint | Role | Mô tả |
|---|---|---|---|
| `GET` | `/crops` | All | Danh sách 3 cây trồng chuẩn (Bưởi Da Xanh, Sầu Riêng, Rau ăn lá). |
| `GET` | `/farms` | Farmer (own) / Coop, Admin (all) | Danh sách thửa ruộng kèm trạng thái (`normal`, `phi_locked`, `pest_alert`). |
| `POST` | `/farms` | Farmer | Tạo thửa ruộng mới (`name`, `area_m2`, `soil_type`, `latitude`, `longitude`). |
| `PATCH` | `/farms/{farm_id}` | Farmer (own) / Admin | Cập nhật thông tin thửa ruộng. |

### 2.3. Mùa vụ & Hoãn lịch Linh hoạt (`/seasons`, `/tasks`)
| Method | Endpoint | Role | Mô tả |
|---|---|---|---|
| `POST` | `/seasons` | Farmer | Tạo mùa vụ mới → tự sinh `season_tasks` từ `care_schedule_templates`. |
| `GET` | `/seasons/{season_id}` | Farmer (own) / Coop, Admin | Chi tiết mùa vụ, đồng hồ đếm ngược `phi_unlock_at`, tổng chi phí, danh sách task. |
| `PATCH` | `/seasons/{season_id}/tasks/{task_id}/postpone` | Farmer (own) | Hoãn lịch chăm sóc (FR-014): truyền `days` (`3..5`), `reason`. Tự động tịnh tiến các task `pending` kế tiếp. |
| `PATCH` | `/seasons/{season_id}/tasks/{task_id}/complete` | Farmer (own) | Đánh dấu hoàn thành mốc chăm sóc. |

### 2.4. Nhật ký Canh tác & Khóa Thu hoạch PHI (`/logs`, `/supplies`)
| Method | Endpoint | Role | Mô tả |
|---|---|---|---|
| `GET` | `/supplies` | All | Danh mục phân bón & thuốc BVTV chuẩn VietGAP (lọc theo `category`, `q`). |
| `POST` | `/supplies/custom` | Farmer | Khai báo vật tư ngoài danh mục (`approval_status = pending_review`). |
| `POST` | `/seasons/{season_id}/logs` | Farmer (own) | Tạo nhật ký 1-chạm (`multipart/form-data`: ảnh, `activity_type`, `supply_id` hoặc `custom_supply_name`, `quantity`, `cost_vnd`, `latitude`, `longitude`). |
| `GET` | `/seasons/{season_id}/logs` | Farmer (own) / Coop, Admin | Lấy timeline nhật ký của mùa vụ (ẩn `is_deleted = true`). |
| `DELETE` | `/logs/{log_id}` | Farmer (own) | Xóa mềm nhật ký (`is_deleted = true`) + ghi `audit_trails`. |
| `POST` | `/logs/{log_id}/restore` | Coop, Admin | Khôi phục nhật ký đã xóa mềm + ghi `audit_trails`. |

**Validation đặc biệt tại `POST /seasons/{season_id}/logs`:**
* Nếu `activity_type == "harvest"` và `now() < season.phi_unlock_at` → trả `422 Unprocessable Entity` (`code: "PHI_LOCKED"`), kèm `phi_unlock_at` và số ngày còn lại.
* Nếu `activity_type == "spray"` và vật tư có `phi_days > 0` → tính `phi_end_date`, cập nhật `season.phi_unlock_at` và `farm.status = "phi_locked"`.
* Nếu không gửi GPS → lấy `farm.latitude/longitude` và set `is_estimated_gps = true`.

### 2.5. Trợ lý AI Kỹ sư Nông nghiệp (`/ai`)
| Method | Endpoint | Role | Mô tả |
|---|---|---|---|
| `POST` | `/ai/chat` | Farmer, Coop | Gửi `session_id` (tùy chọn), `crop_code`, `message`. Pipeline: Throttle (3 req/phút) → Prompt Guard → Semantic Cache → RAG + Gemini Key Rotation → FAQ Fallback. |
| `GET` | `/ai/sessions` | Farmer, Coop | Danh sách phiên hội thoại AI của user. |
| `GET` | `/ai/sessions/{session_id}/messages` | Farmer, Coop | Lịch sử tin nhắn trong phiên. |
| `PATCH` | `/ai/messages/{message_id}/feedback` | Farmer, Coop | Đánh giá câu trả lời (`is_helpful: true | false`). |

### 2.6. Quản trị HTX, Cảnh báo Dịch hại & Báo cáo VietGAP (`/coop`, `/warnings`, `/reports`)
| Method | Endpoint | Role | Mô tả |
|---|---|---|---|
| `GET` | `/coop/grid-map` | Coop, Admin | Dữ liệu bản đồ lưới các thửa ruộng + mã màu trạng thái (`normal`, `phi_locked`, `pest_alert`). |
| `PATCH` | `/coop/seasons/{season_id}/review` | Coop, Admin | Phê duyệt (`approved`) hoặc yêu cầu sửa (`revision_required` + `review_note`) kế hoạch mùa vụ (FR-010). |
| `POST` | `/warnings` | Coop, Admin | Phát cảnh báo dịch hại diện rộng + gửi Push Notification tới nông dân cùng cây trồng/khu vực (FR-011). |
| `GET` | `/warnings` | All | Danh sách cảnh báo dịch hại đang hiệu lực. |
| `GET` | `/reports/seasons/{season_id}/vietgap.pdf` | Farmer (own) / Coop, Admin | Xuất sổ nhật ký VietGAP định dạng PDF kèm ảnh chụp & bảng chi phí (FR-012). |
| `GET` | `/reports/seasons/{season_id}/vietgap.xlsx` | Farmer (own) / Coop, Admin | Xuất bảng kê chi phí & nhật ký mùa vụ định dạng Excel (FR-012). |

