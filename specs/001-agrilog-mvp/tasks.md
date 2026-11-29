# Tasks: AgriLog AI Core MVP System

**Input**: Design documents from `/specs/001-agrilog-mvp/`  
**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [data-model.md](./data-model.md), [api-spec.md](./contracts/api-spec.md), [research.md](./research.md), [quickstart.md](./quickstart.md)  
**Branch**: `001-agrilog-mvp` | **Total Tasks**: 41

**Format**: `- [ ] Txxx [P?] [USx?] Description with file path`  
- `[P]`: Có thể chạy song song (khác file, không phụ thuộc task chưa xong).  
- `[USx]`: Thuộc User Story tương ứng trong [spec.md](./spec.md).

---

## Phase 1: Setup (Khởi tạo Hạ tầng & Dự án)

**Goal**: Thiết lập cấu trúc thư mục monorepo, Docker PostgreSQL + `pgvector` và khung 3 dự án (`backend/`, `web-admin/`, `mobile/`).

- [ ] T001 Create monorepo directory structure (`backend/`, `web-admin/`, `mobile/`) per `specs/001-agrilog-mvp/plan.md`
- [ ] T002 [P] Create PostgreSQL 15 + `pgvector` container config in `docker-compose.yml` and env template in `backend/.env.example`
- [ ] T003 [P] Initialize Python dependencies (FastAPI, SQLAlchemy 2.0, Alembic, Pydantic v2, APScheduler, `google-generativeai`, WeasyPrint, `openpyxl`, Pytest) in `backend/requirements.txt` and app entrypoint in `backend/app/main.py`
- [ ] T004 [P] Initialize React Web Admin dependencies (Vite, React 18, Recharts, Axios) in `web-admin/package.json` and Flutter Mobile dependencies (`image_picker`, `geolocator`, `firebase_messaging`, `http`) in `mobile/pubspec.yaml`

---

## Phase 2: Foundational (Nền tảng Chặn Trước Mọi User Story)

**Goal**: Hoàn thiện DB schema (13 bảng), xác thực JWT + RBAC 3 cấp, Audit Trail, dữ liệu seed chuẩn VietGAP và khung client Mobile/Web.

- [ ] T005 Implement environment config loader and PostgreSQL session manager in `backend/app/core/config.py` and `backend/app/core/database.py`
- [ ] T006 Create SQLAlchemy ORM models for all 13 tables in `backend/app/models/` (`user.py`, `farm.py`, `crop.py`, `supply.py`, `season.py`, `log.py`, `audit.py`, `warning.py`, `ai_chat.py`) enforcing constraints from `data-model.md` (`users.phone`, `users.role`, `farms.area_m2`, `crops.code`, `agricultural_supplies.phi_days`, `farming_activity_logs.quantity`, `farming_activity_logs.cost_vnd`) and generate initial migration in `backend/alembic/versions/`
- [ ] T007 Implement JWT authentication and 3-role RBAC guard (`users.role`: `admin`, `coop_staff`, `farmer`; `users.fcm_token`; `users.is_active` per `data-model.md`) in `backend/app/core/security.py` and `backend/app/api/auth.py`
- [ ] T008 [P] Implement Audit Trail service recording `audit_trails` (`actor_id`, `entity_type`, `entity_id`, `action`, `old_data`, `new_data` per `data-model.md`) in `backend/app/services/audit_service.py`
- [ ] T009 Create seed script for 3 Đông Nam Bộ crops (`crops.code`: `buoi_da_xanh`, `sau_rieng`, `rau_an_la`; `crops.default_duration_days` per `data-model.md`), `care_schedule_templates`, and VietGAP `agricultural_supplies` in `backend/app/seed.py`
- [ ] T010 [P] Implement HTTP API client and JWT auth flow in `mobile/lib/core/api_client.dart` and `mobile/lib/features/auth/login_screen.dart`
- [ ] T011 [P] Implement Axios API client and login/RBAC route guard in `web-admin/src/services/api.ts` and `web-admin/src/pages/LoginPage.tsx`

---

## Phase 3: User Story 1 – Ghi Nhật ký Canh tác 1-Chạm Kèm Ảnh Thực Địa (Priority: P1) 🎯 MVP

**Goal**: Nông dân tạo thửa ruộng, chọn vật tư VietGAP, chụp ảnh + lấy GPS (có fallback) và lưu nhật ký 1-chạm dưới 60 giây.

**Independent Test**: Mở app, bấm "Ghi nhật ký", chụp ảnh, chọn loại phân bón & khối lượng → Lưu thành công và hiển thị ngay trên timeline mùa vụ.

