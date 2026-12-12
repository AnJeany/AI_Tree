# TIẾN TRÌNH DỰ ÁN & HƯỚNG DẪN BÀN GIAO (PROJECT PROCESS & ONBOARDING)

> **Dự án:** AgriLog AI - Hệ thống Quản lý Canh tác Thông minh Tích hợp Trợ lý AI Kỹ sư Nông nghiệp  
> **Môn học:** Quản lý Dự án Công nghệ Thông tin (Scrum 2020 – 8 tuần)  
> **Giảng viên hướng dẫn:** ThS. Nguyễn Hữu Trung  
> **Nhóm thực hiện:** Nhóm 4 thành viên (1 PM/PO + 2 Fullstack Devs + 1 QA Lead)  
> **Cập nhật lần cuối:** 29/11/2026 (Tuần 1 - Sprint 0)

---

## 1. BẢNG THEO DÕI TIẾN ĐỘ 6 MỐC ĐÁNH GIÁ (MILESTONE STATUS)

| Mốc | Thời điểm | Nội dung nghiệm thu | Sản phẩm bắt buộc | Trạng thái |
|:---:|:---:|---|---|:---:|
| **M1** | **Tuần 1** | Duyệt đề tài, Tôn chỉ dự án, kiểm tra thiết lập Git/Jira/MSP | **D01, D02, D03 (sơ bộ), D14, D17, D24, S09** | 🟡 **ĐANG THỰC HIỆN** |
| **M2** | **Tuần 2** | Duyệt Kế hoạch Cơ sở (Baseline) lưu trên MS Project | **D03 (chuẩn), D05, D06, D08, D09, D11, D20, D25** | ⚪ Chờ duyệt |
| **M3** | **Tuần 3** | Demo Increment v0.1 (Đăng nhập, CRUD danh mục, Swagger) | **D04 (S1), D07, D10 (EVM S1), D12 (S1), D16** | ⚪ Chờ duyệt |
| **M4** | **Tuần 5** | Demo Increment v0.2 + Báo cáo Giữa kỳ (Chiếm 15% tổng điểm) | **D04 (S2), D10 (EVM S2), D12 (S2), D26, Slide GK** | ⚪ Chờ duyệt |
| **M5** | **Tuần 7** | Nghiệm thu bản Release Candidate (v1.0-rc), đóng toàn bộ bugs | **D04 (S3), D10 (S3), D12 (Full), D21 (Đóng rủi ro), D27** | ⚪ Chờ duyệt |
| **M6** | **Tuần 8** | Demo v1.0 hoàn chỉnh + Báo cáo Bảo vệ Cuối kỳ (Chiếm 50% điểm) | **Trọn bộ D01–D27 & S01–S09, Video Demo, Slide CK** | ⚪ Chờ duyệt |

---

## 2. NHỮNG GÌ ĐÃ HOÀN THÀNH (COMPLETED WORK)

1. **Khởi tạo Bộ Kỹ Năng Spec Kit (`speckit`):**
   * Đã cài đặt 9 kỹ năng chuẩn của GitHub Spec Kit tích hợp Antigravity (`agy`) tại thư mục `.agents/skills/`.
