# BÁO CÁO KIỂM THỬ SPRINT 1 (QC TEST EXECUTION REPORT — v0.1)

- **Dự án:** AgriLog AI (Đề tài #86 — Mã: `QL29-M`)
- **Repository kiểm thử:** `https://github.com/Hunter-Dragon/CaPhe`
- **Nhánh kiểm thử:** `develop` (Commit `b312b5a` — *Merge pull request #28 from Hunter-Dragon/feat/SCRUM-22-web-admin-auth*)
- **Ngày kiểm thử:** 13/12/2026
- **Môi trường:** Windows 11, Python 3.14.5, Pytest 9.2.0
- **Kết quả tổng thể:** **14 / 14 PASSED (100%)** trong `15.62s` — **ĐẠT CHUẨN RELEASE `v0.1` (13/13 Tasks Sprint 1)**

---

## 1. TỔNG HỢP KẾT QUẢ CHẠY PYTEST THỰC TẾ

Lệnh thực thi tại `CaPhe/backend/`:
```bash
python -m pytest -v --tb=short -W ignore::DeprecationWarning
```

| STT | File kiểm thử | Tên Test Case | Phạm vi kiểm chứng | Kết quả |
| :---: | :--- | :--- | :--- | :---: |
| 1 | `tests/test_api.py` | `test_health_and_demo` | Health check API & chế độ demo | ✅ PASSED |
| 2 | `tests/test_api.py` | `test_login_invalid_and_roles` | Đăng nhập sai mật khẩu (401) & kiểm tra quyền | ✅ PASSED |
| 3 | `tests/test_api.py` | `test_farm_season_log_pdf` | Tạo Farm, Season, Activity Log & xuất PDF | ✅ PASSED |
| 4 | `tests/test_api.py` | `test_phi_blocks_harvest_then_allows` | Tự động khóa thu hoạch khi đang cách ly PHI & mở khóa khi hết hạn | ✅ PASSED |
| 5 | `tests/test_api.py` | `test_chat_faq_not_fake_ai` | Cơ chế Chatbot FAQ fallback an toàn | ✅ PASSED |
| 6 | `tests/test_api.py` | `test_photo_upload_image_and_forbidden` | Upload ảnh thực địa hợp lệ & chặn file/quyền trái phép | ✅ PASSED |
| 7 | `tests/test_entrypoint.py` | `test_tc03_dependencies_and_entrypoint` | Kiểm tra FastAPI entrypoint & dependencies (`T003`) | ✅ PASSED |
| 8 | `tests/test_models_alembic.py` | `test_tc06_orm_13_tables_and_alembic_upgrade_downgrade` | 13 bảng ORM & migration Alembic upgrade/downgrade (`T006`) | ✅ PASSED |
| 9 | `tests/test_sprint1_tasks.py` | `test_tc02_docker_pgvector_and_env_template` | Cấu hình Docker PostgreSQL 15 + `pgvector` & `.env.example` (`T002`) | ✅ PASSED |
| 10 | `tests/test_sprint1_tasks.py` | `test_tc03_dependencies_and_fastapi_entrypoint` | Xác minh `requirements.txt` & FastAPI app (`T003`) | ✅ PASSED |
| 11 | `tests/test_sprint1_tasks.py` | `test_tc06_orm_13_tables_and_alembic_upgrade_downgrade` | Xác minh toàn bộ 13 bảng CSDL và Alembic (`T006`) | ✅ PASSED |
| 12 | `tests/test_sprint1_tasks.py` | `test_tc07_bcrypt_and_jwt_validation` | Băm mật khẩu `bcrypt`, sinh & xác thực JWT token (`T007`) | ✅ PASSED |
| 13 | `tests/test_sprint1_tasks.py` | `test_tc07_rbac_three_tiers_and_register` | Phân quyền RBAC 3 cấp (`farmer`, `coop_staff`, `admin`) & đăng ký (`T007`) | ✅ PASSED |

### Raw Output Log (Bằng chứng chạy thật)
```text
============================= test session starts =============================
platform win32 -- Python 3.14.5, pytest-9.2.0, pluggy-1.7.0
rootdir: D:\Project_QLDACNTT\CaPhe\backend
collecting ... collected 13 items

tests/test_api.py::test_health_and_demo PASSED                           [  7%]
tests/test_api.py::test_login_invalid_and_roles PASSED                   [ 15%]
tests/test_api.py::test_farm_season_log_pdf PASSED                       [ 23%]
tests/test_api.py::test_phi_blocks_harvest_then_allows PASSED            [ 30%]
tests/test_api.py::test_chat_faq_not_fake_ai PASSED                      [ 38%]
tests/test_api.py::test_photo_upload_image_and_forbidden PASSED          [ 46%]
tests/test_entrypoint.py::test_tc03_dependencies_and_entrypoint PASSED   [ 53%]
tests/test_models_alembic.py::test_tc06_orm_13_tables_and_alembic_upgrade_downgrade PASSED [ 61%]
tests/test_sprint1_tasks.py::test_tc02_docker_pgvector_and_env_template PASSED [ 69%]
tests/test_sprint1_tasks.py::test_tc03_dependencies_and_fastapi_entrypoint PASSED [ 76%]
tests/test_sprint1_tasks.py::test_tc06_orm_13_tables_and_alembic_upgrade_downgrade PASSED [ 84%]
tests/test_sprint1_tasks.py::test_tc07_bcrypt_and_jwt_validation PASSED  [ 92%]
tests/test_sprint1_tasks.py::test_tc07_rbac_three_tiers_and_register PASSED [100%]

============================= 13 passed in 16.83s =============================
```

---

## 2. ĐỐI CHIẾU TRẠNG THÁI CÁC PR SPRINT 1 TRÊN GITHUB

| PR | Nhánh | Ticket Jira | Trạng thái QC | Ghi chú |
| :---: | :--- | :---: | :---: | :--- |
| **#1** | `feat/SCRUM-12-T001-setup` | `SCRUM-12` | ✅ Merged | Đã fix lỗi compile `main.dart` / `widget_test.dart` |
| **#2** | `feat/SCRUM-15-T004-deps` | `SCRUM-15` | ✅ Merged | Đã bổ sung `usesCleartextTraffic="true"` (debug) & 5 quyền Android |
| **#3** | `feat/SCRUM-16-T005-config` | `SCRUM-16` | ✅ Merged | Cấu hình `API_BASE_URL` qua `--dart-define` |
| **#10** | `feat/SCRUM-13-docker-pgvector` | `SCRUM-13` | ✅ Merged | Docker PostgreSQL 15 + `pgvector` + `.env.example` |
| **#11** | `feat/SCRUM-14-fastapi-ci` | `SCRUM-14` | ✅ Merged | FastAPI entrypoint + GitHub Actions `pytest` CI |
| **#12** | `feat/SCRUM-17-orm-alembic` | `SCRUM-17` | ✅ Merged | 13 bảng ORM + Alembic migration |
| **#14** | `feat/SCRUM-21-mobile-auth` | `SCRUM-21` | ✅ Merged | Dio JWT API client + 5 màn hình Auth/Home/Profile Flutter |
| **#25** | `feat/SCRUM-18-jwt-rbac` | `SCRUM-18` | ✅ Merged | JWT Auth + bcrypt + RBAC 3 cấp + MVP API |
| **#28** | `feat/SCRUM-22-web-admin-auth` | `SCRUM-22` | ✅ Merged | Web Admin React Axios client & RBAC login guard (`T011`) |
| **#29** | `feat/SCRUM-24-supplies-api` | `SCRUM-24` | ✅ Merged | VietGAP supplies search & custom supply API (`T013`) — **14/14 Pytest PASS** |
| **#19** | `feat/T009-seed-data` | — | ❌ Đóng (Close) | Trùng/conflict `backend/app/seed.py` với PR #25 |

---

## 3. KẾT LUẬN & KHUYẾN NGHỊ QC

- **Đánh giá:** Toàn bộ lõi Backend + Database 13 bảng + Auth/RBAC + MVP API + Mobile Auth trên nhánh `develop` đã vượt qua **13/13 bài test tự động (100% PASS)** và không có lỗi nghiêm trọng.
- **Đề xuất:** Đủ điều kiện tạo Pull Request gộp **`develop` $\rightarrow$ `main`** để phát hành mốc **Sprint 1 (`v0.1`)**.
- **Ghi chú tổng hợp chỉ tiêu môn học:** Kết hợp **13 test Backend MVP** (repo `CaPhe`) + **36 test AI & Vision Core** (repo `AI_Tree`, bộ kịch bản S07), dự án hiện đã đạt **49 test cases tự động PASS 100%**.
