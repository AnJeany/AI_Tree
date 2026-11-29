# Thiết kế Mô hình Dữ liệu (Data Model): AgriLog AI MVP

**Branch**: `001-agrilog-mvp` | **Hệ quản trị CSDL**: PostgreSQL 15+ (`uuid-ossp`, `pgvector`)  
**Số lượng bảng**: 13 bảng chuẩn hóa (đáp ứng yêu cầu $\ge 8$ bảng của [constitution.md](../../.specify/memory/constitution.md)).

---

## 1. Sơ đồ Thực thể Kết hợp (ERD)

```mermaid
erDiagram
    users ||--o{ farms : "owns"
    users ||--o{ farming_activity_logs : "records"
    users ||--o{ audit_trails : "performs"
    users ||--o{ pest_warnings : "issues"
    users ||--o{ ai_chat_sessions : "starts"

    farms ||--o{ crop_seasons : "hosts"
    crops ||--o{ care_schedule_templates : "defines"
    crops ||--o{ crop_seasons : "planted_in"
    crops ||--o{ pest_warnings : "affects"

    agricultural_supplies ||--o{ care_schedule_templates : "recommended_for"
    agricultural_supplies ||--o{ farming_activity_logs : "used_in"

    crop_seasons ||--o{ season_tasks : "contains"
    crop_seasons ||--o{ farming_activity_logs : "logs"
    season_tasks ||--o{ farming_activity_logs : "fulfilled_by"

    ai_chat_sessions ||--o{ ai_chat_messages : "contains"
```

---

## 2. Chi tiết Các Bảng Dữ Liệu

### 2.1. `users` (Người dùng — FR-001)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK, default `gen_random_uuid()` |
| `full_name` | `VARCHAR(120)` | NOT NULL |
| `phone` | `VARCHAR(20)` | UNIQUE, NOT NULL (tài khoản đăng nhập) |
| `password_hash` | `TEXT` | NOT NULL (bcrypt/argon2) |
| `role` | `VARCHAR(20)` | NOT NULL (`admin` \| `coop_staff` \| `farmer`) |
| `fcm_token` | `TEXT` | NULLABLE (token nhận Push Notification) |
| `is_active` | `BOOLEAN` | NOT NULL, default `true` |
| `created_at` | `TIMESTAMPTZ` | NOT NULL, default `now()` |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL, default `now()` |

### 2.2. `farms` (Thửa ruộng / Lô đất — FR-002, US4)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `owner_id` | `UUID` | FK → `users.id`, NOT NULL |
| `name` | `VARCHAR(150)` | NOT NULL |
| `area_m2` | `NUMERIC(10,2)` | NOT NULL, CHECK (`area_m2 > 0`) |
| `soil_type` | `VARCHAR(80)` | NOT NULL (Đất xám, Đất đỏ bazan, Đất thịt...) |
| `latitude` | `DOUBLE PRECISION` | NOT NULL (tọa độ mặc định khi mất GPS) |
| `longitude` | `DOUBLE PRECISION` | NOT NULL |
| `grid_row` | `INT` | NULLABLE (tọa độ hàng trên Grid Map Web HTX) |
| `grid_col` | `INT` | NULLABLE (tọa độ cột trên Grid Map Web HTX) |
| `status` | `VARCHAR(20)` | NOT NULL (`normal` \| `phi_locked` \| `pest_alert`) |
| `created_at` | `TIMESTAMPTZ` | NOT NULL |

### 2.3. `crops` (Danh mục Cây trồng Đông Nam Bộ — FR-003, ADR-005)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `code` | `VARCHAR(40)` | UNIQUE, NOT NULL (`buoi_da_xanh` \| `sau_rieng` \| `rau_an_la`) |
| `name` | `VARCHAR(100)` | NOT NULL |
| `variety` | `VARCHAR(100)` | NULLABLE (Ri6/Monthong, Cải xanh/Xà lách...) |
| `default_duration_days` | `INT` | NOT NULL, CHECK (`default_duration_days > 0`) |
| `description` | `TEXT` | NULLABLE |

### 2.4. `agricultural_supplies` (Danh mục Vật tư Nông nghiệp VietGAP — FR-005)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `name` | `VARCHAR(150)` | NOT NULL |
| `category` | `VARCHAR(30)` | NOT NULL (`fertilizer` \| `pesticide` \| `seed` \| `other`) |
| `active_ingredient` | `VARCHAR(150)` | NULLABLE (Hoạt chất thuốc BVTV / thành phần NPK) |
| `usage_guide` | `TEXT` | NULLABLE |
| `dosage_per_ha` | `VARCHAR(100)` | NULLABLE |
| `phi_days` | `INT` | NOT NULL, default `0`, CHECK (`phi_days >= 0`) |
| `unit` | `VARCHAR(20)` | NOT NULL (`kg`, `lít`, `gói`, `chai`) |
| `unit_price` | `NUMERIC(12,0)` | NOT NULL, default `0` |
| `is_vietgap_approved` | `BOOLEAN` | NOT NULL, default `true` |
| `approval_status` | `VARCHAR(20)` | NOT NULL (`approved` \| `pending_review`) |

