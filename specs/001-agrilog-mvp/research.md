# Nghiên cứu Kỹ thuật (Technical Research): AgriLog AI MVP

**Branch**: `001-agrilog-mvp` | **Ngày**: 25/11/2026  
**Mục đích**: Giải quyết toàn bộ các điểm kỹ thuật trong giai đoạn lập kế hoạch (`/speckit-plan`), đảm bảo tuân thủ [constitution.md](../../.specify/memory/constitution.md) và [decisions.md](../../docs/decisions.md) (ADR-001 → ADR-007).

---

## 1. Kiến trúc Backend & Phân tầng (FastAPI + PostgreSQL)

* **Decision:** Sử dụng **FastAPI (Python 3.11+)** theo cấu trúc Clean Architecture đơn giản 3 lớp (`api/routes` → `services` → `repositories`), kết hợp **SQLAlchemy 2.0** (ORM) + **Alembic** (migration) và **Pydantic v2** (validation).
* **Rationale:**
  * Tự động sinh tài liệu OpenAPI / Swagger UI (`/docs`) đáp ứng tiêu chí nghiệm thu Mốc M3 và DoD.
  * Cấu trúc 3 lớp tách biệt rõ logic nghiệp vụ (tính khóa PHI, dời lịch Dynamic Rescheduling, xoay vòng AI key) khỏi tầng HTTP và DB, dễ viết unit/integration test với Pytest ($\ge 40$ test cases).
  * Đơn giản, tuân thủ YAGNI, phù hợp đội ngũ 2 Fullstack Devs trong 8 tuần.
* **Alternatives considered:**
  * *Node.js (Express):* Ít thuận tiện hơn cho xử lý AI/RAG, xuất PDF/Excel và type-safety tự động qua Swagger so với FastAPI.
  * *Django REST Framework:* Nặng hơn mức cần thiết cho quy mô MVP 8 tuần.

---

## 2. Cơ sở dữ liệu & Semantic Cache (`PostgreSQL` + `pgvector`)

* **Decision:** Sử dụng **PostgreSQL 15+** (Docker cục bộ khi dev, host trên **Supabase** hoặc **Neon.tech** khi demo) kèm extension `pgvector`.
* **Rationale:**
  * Đáp ứng yêu cầu CSDL quan hệ chuẩn hóa ($\ge 8$ bảng, khóa ngoại, index, Audit Trail JSONB).
  * Hỗ trợ `pgvector` trực tiếp trong cùng một DB để lưu vector embedding của câu hỏi phổ biến (Semantic Cache) và đoạn tri thức VietGAP (RAG nhẹ), không cần dựng thêm Vector DB riêng (như Pinecone/Qdrant).
* **Alternatives considered:**
  * *Redis + MySQL:* Tốn thêm hạ tầng vận hành miễn phí và không giữ được lợi thế giao dịch ACID + JSONB Audit Trail của PostgreSQL.

---

## 3. Tích hợp Trợ lý AI (Gemini 1.5 Flash + Key Rotation + RAG + Cache)

* **Decision:** Mobile/Web gọi qua Backend FastAPI; Backend thực thi pipeline 4 bước:
  1. **User Throttle:** Giới hạn tối đa 3 câu hỏi/phút/user.
  2. **System Prompt Guard & Scope Filter:** Ép vai trò Kỹ sư Nông nghiệp VietGAP vùng Đông Nam Bộ (Bưởi Da Xanh, Sầu Riêng, Rau ăn lá), từ chối chủ đề ngoài nông nghiệp.
  3. **Semantic Cache (`ai_knowledge_cache`):** So khớp câu hỏi chuẩn hóa / embedding trước khi gọi Gemini (0 token, phản hồi $< 0.2\text{s}$).
  4. **Context Injection (RAG nhẹ) + Key Rotation:** Chèn đoạn tài liệu khuyến nông SOFRI/VietGAP liên quan vào System Prompt và xoay vòng Round-Robin 4 Gemini API Key miễn phí (`60 RPM / 6.000 req/ngày`). Nếu toàn bộ key hết quota, trả về từ bảng FAQ tĩnh (`is_faq_fallback = true`).
* **Rationale:** Đạt tốc độ phản hồi $< 3\text{s}$ (SC-003), độ chính xác $\ge 85\%$ (SC-004), chống bịa thuốc BVTV và chống nghẽn Rate Limit khi demo trước Hội đồng (ADR-004).
* **Alternatives considered:**
  * *Gọi Gemini trực tiếp từ Flutter:* Lộ API Key, không kiểm soát được cache, throttle và audit log.

---

## 4. Nhắc lịch Định kỳ & Push Notification (FR-007)

* **Decision:** Dùng **APScheduler** chạy nền trong tiến trình FastAPI (cron job quét vào **06:30 sáng** hàng ngày theo múi giờ `Asia/Ho_Chi_Minh`) kết hợp **Firebase Cloud Messaging (FCM)** gửi thông báo đẩy tới thiết bị Android/iOS (lưu `fcm_token` trên bảng `users`).
* **Rationale:** Không cần dựng thêm Celery + Redis Broker riêng biệt cho quy mô 1 HTX ($\ge 30$ người dùng đồng thời), dễ deploy miễn phí trên Render.com.
* **Alternatives considered:**
  * *Celery + Redis:* Phức tạp quá mức cần thiết (vi phạm YAGNI) và tốn thêm worker miễn phí trên cloud.

---

## 5. Chụp ảnh Thực địa, GPS Fallback & Báo cáo VietGAP (FR-004, FR-012)

* **Decision:**
  * **Ảnh & GPS:** Mobile Flutter dùng `image_picker` (camera) + `geolocator`. Backend nhận `multipart/form-data`, lưu ảnh lên **Supabase Storage / Cloudinary** (hoặc thư mục cục bộ khi dev), lưu URL + tọa độ vào `farming_activity_logs`. Nếu không có tín hiệu GPS, lấy tọa độ mặc định của thửa ruộng (`farms.latitude/longitude`) và đánh dấu `is_estimated_gps = true`.
  * **Xuất báo cáo VietGAP:** Backend dùng **WeasyPrint** (HTML/CSS → PDF hỗ trợ đầy đủ Unicode tiếng Việt + ảnh chụp thực địa) hoặc **ReportLab**, và **openpyxl** để xuất file Excel (`.xlsx`).
* **Rationale:** Đáp ứng 1-chạm dưới 60 giây (SC-001) và xuất sổ nhật ký VietGAP chuẩn Cục Trồng trọt chỉ sau 1 lần bấm nút (SC-005).
* **Alternatives considered:**
  * *Render PDF phía Mobile:* Khó chuẩn hóa logo HTX, chữ ký và bảng biểu quy mô lớn; xử lý ở Backend giúp dùng chung cho cả Mobile và Web Admin.
