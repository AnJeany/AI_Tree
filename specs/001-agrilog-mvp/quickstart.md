# Hướng dẫn Chạy & Kiểm thử Nhanh (Quickstart): AgriLog AI MVP

**Branch**: `001-agrilog-mvp` | **Mục đích**: Thiết lập môi trường local và xác minh 5 kịch bản End-to-End khớp với [spec.md](./spec.md), [data-model.md](./data-model.md) và [api-spec.md](./contracts/api-spec.md).

---

## 1. Điều kiện Tiên quyết (Prerequisites)
* Python `3.11+`, Docker (hoặc PostgreSQL `15+` có `pgvector`).
* Node.js `18+` (cho Web Admin ReactJS).
* Flutter SDK `3.19+` (cho Mobile App).
* Biến môi trường `.env` tại `backend/.env` (tuyệt đối không commit):
  * `DATABASE_URL`
  * `JWT_SECRET`
  * `GEMINI_API_KEYS` (danh sách 4 key phân tách dấu phẩy cho Key Rotation)
  * `FCM_CREDENTIALS_PATH` (nếu test Push Notification)

---

## 2. Lệnh Khởi chạy Môi trường Dev
```bash
# 1. Khởi chạy PostgreSQL cục bộ
docker compose up -d db

# 2. Chạy Backend FastAPI + Migration + Seed dữ liệu chuẩn (3 cây trồng & vật tư VietGAP)
cd backend
pip install -r requirements.txt
alembic upgrade head
python -m app.seed
uvicorn app.main:app --reload --port 8000
# Kiểm tra Swagger UI tại: http://localhost:8000/docs

# 3. Chạy Web Admin (ReactJS)
cd ../web-admin
npm install && npm run dev

# 4. Chạy kiểm thử tự động Backend
cd ../backend
pytest -v
```

---

## 3. Kịch bản Kiểm thử End-to-End (Validation Scenarios)

### Kịch bản 1: Ghi Nhật ký 1-Chạm & Khóa Thu hoạch PHI (US1 + US2)
1. Đăng nhập tài khoản `farmer` qua `POST /api/v1/auth/login`.
2. Tạo mùa vụ rau ăn lá (30 ngày) qua `POST /api/v1/seasons` → kiểm tra `season_tasks` tự động được sinh ra.
3. Gửi nhật ký phun thuốc BVTV có `phi_days = 7` qua `POST /api/v1/seasons/{id}/logs`.
4. **Kỳ vọng:** `crop_seasons.phi_unlock_at` được gán `+7 ngày`, `farms.status = "phi_locked"`.
5. Gửi tiếp `POST /api/v1/seasons/{id}/logs` với `activity_type = "harvest"`.
6. **Kỳ vọng:** API trả về HTTP `422` (`code: "PHI_LOCKED"`) và không cho phép thu hoạch.

### Kịch bản 2: Hoãn lịch Linh hoạt (US2 — FR-014)
1. Gọi `PATCH /api/v1/seasons/{id}/tasks/{task_id}/postpone` với `days = 3`, `reason = "Mưa to"`.
2. **Kỳ vọng:** `scheduled_date` của task hiện tại và các task `pending` phía sau đều tịnh tiến thêm `3` ngày.

### Kịch bản 3: Trợ lý AI Kỹ sư Nông nghiệp (US3 — FR-008, FR-009)
1. Gửi câu hỏi nông nghiệp: *"Cây bưởi 3 năm tuổi bị xì mủ thân thì dùng thuốc gì và cách ly mấy ngày?"* qua `POST /api/v1/ai/chat`.
   * **Kỳ vọng:** Phản hồi `< 3s` với phác đồ SOFRI/VietGAP.
2. Gửi lại đúng câu hỏi trên.
   * **Kỳ vọng:** `source = "semantic_cache"`, phản hồi `< 0.2s`, 0 token Gemini.
3. Gửi câu hỏi ngoài ngành: *"Viết cho tôi bài thơ về biển"*.
   * **Kỳ vọng:** `source = "guard_rejected"`, AI lịch sự từ chối và nhắc vai trò kỹ sư nông nghiệp.

### Kịch bản 4: Giám sát HTX & Cảnh báo Dịch hại (US4 — FR-010, FR-011)
1. Đăng nhập `coop_staff`, gọi `GET /api/v1/coop/grid-map`.
   * **Kỳ vọng:** Thửa ruộng đang cách ly hiển thị trạng thái `phi_locked` (Đỏ).
2. Gọi `POST /api/v1/warnings` phát cảnh báo dịch rệp sáp.
   * **Kỳ vọng:** Tạo bản ghi `pest_warnings` và kích hoạt thông báo tới nông dân.

### Kịch bản 5: Xuất Sổ Nhật ký VietGAP (US5 — FR-012)
1. Gọi `GET /api/v1/reports/seasons/{id}/vietgap.pdf` và `.xlsx`.
   * **Kỳ vọng:** Trả về HTTP `200`, file PDF/Excel mở được, đầy đủ bảng phân bón, thuốc BVTV, chi phí và ảnh thực địa.