### 2.5. `care_schedule_templates` (Lịch chăm sóc mẫu VietGAP — FR-003)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `crop_id` | `UUID` | FK → `crops.id`, NOT NULL |
| `stage_name` | `VARCHAR(100)` | NOT NULL (VD: Kiến thiết, Ra đọt, Nuôi trái) |
| `day_offset` | `INT` | NOT NULL, CHECK (`day_offset >= 0`) |
| `action_type` | `VARCHAR(30)` | NOT NULL (`fertilize` \| `spray` \| `weed` \| `prune` \| `harvest`) |
| `title` | `VARCHAR(180)` | NOT NULL |
| `recommended_supply_id` | `UUID` | FK → `agricultural_supplies.id`, NULLABLE |
| `notes` | `TEXT` | NULLABLE |

### 2.6. `crop_seasons` (Mùa vụ Canh tác — US2, FR-006, FR-010)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `farm_id` | `UUID` | FK → `farms.id`, NOT NULL |
| `crop_id` | `UUID` | FK → `crops.id`, NOT NULL |
| `season_name` | `VARCHAR(150)` | NOT NULL |
| `start_date` | `DATE` | NOT NULL |
| `expected_harvest_date` | `DATE` | NOT NULL |
| `actual_harvest_date` | `DATE` | NULLABLE |
| `status` | `VARCHAR(30)` | NOT NULL (`pending_approval` \| `approved` \| `revision_required` \| `active` \| `completed`) |
| `review_note` | `TEXT` | NULLABLE (lý do Cán bộ HTX yêu cầu chỉnh sửa) |
| `phi_unlock_at` | `TIMESTAMPTZ` | NULLABLE (thời điểm hết cách ly thuốc BVTV) |
| `created_at` | `TIMESTAMPTZ` | NOT NULL |

### 2.7. `season_tasks` (Lịch chăm sóc thực tế của mùa vụ — US2, FR-014)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `season_id` | `UUID` | FK → `crop_seasons.id`, NOT NULL |
| `title` | `VARCHAR(180)` | NOT NULL |
| `action_type` | `VARCHAR(30)` | NOT NULL |
| `scheduled_date` | `DATE` | NOT NULL |
| `original_date` | `DATE` | NOT NULL |
| `status` | `VARCHAR(20)` | NOT NULL (`pending` \| `completed` \| `postponed` \| `skipped`) |
| `postpone_reason` | `VARCHAR(200)` | NULLABLE (Mưa to / Đất ướt / Cây chưa ra đọt...) |
| `postponed_days` | `INT` | NOT NULL, default `0` |
| `completed_at` | `TIMESTAMPTZ` | NULLABLE |

### 2.8. `farming_activity_logs` (Nhật ký Canh tác Thực địa — US1, FR-004, FR-006)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `season_id` | `UUID` | FK → `crop_seasons.id`, NOT NULL |
| `task_id` | `UUID` | FK → `season_tasks.id`, NULLABLE |
| `farmer_id` | `UUID` | FK → `users.id`, NOT NULL |
| `supply_id` | `UUID` | FK → `agricultural_supplies.id`, NULLABLE |
| `custom_supply_name` | `VARCHAR(150)` | NULLABLE (khi vật tư tự khai báo ngoài danh mục) |
| `activity_type` | `VARCHAR(30)` | NOT NULL (`fertilize` \| `spray` \| `weed` \| `water` \| `harvest` \| `other`) |
| `quantity` | `NUMERIC(10,2)` | NOT NULL, default `0`, CHECK (`quantity >= 0`) |
| `cost_vnd` | `NUMERIC(12,0)` | NOT NULL, default `0`, CHECK (`cost_vnd >= 0`) |
| `photo_url` | `TEXT` | NULLABLE |
| `latitude` | `DOUBLE PRECISION` | NULLABLE |
| `longitude` | `DOUBLE PRECISION` | NULLABLE |
| `is_estimated_gps` | `BOOLEAN` | NOT NULL, default `false` |
| `is_low_quality_photo` | `BOOLEAN` | NOT NULL, default `false` |
| `phi_days_applied` | `INT` | NOT NULL, default `0` |
| `phi_end_date` | `TIMESTAMPTZ` | NULLABLE |
| `notes` | `TEXT` | NULLABLE |
| `logged_at` | `TIMESTAMPTZ` | NOT NULL, default `now()` |
| `is_deleted` | `BOOLEAN` | NOT NULL, default `false` (Soft Delete) |
| `deleted_at` | `TIMESTAMPTZ` | NULLABLE |