2. **Ban hành Hiến Pháp Dự Án ([constitution.md](file:///d:/Project_QLDACNTT/.specify/memory/constitution.md)):**
   * Cố định nguyên tắc Scrum 2020, Definition of Done (DoD), Tech stack (Flutter + React + FastAPI + PostgreSQL + Gemini 1.5 Flash), cam kết 100% thuần phần mềm (Zero IoT).
3. **Hoàn thành Bản Đặc Tả Kỹ Thuật MVP ([specs/001-agrilog-mvp/spec.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/spec.md)):**
   * Đã thẩm định đạt chuẩn chất lượng ([requirements.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/checklists/requirements.md) - PASSED).
   * Gồm 5 User Journeys có kiểm thử độc lập, 14 Functional Requirements (FR-001 $\rightarrow$ FR-014), khoanh vùng 3 cây trồng Đông Nam Bộ (Bưởi Da Xanh, Sầu Riêng, Rau ăn lá) và cơ chế hoãn lịch linh hoạt.
4. **Chuẩn hóa & Đồng bộ Cẩm Nang Đồ Án ([HUONG_DAN_MON_HOC_DETAI_86.md](file:///d:/Project_QLDACNTT/docs/HUONG_DAN_MON_HOC_DETAI_86.md)):**
   * Đã lược bỏ toàn bộ các khái niệm rủi ro (Offline sync, Weather API), đồng bộ WBS và RACI khớp 100% với Spec.
5. **Thành lập Sổ Quyết Định Dự Án ([decisions.md](file:///d:/Project_QLDACNTT/docs/decisions.md)):**
   * Đã ghi nhận chính thức 7 quyết định kiến trúc cốt lõi (ADR-001 $\rightarrow$ ADR-007).
6. **Hoàn thành Bộ Thiết Kế Kỹ Thuật MVP (`/speckit-plan`):**
   * Đã tạo [plan.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/plan.md), [research.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/research.md), [data-model.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/data-model.md) (13 bảng PostgreSQL + ERD), [api-spec.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/contracts/api-spec.md) và [quickstart.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/quickstart.md).
7. **Hoàn thành Danh Sách Công Việc Chi Tiết (`/speckit-tasks`):**
   * Đã tạo [tasks.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/tasks.md) gồm 41 tasks chia thành 8 Phase theo User Story, sẵn sàng phân công cho 4 thành viên và nạp Jira (`D03`).
8. **Khởi tạo Bảng Backlog Excel Import Jira ([JIRA_BACKLOG_TASKS.xlsx](file:///d:/Project_QLDACNTT/docs/JIRA_BACKLOG_TASKS.xlsx)):**
   * Đã tạo file Excel gồm **46 dòng** (5 Epics + 41 Tasks/Sub-tasks) chuẩn định dạng Jira CSV/Excel Import, đầy đủ Story Points (Fibonacci), Assignee, Sprint 1-3, Priority để PO import lên Jira Board chỉ trong 1 thao tác.
9. **Phân Định Chi Tiết Mảng AI & Computer Vision ([decisions.md#adr-008](file:///d:/Project_QLDACNTT/docs/decisions.md)):**
   * Đã chốt chi tiết phạm vi: Môn 1 dùng Gemini API + RAG VietGAP + Semantic Cache + 4 Key Rotation + Pillow trích xuất GPS EXIF; Môn 2 dùng YOLOv8 sâu bệnh (chạy trực tiếp trên `PIL.Image`), Vision-to-Schedule, Vector DB `pgvector`, GPU Serving MLOps. Chuyển mảng Voice AI cho dev Chatbot/NLP.
10. **Hoàn thành Đặc Tả Toàn Diện Lõi AI & Vision ([specs/002-ai-vision-core/spec.md](file:///d:/Project_QLDACNTT/specs/002-ai-vision-core/spec.md)):**
    * Bản spec Single Source of Truth end-to-end: Cấu trúc thư mục code backend (`backend/app/services/ai/...`), 5 bảng CSDL PostgreSQL, API contracts, Prompt Engine & Guardrails, Pytest Mock fixtures và trọn bộ 31 Test Scenarios (Sản phẩm kiểm thử S07). Kèm Interface Stub sẵn sàng tích hợp YOLOv8 ở Môn 2.
11. **Xây Dựng Bộ Cơ Sở Tri Thức VietGAP 2026 Mới Nhất ([docs/vietgap/](file:///d:/Project_QLDACNTT/docs/vietgap/)):**
    * Đã tạo trọn bộ tài liệu kỹ thuật cập nhật 2026 cho 3 cây trồng: [01_buoi_da_xanh_vietgap_2026.md](file:///d:/Project_QLDACNTT/docs/vietgap/01_buoi_da_xanh_vietgap_2026.md), [02_sau_rieng_vietgap_2026.md](file:///d:/Project_QLDACNTT/docs/vietgap/02_sau_rieng_vietgap_2026.md), [03_rau_an_la_vietgap_2026.md](file:///d:/Project_QLDACNTT/docs/vietgap/03_rau_an_la_vietgap_2026.md) và file SQL Seed dữ liệu nạp sẵn vào CSDL [seed_vietgap_knowledge_2026.sql](file:///d:/Project_QLDACNTT/docs/vietgap/seed_vietgap_knowledge_2026.sql) phục vụ RAG.
12. **Bẻ Nhỏ Danh Sách Tasks Kỹ Thuật Module AI & Vision ([specs/002-ai-vision-core/tasks.md](file:///d:/Project_QLDACNTT/specs/002-ai-vision-core/tasks.md)):**
    * Đã bẻ nhỏ thành **12 Tasks độc lập (`T001` $\rightarrow$ `T012`)** với tổng cộng **30 Story Points**, kèm bảng đối chiếu `AI-01` $\rightarrow$ `AI-12` sẵn sàng nạp Jira cho Sprint 1. Bố trí rõ 4 Phase: Data Layer, Pillow Vision Foundation, AI Engine (4-Key Rotation + RAG + Cache) và Integration Test S07.
13. **Hoàn Thành Code & Kiểm Thử Toàn Diện Module AI & Vision Core (`backend/`):**
    * Đã code trọn vẹn **12/12 Tasks** (`backend/app/core/`, `models/`, `schemas/`, `services/ai/`, `api/v1/`).
    * Đã tạo 5 bảng AI trực tiếp trên **Neon PostgreSQL** và nạp thành công **14 bản ghi tri thức VietGAP 2026** qua [init_and_seed_db.py](file:///d:/Project_QLDACNTT/backend/scripts/init_and_seed_db.py).
    * **Kiểm thử Mock Pytest:** Đạt **36/36 PASSED** (31 test cases S07 + 5 test cases Pillow EXIF/WebP/Stub).
    * **Kiểm thử Thực tế (Live End-to-End 100% Passed):** Đã kiểm thử kết nối trực tiếp thực tế đến Neon Postgres Cloud & Google Gemini API: Health check OK, Hỏi đáp RAG VietGAP bưởi xì mủ 200 OK, Semantic Cache Hit 200 OK, Chặn Guardrail câu hỏi ngoài ngành 200 OK, Bóc tách GPS ảnh thực địa Samsung Galaxy S24 (10.9574, 106.8427) và Lưu lịch sử 6 tin nhắn vào Neon Cloud.
    * *Lưu ý chạy local trên Windows:* Dùng `python -m uvicorn app.main:app --reload` và `python -m pytest tests/ -v` trong thư mục `backend/`.
14. **Thiết Lập Git & Đẩy Toàn Bộ Dự Án Lên GitHub Repository:**
    * Đã tạo [.gitignore](file:///d:/Project_QLDACNTT/.gitignore) và [backend/.env.example](file:///d:/Project_QLDACNTT/backend/.env.example) bảo mật an toàn tuyệt đối các API Keys và chuỗi kết nối CSDL.
    * Đã khởi tạo Git và đẩy toàn bộ mã nguồn lên nhánh chính `main` tại GitHub: [https://github.com/AnJeany/AI_Tree](https://github.com/AnJeany/AI_Tree). Commit: `[QL-AI] Khoi tao ma nguon AI & Vision Core va bo test suite S07`.
15. **Mở Rộng Toàn Diện Cơ Sở Tri Thức VietGAP 2026 Lên 75 Bản Ghi Chuyên Sâu ([docs/vietgap/](file:///d:/Project_QLDACNTT/docs/vietgap/)):**
    * Đã nâng cấp toàn diện cơ sở dữ liệu `ai_knowledge_vietgap` từ 14 lên **75 bản ghi** chi tiết (25 Bưởi Da Xanh, 25 Sầu Riêng Ri6 & Monthong, 25 Rau ăn lá ngắn ngày) trích xuất chính thống từ: Tiêu chuẩn Quốc gia TCVN 11892-1:2017, Viện Cây ăn quả Miền Nam (SOFRI), Viện KHKT Nông Lâm nghiệp Tây Nguyên (WASI), Viện Nghiên cứu Rau quả (FAVRI), Quyết định 2062/QĐ-BVTV-KH (Cục BVTV) và Cục Trồng trọt.
    * Đã đồng bộ hóa 3 file cẩm nang nghiệp vụ Markdown thành bách khoa toàn thư kỹ thuật thâm canh chuẩn VietGAP 2026.
    * Đã nạp thành công vào CSDL Neon PostgreSQL Cloud và kiểm thử RAG context retrieval đạt độ chính xác 100% cho cả 3 cây trồng. Toàn bộ test suite 36/36 tests tiếp tục pass trọn vẹn.
    * Đã kích hoạt cơ chế tự động áp dụng các skill tiết kiệm token (`rtk-optimizer`, `headroom`, `ponytail`) vào [.agents/AGENTS.md](file:///d:/Project_QLDACNTT/.agents/AGENTS.md).
16. **Hoàn Thành Kiểm Thử QC & Chốt Sprint 1 (`v0.1`) Trên Repo `Hunter-Dragon/CaPhe` ([docs/qa/sprint1_test_report.md](file:///d:/Project_QLDACNTT/docs/qa/sprint1_test_report.md)):**
    * Đã kiểm duyệt toàn bộ **13/13 tasks Sprint 1 (`T001` $\rightarrow$ `T013`)** trên nhánh `develop` (Commit `b312b5a` — bao gồm Backend FastAPI, Docker `pgvector`, 13 bảng ORM/Alembic, JWT/RBAC 3 cấp, Supplies API, Web Admin React và Mobile Flutter 5 màn hình).
    * Chạy kiểm thử thực tế Pytest trên `CaPhe/backend` đạt **14/14 PASSED (100%)** và lưu đầy đủ bằng chứng tại [docs/qa/sprint1_test_report.md](file:///d:/Project_QLDACNTT/docs/qa/sprint1_test_report.md). Sẵn sàng gộp `develop` $\rightarrow$ `main` gắn tag `v0.1`.

---

## 3. CÔNG VIỆC CẦN LÀM TIẾP THEO (ƯU TIÊN THEO THỨ TỰ)

* [x] **ƯU TIÊN 1: Chạy `/speckit-plan`:** *(Đã hoàn thành 25/11/2026)*
  * Đã tạo bộ tài liệu thiết kế kỹ thuật trong `specs/001-agrilog-mvp/`: `plan.md`, `data-model.md` (13 bảng PostgreSQL + ERD), `contracts/api-spec.md`, `research.md`, `quickstart.md`.
* [x] **ƯU TIÊN 2: Chạy `/speckit-tasks`:** *(Đã hoàn thành 25/11/2026)*
  * Đã bẻ nhỏ `plan.md` thành [tasks.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/tasks.md) (41 tasks, 8 Phase) sẵn sàng phân công cho 4 thành viên và nạp trực tiếp lên Jira (`D03`).
* [ ] **ƯU TIÊN 3 (Làm tiếp theo - Hồ sơ Tuần 1 nộp Mốc M1):**
  * Soạn thảo **D01 (Project Charter)** & **D02 (Scope Statement)**.
  * Soạn Bộ câu hỏi phỏng vấn & Mẫu biên bản khảo sát HTX (Minh chứng **S09**).
  * Thiết lập **GitHub Repo** (`QLDACNTT_Nhom05_DeTai86`), **Jira Scrum Board** ($\ge 25$ User Stories) và **MS Project** (`QLDA_Nhom05.mpp`).

---

## 4. HƯỚNG DẪN BÀN GIAO CHO THÀNH VIÊN TIẾP QUẢN (ONBOARDING GUIDE)

Nếu bạn là thành viên mới hoặc người tiếp nhận phụ trách phần việc tiếp theo của dự án, hãy đọc và làm theo thứ tự sau:

### Bước 1: Đọc tài liệu nắm bức tranh tổng thể (15 phút)
1. Đọc [docs/process.md](file:///d:/Project_QLDACNTT/docs/process.md) (File này) để biết dự án đang ở tuần nào, việc gì đã làm xong.
2. Đọc [docs/decisions.md](file:///d:/Project_QLDACNTT/docs/decisions.md) để hiểu tại sao nhóm lại chọn Postgres, Gemini API, bỏ IoT phần cứng.
3. Đọc [.specify/memory/constitution.md](file:///d:/Project_QLDACNTT/.specify/memory/constitution.md) để biết các quy chuẩn code và quy ước bắt buộc của nhóm.
4. Đọc [specs/001-agrilog-mvp/spec.md](file:///d:/Project_QLDACNTT/specs/001-agrilog-mvp/spec.md) để hiểu chi tiết từng luồng nghiệp vụ của phần mềm.

### Bước 2: Quy tắc làm việc bắt buộc trên Git & Jira
* **Mã commit bắt buộc:** Mọi commit code phải gắn mã Jira: `[QL-XX] Động từ + mô tả` (ví dụ: `[QL-05] Tao bang crop_seasons trong postgres`).
* **Phân nhánh:** Tuyệt đối không commit trực tiếp vào `main` hay `develop`. Hãy tạo nhánh `feature/QL-XX-ten-chuc-nang`, code xong tạo Pull Request (PR) để thành viên khác review.

### Bước 3: Quy tắc an toàn với AI Assistant
* Mọi hành động tạo, sửa, xóa file hoặc cài đặt phần mềm đều phải có sự xác nhận của người dùng trước khi AI thực thi.
* Mỗi khi có quyết định mới hoặc hoàn thành xong 1 mốc công việc, **BẮT BUỘC cập nhật ngay vào `decisions.md` và `process.md`**.

### Bước 4: Lưu ý cốt lõi cho PM & Dev: Phân biệt Phase (tasks.md) và Sprint (Scrum 8 tuần)
> **LƯU Ý:** **Một Phase KHÔNG PHẢI là một Sprint!**  
> - **Phase (trong `tasks.md`):** Là cụm công việc kỹ thuật bẻ nhỏ theo từng User Story độc lập để thuận tiện code và review.  
> - **Sprint (Scrum môn học):** Là chu kỳ cố định 2 tuần nhằm đóng gói sản phẩm chạy được (Increment) nộp các mốc đánh giá M1 $\rightarrow$ M6.

**Bảng ánh xạ Phase vào các Sprint:**

| Sprint | Thời gian & Mốc nghiệm thu | Mục tiêu & Sản phẩm bàn giao | Các Phase & Tasks tương ứng trong `tasks.md` |
|:---:|:---:|---|---|
| **Sprint 0** | **Tuần 1** (Mốc M1) | Duyệt đề tài, Scope, Khảo sát HTX, Setup Git/Jira/MSP | Tài liệu `D01, D02, D03, S09` (Chưa code Sprint Backlog) |
| **Sprint 1** | **Tuần 2–3** (Mốc M2 & M3) | **Increment v0.1**: Setup hạ tầng, CSDL, Auth, CRUD danh mục, Swagger API | **Phase 1** (Setup: `T001–T004`) + **Phase 2** (Foundational: `T005–T011`) + Phần cơ bản `US1` (`T012, T013`) |
| **Sprint 2** | **Tuần 4–5** (Mốc M4 - Giữa kỳ 15%) | **Increment v0.2**: Luồng khép kín Nông dân $\leftrightarrow$ Cán bộ HTX + Chatbot AI hỏi đáp | **Phase 3** (`US1` hoàn thiện: `T014–T018`) + **Phase 4** (`US2` Mùa vụ, Khóa PHI, Hoãn lịch: `T019–T024`) + **Phase 5** (`US3` AI Gemini: `T025–T028`) + **Phase 6** (`US4` Web Admin HTX: `T029–T033`) |
| **Sprint 3** | **Tuần 6–7** (Mốc M5 - Bản RC) | **Release Candidate v1.0-rc**: Xuất báo cáo VietGAP, test diện rộng, đóng toàn bộ bugs | **Phase 7** (`US5` Báo cáo VietGAP PDF/Excel: `T034–T037`) + **Phase 8** (Polish, Test $\ge 40$ API + $\ge 30$ AI cases, Deploy: `T038–T041`) |
| **Cuối kỳ** | **Tuần 8** (Mốc M6 - Bảo vệ 50%) | Demo v1.0 hoàn chỉnh, nộp đầy đủ hồ sơ D01–D27 | Đóng gói sản phẩm, quay video demo, hoàn thiện slide báo cáo |
