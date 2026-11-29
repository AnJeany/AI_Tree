# Implementation Plan: AgriLog AI Core MVP System

**Branch**: `001-agrilog-mvp` | **Date**: 2026-11-25 | **Spec**: [spec.md](./spec.md)  
**Input**: Feature specification from `/specs/001-agrilog-mvp/spec.md`

---

## Summary

Xây dựng hệ thống **AgriLog AI** (100% thuần phần mềm) gồm Mobile App (Flutter) cho nông dân ghi nhật ký 1-chạm kèm ảnh/GPS, lập lịch mùa vụ tự động có cơ chế khóa thu hoạch cách ly thuốc BVTV (PHI) và hoãn lịch linh hoạt (FR-014); Web Portal (ReactJS) cho cán bộ HTX giám sát bản đồ lưới (Grid Map), duyệt quy trình và phát cảnh báo dịch hại; Backend (FastAPI + PostgreSQL/`pgvector`) tích hợp Trợ lý AI Gemini 1.5 Flash (RAG nhẹ + Semantic Cache + Key Rotation 4 keys) và xuất sổ nhật ký chuẩn VietGAP (PDF/Excel).

---

## Technical Context

**Language/Version**: Python `3.11+` (Backend), Dart / Flutter `3.19+` (Mobile), TypeScript / React `18+` (Web Admin)  
**Primary Dependencies**: FastAPI, SQLAlchemy `2.0`, Alembic, Pydantic `v2`, APScheduler, `google-generativeai` (Gemini 1.5 Flash), WeasyPrint/`openpyxl`, Firebase Admin SDK (FCM)  
**Storage**: PostgreSQL `15+` (Docker cục bộ khi dev, Supabase/Neon.tech khi demo) + `pgvector`; Ảnh thực địa lưu Supabase Storage / Cloudinary  
**Testing**: Pytest (`>= 40` API & integration test cases), Bộ test chuyên môn AI (`>= 30` kịch bản nông nghiệp)  
**Target Platform**: Linux/Docker Cloud (Render.com / Cloudflare Tunnel), Android/iOS (Mobile APK), Web Browser (Chrome/Edge)  
**Project Type**: Multi-client web-service + mobile-app + web-admin  
**Performance Goals**: Ghi nhật ký `< 60s` (SC-001), AI phản hồi `< 3s` (SC-003, cache `< 0.2s`), phục vụ mượt `>= 30` người dùng đồng thời (SC-006)  
**Constraints**: 100% thuần phần mềm (Zero IoT — ADR-001), Online-first (không Offline Sync — ADR-002), khoanh vùng 3 cây trồng Đông Nam Bộ (ADR-005), không hardcode bí mật (`.env`)  
**Scale/Scope**: Quy mô 1 Hợp tác xã ($\ge 30$ hộ xã viên), 13 bảng CSDL chuẩn hóa, 5 User Journeys, 14 Functional Requirements (FR-001 → FR-014)

---

## Constitution Check

*GATE: Đánh giá tuân thủ [constitution.md](../../.specify/memory/constitution.md) trước và sau thiết kế Phase 1.*

| Điều khoản Hiến pháp | Trạng thái | Ghi chú đối chiếu thiết kế |
|---|---|---|
| **I. Scrum 2020 & Tam giác đồng bộ** | PASS | Thiết kế chia module khớp WBS, nhánh `001-agrilog-mvp`, chuẩn bị đầu vào cho `/speckit-tasks` nạp Jira (`[QL-XX]`). |
| **II. Rào chắn Phạm vi (Zero IoT, Out-of-Scope)** | PASS | Không có cảm biến IoT, không sàn TMĐT, không thanh toán, không tự train LLM. |
| **III. Tech Stack Cố định** | PASS | Flutter + ReactJS + FastAPI + PostgreSQL (`pgvector`, 13 bảng $\ge 8$) + Gemini 1.5 Flash + Semantic Cache. |
| **IV. DoD & Clean Code (YAGNI)** | PASS | Backend 3 lớp đơn giản (`api` → `services` → `repositories`), bí mật nằm trong `.env`, Swagger UI `/docs`. |
| **V. Kiểm thử & Nghĩa vụ Demo** | PASS | Kế hoạch test $\ge 40$ Pytest cases + $\ge 30$ AI test cases; hỗ trợ deploy Cloud demo thật tại M3, M4, M6. |

---

## Project Structure

### Documentation (this feature)

```text
specs/001-agrilog-mvp/
├── spec.md              # Đặc tả yêu cầu MVP (đã duyệt)
├── plan.md              # Kế hoạch thiết kế kỹ thuật (/speckit-plan)
├── research.md          # Nghiên cứu & quyết định kỹ thuật (Phase 0)
├── data-model.md        # Thiết kế CSDL PostgreSQL 13 bảng + ERD (Phase 1)
├── quickstart.md        # Hướng dẫn chạy & 5 kịch bản kiểm thử E2E (Phase 1)
├── contracts/
│   └── api-spec.md      # Hợp đồng REST API Endpoints (Phase 1)
└── checklists/
    └── requirements.md  # Checklist thẩm định spec (PASSED)
```

### Source Code (repository root)

```text
backend/
├── app/
│   ├── api/             # FastAPI routers (auth, farms, seasons, logs, ai, coop, reports)
│   ├── core/            # Config (.env), security (JWT, RBAC), scheduler (APScheduler)
│   ├── models/          # SQLAlchemy ORM models (13 bảng)
│   ├── repositories/    # Truy vấn CSDL
│   ├── schemas/         # Pydantic request/response schemas
│   ├── services/        # Business logic (PHI lock, rescheduling, AI rotation/cache, PDF/Excel)
│   ├── main.py          # App entrypoint + Swagger UI
│   └── seed.py          # Dữ liệu mẫu 3 cây trồng & vật tư VietGAP
├── alembic/             # Database migrations
├── tests/               # Pytest suite (>= 40 API cases + >= 30 AI scenarios)
└── requirements.txt

web-admin/
├── src/
│   ├── components/      # GridMap, SeasonReviewModal, WarningForm
│   ├── pages/           # Dashboard, Farmers, Seasons, Warnings, Reports
│   └── services/        # Axios API client
└── package.json

mobile/
├── lib/
│   ├── core/            # API client, auth storage, theme
│   ├── features/        # auth, farms, seasons, logs (camera+GPS), ai_chat, notifications
│   └── main.dart
└── pubspec.yaml
```

**Structure Decision**: Chọn cấu trúc Multi-repo-in-monorepo (`backend/`, `web-admin/`, `mobile/`) tách biệt rõ 3 nền tảng cho 2 Fullstack Devs & 1 QA Lead làm việc song song trên các nhánh `feature/QL-XX-*` mà không xung đột code.

---

## Complexity Tracking

> Không có vi phạm nào đối với Hiến pháp Dự án (`Constitution Check` đạt 100% PASS).