- [ ] T012 [P] [US1] Implement Farm repository, service, and endpoints (`farms.owner_id`, `farms.area_m2`, `farms.soil_type`, `farms.latitude`, `farms.longitude`, `farms.status` per `data-model.md`) in `backend/app/repositories/farm_repo.py`, `backend/app/services/farm_service.py`, and `backend/app/api/farms.py`
- [ ] T013 [P] [US1] Implement Crop & Supply catalog endpoints (`GET /crops`, `GET /supplies`, `POST /supplies/custom` setting `agricultural_supplies.approval_status = pending_review` per `data-model.md`) in `backend/app/api/supplies.py` and `backend/app/services/supply_service.py`
- [ ] T014 [US1] Implement field photo upload and GPS fallback handler (`farming_activity_logs.photo_url`, `farming_activity_logs.is_estimated_gps`, `farming_activity_logs.is_low_quality_photo` per `data-model.md`) in `backend/app/services/storage_service.py`
- [ ] T015 [US1] Implement Farming Activity Log CRUD & Soft Delete endpoints (`POST /seasons/{id}/logs`, `GET /seasons/{id}/logs`, `DELETE /logs/{id}` enforcing `farming_activity_logs.activity_type`, `quantity`, `cost_vnd`, `is_deleted`, `deleted_at` per `data-model.md`) with Audit Trail logging in `backend/app/services/log_service.py` and `backend/app/api/logs.py`
- [ ] T016 [P] [US1] Build Farm list & creation screen in `mobile/lib/features/farms/farm_list_screen.dart`
- [ ] T017 [US1] Build 1-tap Quick Log screen (camera capture, GPS auto-attach, supply selector, custom supply input) in `mobile/lib/features/logs/quick_log_screen.dart`
- [ ] T018 [P] [US1] Build Season Activity Log timeline screen in `mobile/lib/features/logs/log_timeline_screen.dart`

---

## Phase 4: User Story 2 – Lập Mùa vụ, Tự động Khóa Thu hoạch PHI & Hoãn lịch (Priority: P1) 🎯 MVP

**Goal**: Tự sinh lịch chăm sóc theo cây trồng, tự động khóa thu hoạch khi đang cách ly thuốc BVTV (PHI), hỗ trợ hoãn lịch linh hoạt (FR-014) và nhắc việc 06:30 sáng qua FCM.

**Independent Test**: Ghi nhật ký phun thuốc BVTV có `phi_days = 7` → hệ thống hiển thị đếm ngược 7 ngày và chặn `activity_type = harvest` (HTTP `422`); bấm "Hoãn lịch" 3 ngày → các mốc kế tiếp tịnh tiến +3 ngày.

- [ ] T019 [US2] Implement Crop Season creation (auto-generating `season_tasks` from `care_schedule_templates`) and detail endpoints (`crop_seasons.status`, `crop_seasons.start_date`, `crop_seasons.expected_harvest_date` per `data-model.md`) in `backend/app/services/season_service.py` and `backend/app/api/seasons.py`
- [ ] T020 [US2] Implement automatic PHI lock calculation (`farming_activity_logs.phi_days_applied`, `farming_activity_logs.phi_end_date`, `crop_seasons.phi_unlock_at`, `farms.status = phi_locked` per `data-model.md`) and reject premature `harvest` logs with HTTP `422` (`PHI_LOCKED`) in `backend/app/services/log_service.py`
- [ ] T021 [US2] Implement Dynamic Rescheduling endpoint (`PATCH /seasons/{id}/tasks/{task_id}/postpone` updating `season_tasks.scheduled_date`, `season_tasks.postpone_reason`, `season_tasks.postponed_days` per `data-model.md` for current and subsequent `pending` tasks) and task completion (`PATCH .../complete`) in `backend/app/services/season_service.py` and `backend/app/api/seasons.py`
- [ ] T022 [P] [US2] Implement 06:30 daily reminder cron job (APScheduler) and Firebase Cloud Messaging sender in `backend/app/core/scheduler.py` and `backend/app/services/notification_service.py`
- [ ] T023 [P] [US2] Build Season planner, PHI countdown banner, harvest lock state, and postpone modal in `mobile/lib/features/seasons/season_detail_screen.dart`
- [ ] T024 [P] [US2] Integrate FCM token registration and foreground/background push notification handler in `mobile/lib/core/notification_handler.dart`

---

## Phase 5: User Story 3 – Trợ lý AI Kỹ sư Nông nghiệp (Priority: P2)

**Goal**: Chatbot AI tiếng Việt trả lời $< 3\text{s}$ dựa trên tri thức VietGAP/SOFRI, từ chối câu hỏi ngoài nông nghiệp, chống Rate Limit bằng Semantic Cache + Key Rotation 4 keys + FAQ Fallback.

**Independent Test**: Hỏi bệnh xì mủ thân trên bưởi → trả lời chuẩn `< 3s`; hỏi lại câu tương tự → trả về từ cache `< 0.2s`; hỏi viết code/làm thơ → từ chối lịch sự.