### 2.9. `audit_trails` (Lịch sử Vết Chỉnh sửa — FR-013)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `actor_id` | `UUID` | FK → `users.id`, NOT NULL |
| `entity_type` | `VARCHAR(50)` | NOT NULL (`farming_activity_logs`, `crop_seasons`, ...) |
| `entity_id` | `UUID` | NOT NULL |
| `action` | `VARCHAR(30)` | NOT NULL (`create` \| `update` \| `soft_delete` \| `restore` \| `hard_delete` \| `approve` \| `reject`) |
| `old_data` | `JSONB` | NULLABLE |
| `new_data` | `JSONB` | NULLABLE |
| `created_at` | `TIMESTAMPTZ` | NOT NULL, default `now()` |

### 2.10. `pest_warnings` (Cảnh báo Dịch hại Diện rộng — US4, FR-011)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `created_by` | `UUID` | FK → `users.id`, NOT NULL |
| `crop_id` | `UUID` | FK → `crops.id`, NULLABLE |
| `title` | `VARCHAR(180)` | NOT NULL |
| `pest_name` | `VARCHAR(120)` | NOT NULL |
| `severity` | `VARCHAR(20)` | NOT NULL (`low` \| `medium` \| `high` \| `critical`) |
| `affected_area` | `VARCHAR(150)` | NOT NULL |
| `prevention_guide` | `TEXT` | NOT NULL |
| `is_active` | `BOOLEAN` | NOT NULL, default `true` |
| `created_at` | `TIMESTAMPTZ` | NOT NULL |

### 2.11. `ai_chat_sessions` & 2.12. `ai_chat_messages` (Hội thoại AI — US3, FR-008, FR-009)
* **`ai_chat_sessions`**: `id` (UUID PK), `user_id` (FK `users.id`), `crop_id` (FK `crops.id` NULLABLE), `title` (VARCHAR 150), `created_at` (TIMESTAMPTZ).
* **`ai_chat_messages`**: `id` (UUID PK), `session_id` (FK `ai_chat_sessions.id`), `role` (`user` \| `assistant`), `content` (TEXT), `source` (`gemini` \| `semantic_cache` \| `faq_fallback` \| `guard_rejected`), `response_time_ms` (INT), `is_helpful` (BOOLEAN NULLABLE), `created_at` (TIMESTAMPTZ).

### 2.13. `ai_knowledge_cache` (Semantic Cache & Tri thức FAQ — ADR-004)
| Cột | Kiểu dữ liệu | Ràng buộc / Mô tả |
|---|---|---|
| `id` | `UUID` | PK |
| `question_normalized` | `TEXT` | NOT NULL |
| `embedding` | `VECTOR(768)` | NULLABLE (dùng `pgvector` nếu kích hoạt) |
| `answer` | `TEXT` | NOT NULL |
| `crop_code` | `VARCHAR(40)` | NULLABLE |
| `hit_count` | `INT` | NOT NULL, default `0` |
| `is_faq_fallback` | `BOOLEAN` | NOT NULL, default `false` |
| `updated_at` | `TIMESTAMPTZ` | NOT NULL |

---

## 3. Quy tắc Nghiệp vụ & Chuyển Trạng thái

1. **Khóa Thu Hoạch PHI (FR-006 / SC-002):**
   * Khi tạo log có `activity_type = 'spray'` và `supply.phi_days > 0`:
     `phi_end_date = logged_at + INTERVAL '1 day' * phi_days`
     Cập nhật `crop_seasons.phi_unlock_at = GREATEST(COALESCE(phi_unlock_at, phi_end_date), phi_end_date)` và `farms.status = 'phi_locked'`.
   * API tạo log thu hoạch (`activity_type = 'harvest'`) hoặc kết thúc mùa vụ PHẢI kiểm tra: nếu `now() < crop_seasons.phi_unlock_at` → từ chối với HTTP `422 Unprocessable Entity` kèm số ngày còn lại.
2. **Dời lịch Linh hoạt (FR-014):**
   * Khi hoãn `season_tasks` thêm `N` ngày (`3 <= N <= 5` hoặc tùy chọn hợp lệ), tăng `scheduled_date += N days` cho task hiện tại và toàn bộ các task `pending` đứng sau trong cùng mùa vụ.
3. **Soft Delete & Audit Trail (FR-013):**
   * Nông dân xóa nhật ký chỉ set `is_deleted = true`, ghi `audit_trails`. Chỉ `coop_staff` hoặc `admin` được gọi endpoint khôi phục (`restore`) hoặc xóa vĩnh viễn.
4. **Index đề xuất:**
   * `idx_logs_season_logged` trên `farming_activity_logs(season_id, logged_at DESC)` WHERE `is_deleted = false`.
   * `idx_tasks_scheduled` trên `season_tasks(scheduled_date, status)`.
   * `idx_audit_entity` trên `audit_trails(entity_type, entity_id)`.