- [ ] T025 [US3] Implement AI pipeline service (3 req/min user throttle, System Prompt Guard, `ai_knowledge_cache` semantic lookup, VietGAP context injection, 4-key Round-Robin Gemini 1.5 Flash rotation, FAQ fallback per `data-model.md` and `research.md`) in `backend/app/services/ai_service.py`
- [ ] T026 [US3] Implement AI Chat endpoints (`POST /ai/chat`, `GET /ai/sessions`, `GET /ai/sessions/{id}/messages`, `PATCH /ai/messages/{id}/feedback` persisting `ai_chat_sessions.*` and `ai_chat_messages.source`, `response_time_ms`, `is_helpful` per `data-model.md`) in `backend/app/api/ai.py`
- [ ] T027 [US3] Seed VietGAP/SOFRI knowledge chunks and static FAQ fallback entries into `ai_knowledge_cache` (`ai_knowledge_cache.question_normalized`, `ai_knowledge_cache.crop_code`, `ai_knowledge_cache.is_faq_fallback` per `data-model.md`) in `backend/app/seed.py`
- [ ] T028 [P] [US3] Build AI Agronomist chat screen with session history and helpfulness feedback buttons in `mobile/lib/features/ai_chat/ai_chat_screen.dart`

---

## Phase 6: User Story 4 – Web Admin HTX Giám sát & Cảnh báo Dịch hại (Priority: P2)

**Goal**: Cán bộ HTX theo dõi Grid Map 3 màu, thẩm định kế hoạch mùa vụ, khôi phục nhật ký xóa mềm và phát cảnh báo dịch hại diện rộng.

**Independent Test**: Đăng nhập Web Admin, xem Grid Map thấy ruộng `phi_locked` màu đỏ; phát cảnh báo dịch rệp sáp → nông dân cùng cây trồng nhận Push Notification.

- [ ] T029 [P] [US4] Implement Coop Admin endpoints (`GET /coop/grid-map` using `farms.grid_row`, `farms.grid_col`, `farms.status`; `PATCH /coop/seasons/{id}/review` updating `crop_seasons.status` and `crop_seasons.review_note`; `POST /logs/{id}/restore` per `data-model.md`) in `backend/app/api/coop.py`
- [ ] T030 [P] [US4] Implement Pest Warning endpoints (`POST /warnings`, `GET /warnings` creating `pest_warnings.*` per `data-model.md` and triggering batch FCM notifications) in `backend/app/services/warning_service.py` and `backend/app/api/warnings.py`
- [ ] T031 [US4] Build interactive 3-color Farm Grid Map page (`normal`, `phi_locked`, `pest_alert`) in `web-admin/src/pages/GridMapPage.tsx`
- [ ] T032 [P] [US4] Build Season review/approval and deleted-log restore page in `web-admin/src/pages/SeasonReviewPage.tsx`
- [ ] T033 [P] [US4] Build Pest Warning broadcast page in `web-admin/src/pages/WarningsPage.tsx`

---

## Phase 7: User Story 5 – Hạch toán Chi phí & Xuất Báo cáo VietGAP (Priority: P3)

**Goal**: Tổng hợp chi phí đầu vào và xuất sổ nhật ký mùa vụ chuẩn biểu mẫu VietGAP (PDF kèm ảnh thực địa & Excel `.xlsx`) chỉ với 1 nút bấm.

**Independent Test**: Chọn mùa vụ → bấm "Xuất báo cáo PDF/Excel" → tải file mở được, đầy đủ bảng phân bón, thuốc BVTV, chi phí và ảnh chụp.

- [ ] T034 [US5] Implement VietGAP PDF generator (WeasyPrint HTML template with HTX header, cost summary, activity tables, embedded field photos) and Excel exporter (`openpyxl`) in `backend/app/services/report_service.py`
- [ ] T035 [US5] Implement report download endpoints (`GET /reports/seasons/{id}/vietgap.pdf`, `GET /reports/seasons/{id}/vietgap.xlsx`) in `backend/app/api/reports.py`
- [ ] T036 [P] [US5] Build Cost Analytics dashboard (Recharts) and VietGAP export actions in `web-admin/src/pages/ReportsPage.tsx`
- [ ] T037 [P] [US5] Add VietGAP PDF/Excel export and share button to Mobile season view in `mobile/lib/features/seasons/season_report_button.dart`

---

## Phase 8: Polish, Kiểm thử & Triển khai (Cross-Cutting)

**Goal**: Đạt chỉ tiêu kiểm thử của [constitution.md](../../.specify/memory/constitution.md) ($\ge 40$ API cases, $\ge 30$ AI scenarios), cấu hình deploy Render.com và xác minh E2E.

- [ ] T038 [P] Write Pytest API & integration suite (`>= 40` test cases covering Auth/RBAC, Farms, Seasons, PHI Lock, Dynamic Rescheduling, Soft Delete/Audit, Reports) in `backend/tests/test_api_mvp.py`
- [ ] T039 [P] Write AI Agronomist test suite (`>= 30` agricultural & out-of-scope scenarios verifying guardrails, cache hit, and accuracy) in `backend/tests/test_ai_scenarios.py`
- [ ] T040 Configure CORS, Swagger UI metadata, and Render.com deployment manifest in `backend/Dockerfile` and `render.yaml`
- [ ] T041 Execute full end-to-end validation of all 5 scenarios in `specs/001-agrilog-mvp/quickstart.md`

---

## Dependencies & Execution Order

```text
Phase 1 (Setup: T001-T004)
  └──▶ Phase 2 (Foundational: T005-T011)
        ├──▶ Phase 3 (US1: Quick Log & Farms [P1]) ──▶ Phase 4 (US2: Seasons, PHI Lock & Reschedule [P1])
        ├──▶ Phase 5 (US3: AI Agronomist [P2])
        └──▶ Phase 6 (US4: Web Admin Grid Map & Warnings [P2])  [needs US1/US2 farm & log data for full demo]
              └──▶ Phase 7 (US5: VietGAP PDF/Excel Reports [P3]) [aggregates US1/US2 logs & costs]
                    └──▶ Phase 8 (Polish, >=40 API + >=30 AI Tests & Deploy)
```

### Parallel Execution Examples
* **Phase 1:** `T002` (Docker/env), `T003` (Backend setup), `T004` (Web + Mobile setup) chạy song song sau `T001`.
* **Phase 2:** `T008` (Audit service), `T010` (Mobile auth), `T011` (Web auth) chạy song song sau `T007`.
* **Phase 3 (US1):** `T012` (Farms API), `T013` (Supplies API), `T016` (Mobile Farms) chạy song song.
* **Phase 4 (US2):** `T022` (APScheduler/FCM), `T023` (Mobile Season UI), `T024` (Mobile FCM) chạy song song với API `T019`–`T021`.
* **Phase 5 & 6:** Toàn bộ `US3` (AI) có thể phát triển song song với `US4` (Web Admin) bởi 2 Fullstack Devs.
* **Phase 8:** `T038` (40+ Pytest API) và `T039` (30+ AI test) chạy song song.

---

## Implementation Strategy (Phân bổ Sprint Backlog cho PM & Devs)

> **LƯU Ý QUAN TRỌNG:** **Một Phase KHÔNG PHẢI là một Sprint!**  
> - **Phase:** Nhóm công việc bẻ nhỏ theo tính năng / User Story để đảm bảo tính độc lập khi code.  
> - **Sprint:** Chu kỳ phát triển 2 tuần theo Scrum để release bàn giao sản phẩm chạy được (Increment).  
> - PM dùng bảng ánh xạ dưới đây để nạp Story & Task lên **Jira Sprint Backlog** và gán mã `[QL-XX]` cho Devs.

### Bảng Ánh Xạ Chi Tiết Phase $\rightarrow$ Sprint:

| Sprint | Thời gian / Mốc | Mục tiêu bàn giao (Increment) | Tasks thực hiện (Mã `tasks.md`) | Người phụ trách chính |
|---|---|---|---|---|
| **Sprint 0** | Tuần 1 (M1) | Project Charter, Scope, WBS, Setup Tooling | Không có task code (Lập hồ sơ M1) | PM (TV1) + QA (TV4) |
| **Sprint 1** | Tuần 2–3 (M2, M3) | **Increment v0.1**: Môi trường, DB 13 bảng, Auth/RBAC, CRUD danh mục, Swagger | `T001` $\rightarrow$ `T013` (Phase 1, Phase 2, một phần Phase 3) | TV2 (Mobile Setup), TV3 (Backend Core), TV1 (Web Setup) |
| **Sprint 2** | Tuần 4–5 (M4 - Giữa kỳ) | **Increment v0.2**: Ghi nhật ký ảnh/GPS, Mùa vụ + Khóa PHI + Hoãn lịch, AI Chatbot, Web Grid Map & Cảnh báo | `T014` $\rightarrow$ `T033` (Hoàn thiện Phase 3, Phase 4, Phase 5, Phase 6) | Cả nhóm (Fullstack Devs & Mobile) |
| **Sprint 3** | Tuần 6–7 (M5 - RC) | **v1.0-RC**: Xuất báo cáo VietGAP PDF/Excel, Đạt chỉ tiêu $\ge 40$ API tests + $\ge 30$ AI tests, Deploy Cloud | `T034` $\rightarrow$ `T041` (Phase 7, Phase 8) | TV4 (Lead QA/Test), TV3 (Reports & Deploy), Cả nhóm |

