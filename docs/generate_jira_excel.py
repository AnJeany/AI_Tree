import openpyxl
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter

wb = openpyxl.Workbook()
ws = wb.active
ws.title = "Jira_Backlog"

# Enable grid lines
ws.views.sheetView[0].showGridLines = True

headers = [
    "Issue Key",
    "Issue Type",
    "Summary",
    "Description",
    "Epic Link / Component",
    "Sprint",
    "Priority",
    "Story Points",
    "Assignee Role",
    "Status"
]

ws.append(headers)

# Styling header
header_font = Font(name="Segoe UI", size=11, bold=True, color="FFFFFF")
header_fill = PatternFill(start_color="1E3A8A", end_color="1E3A8A", fill_type="solid") # Dark blue
header_alignment = Alignment(horizontal="center", vertical="center", wrap_text=True)

thin_border_side = Side(border_style="thin", color="D1D5DB")
thin_border = Border(left=thin_border_side, right=thin_border_side, top=thin_border_side, bottom=thin_border_side)

for col_idx in range(1, len(headers) + 1):
    cell = ws.cell(row=1, column=col_idx)
    cell.font = header_font
    cell.fill = header_fill
    cell.alignment = header_alignment
    cell.border = thin_border
ws.row_dimensions[1].height = 28

# Data items: Epics & 41 Tasks
items = [
    # Epics / User Stories
    ("QL-01", "Epic", "[EPIC 1] Ghi nhật ký canh tác 1-chạm kèm ảnh thực địa", "Cho phép nông dân chụp ảnh, trích xuất thời gian/GPS và lưu nhật ký trong dưới 60s (US1)", "US1 - Nhật ký 1-chạm", "Sprint 1, Sprint 2", "Highest", 8, "TV2 (Lead Mobile)", "To Do"),
    ("QL-02", "Epic", "[EPIC 2] Lập mùa vụ, tự động khóa thu hoạch PHI & hoãn lịch", "Tự sinh lịch mùa vụ mẫu VietGAP, khóa an toàn thu hoạch khi cách ly thuốc BVTV và hoãn lịch linh hoạt (US2)", "US2 - Mùa vụ & PHI", "Sprint 2", "Highest", 8, "TV3 (Lead Backend)", "To Do"),
    ("QL-03", "Epic", "[EPIC 3] Trợ lý AI Kỹ sư Nông nghiệp tư vấn kỹ thuật", "Chatbot AI Gemini 1.5 Flash trả lời < 3s, Semantic Cache, RAG tài liệu khuyến nông SOFRI và Prompt Guard (US3)", "US3 - AI Kỹ sư Nông nghiệp", "Sprint 2", "High", 5, "TV3 (Lead Backend)", "To Do"),
    ("QL-04", "Epic", "[EPIC 4] Web Admin HTX giám sát tập trung & phát cảnh báo", "Bản đồ lưới Grid Map 3 màu, thẩm định lịch mùa vụ của nông hộ và phát cảnh báo dịch hại diện rộng qua FCM (US4)", "US4 - Web Admin HTX", "Sprint 2", "High", 5, "TV1 (PM) / TV3", "To Do"),
    ("QL-05", "Epic", "[EPIC 5] Hạch toán chi phí & xuất báo cáo chuẩn VietGAP", "Tổng hợp chi phí mùa vụ, xuất sổ nhật ký điện tử PDF kèm ảnh thực địa và file Excel chuẩn Cục Trồng trọt (US5)", "US5 - Báo cáo VietGAP", "Sprint 3", "Medium", 5, "TV3 (Lead Backend)", "To Do"),

    # Phase 1: Setup (T001-T004) -> Sprint 1
    ("QL-06", "Task", "[T001] Khởi tạo cấu trúc monorepo cho dự án", "Tạo cây thư mục backend/, web-admin/, mobile/ theo specs/001-agrilog-mvp/plan.md", "Setup", "Sprint 1", "High", 2, "TV1 (PM)", "To Do"),
    ("QL-07", "Task", "[T002] Cấu hình Docker PostgreSQL + pgvector và file môi trường", "Tạo docker-compose.yml (PostgreSQL 15 + pgvector) và backend/.env.example", "Setup", "Sprint 1", "High", 2, "TV3 (Lead Backend)", "To Do"),
    ("QL-08", "Task", "[T003] Cài đặt dependencies Backend FastAPI và tạo entrypoint", "Cài đặt FastAPI, SQLAlchemy, Alembic, Pydantic, APScheduler, Gemini API trong backend/requirements.txt & app/main.py", "Setup", "Sprint 1", "High", 2, "TV3 (Lead Backend)", "To Do"),
    ("QL-09", "Task", "[T004] Cài đặt dependencies Web Admin React và Mobile Flutter", "Cài đặt Vite/React/Recharts/Axios trong web-admin/package.json & Flutter camera/GPS/FCM trong mobile/pubspec.yaml", "Setup", "Sprint 1", "High", 2, "TV2 (Lead Mobile)", "To Do"),

    # Phase 2: Foundational (T005-T011) -> Sprint 1
    ("QL-10", "Task", "[T005] Thiết lập module config và kết nối Database Session", "Xây dựng backend/app/core/config.py và backend/app/core/database.py nạp biến từ .env", "Foundational", "Sprint 1", "High", 2, "TV3 (Lead Backend)", "To Do"),
    ("QL-11", "Task", "[T006] Tạo ORM models 13 bảng CSDL và migration Alembic", "Xây dựng 13 models SQLAlchemy trong backend/app/models/ theo data-model.md và chạy alembic upgrade head", "Foundational", "Sprint 1", "Highest", 5, "TV3 (Lead Backend)", "To Do"),
    ("QL-12", "Task", "[T007] Triển khai xác thực JWT và phân quyền RBAC 3 cấp", "Xây dựng JWT authentication, hash password bcrypt, phân quyền 3 roles (admin, coop_staff, farmer) trong backend/app/api/auth.py", "Foundational", "Sprint 1", "Highest", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-13", "Task", "[T008] Xây dựng Service Audit Trail ghi vết chỉnh sửa", "Lưu lịch sử thay đổi vào bảng audit_trails (actor_id, entity_type, action, old_data, new_data) trong backend/app/services/audit_service.py", "Foundational", "Sprint 1", "Medium", 2, "TV3 (Lead Backend)", "To Do"),
    ("QL-14", "Task", "[T009] Viết kịch bản Seed dữ liệu 3 cây trồng & vật tư VietGAP", "Seed dữ liệu Bưởi Da Xanh, Sầu Riêng, Rau ăn lá, lịch chăm sóc mẫu và danh mục phân/thuốc vào DB qua backend/app/seed.py", "Foundational", "Sprint 1", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-15", "Task", "[T010] Thiết lập API Client và màn hình Đăng nhập Mobile", "Cấu hình HTTP client lưu JWT token và giao diện login trong mobile/lib/core/api_client.dart & features/auth/", "Foundational", "Sprint 1", "High", 3, "TV2 (Lead Mobile)", "To Do"),
    ("QL-16", "Task", "[T011] Thiết lập Axios Client và route guard Web Admin", "Cấu hình Axios interceptor gắn Bearer token và bảo vệ route theo role trong web-admin/src/services/api.ts & LoginPage.tsx", "Foundational", "Sprint 1", "High", 3, "TV1 (PM) / Dev", "To Do"),

    # Phase 3: US1 - Ghi nhật ký 1-chạm (T012-T018) -> T012-T013 Sprint 1, T014-T018 Sprint 2
    ("QL-17", "Sub-task", "[T012] Xây dựng Repository, Service và API quản lý Thửa ruộng", "CRUD thửa ruộng (tên, diện tích m2, loại đất, tọa độ GPS) trong backend/app/api/farms.py", "US1 - Nhật ký 1-chạm", "Sprint 1", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-18", "Sub-task", "[T013] Xây dựng API danh mục Cây trồng và Vật tư nông nghiệp", "Endpoints tra cứu vật tư VietGAP và khai báo vật tư tự do (POST /supplies/custom) trong backend/app/api/supplies.py", "US1 - Nhật ký 1-chạm", "Sprint 1", "High", 2, "TV3 (Lead Backend)", "To Do"),
    ("QL-19", "Sub-task", "[T014] Xây dựng Service xử lý lưu trữ Ảnh thực địa & GPS fallback", "Tiếp nhận upload ảnh thực địa, lưu trữ và fallback tọa độ mặc định của thửa ruộng khi mất GPS trong backend/app/services/storage_service.py", "US1 - Nhật ký 1-chạm", "Sprint 2", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-20", "Sub-task", "[T015] Xây dựng API Ghi nhật ký, Xem timeline và Xóa mềm", "Endpoint tạo nhật ký (POST /seasons/{id}/logs), xem timeline và xóa mềm kèm ghi Audit Trail trong backend/app/api/logs.py", "US1 - Nhật ký 1-chạm", "Sprint 2", "Highest", 5, "TV3 (Lead Backend)", "To Do"),
    ("QL-21", "Sub-task", "[T016] Thiết kế màn hình Danh sách và Thêm mới Thửa ruộng Mobile", "Giao diện quản lý các thửa ruộng canh tác của nông hộ trong mobile/lib/features/farms/farm_list_screen.dart", "US1 - Nhật ký 1-chạm", "Sprint 2", "High", 3, "TV2 (Lead Mobile)", "To Do"),
    ("QL-22", "Sub-task", "[T017] Xây dựng màn hình Ghi nhật ký 1-chạm chụp ảnh trên Mobile", "Tích hợp Camera chụp ảnh thực địa, tự động gắn GPS/thời gian, chọn phân/thuốc trong mobile/lib/features/logs/quick_log_screen.dart", "US1 - Nhật ký 1-chạm", "Sprint 2", "Highest", 5, "TV2 (Lead Mobile)", "To Do"),
    ("QL-23", "Sub-task", "[T018] Xây dựng màn hình Dòng thời gian (Timeline) Nhật ký vụ mùa", "Hiển thị danh sách hoạt động canh tác theo ngày kèm hình ảnh và thẻ chi phí trong mobile/lib/features/logs/log_timeline_screen.dart", "US1 - Nhật ký 1-chạm", "Sprint 2", "High", 3, "TV2 (Lead Mobile)", "To Do"),

    # Phase 4: US2 - Mùa vụ, Khóa PHI & Hoãn lịch (T019-T024) -> Sprint 2
    ("QL-24", "Sub-task", "[T019] Xây dựng API tạo Mùa vụ và tự sinh lịch chăm sóc mẫu", "Khi nông dân chọn giống cây và ngày xuống giống, tự động nhân bản các mốc task từ template vào season_tasks trong backend/app/services/season_service.py", "US2 - Mùa vụ & PHI", "Sprint 2", "Highest", 5, "TV3 (Lead Backend)", "To Do"),
    ("QL-25", "Sub-task", "[T020] Triển khai cơ chế Tự động tính hạn PHI & Khóa Thu hoạch", "Tính phi_end_date khi phun thuốc BVTV, cập nhật phi_unlock_at cho mùa vụ và từ chối log harvest bằng HTTP 422 trong backend/app/services/log_service.py", "US2 - Mùa vụ & PHI", "Sprint 2", "Highest", 5, "TV3 (Lead Backend)", "To Do"),
    ("QL-26", "Sub-task", "[T021] Xây dựng API Hoãn lịch chăm sóc linh hoạt (Dynamic Reschedule)", "API lùi lịch mốc chăm sóc (PATCH /tasks/{id}/postpone) và tự động tịnh tiến các task pending kế tiếp trong backend/app/services/season_service.py", "US2 - Mùa vụ & PHI", "Sprint 2", "Highest", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-27", "Sub-task", "[T022] Xây dựng Cron Job quét lịch 06:30 sáng và bắn Push Notification", "APScheduler chạy định kỳ 06h30 sáng gửi thông báo nhắc việc qua Firebase Cloud Messaging (FCM) trong backend/app/core/scheduler.py", "US2 - Mùa vụ & PHI", "Sprint 2", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-28", "Sub-task", "[T023] Xây dựng màn hình Mùa vụ, Đếm ngược PHI & Modal hoãn lịch", "Giao diện chi tiết mùa vụ, đồng hồ đếm ngược ngày an toàn PHI, nút hoãn lịch và khóa nút thu hoạch trong mobile/lib/features/seasons/season_detail_screen.dart", "US2 - Mùa vụ & PHI", "Sprint 2", "Highest", 5, "TV2 (Lead Mobile)", "To Do"),
    ("QL-29", "Sub-task", "[T024] Tích hợp FCM Token và Handler nhận thông báo đẩy trên Mobile", "Đăng ký FCM token khi mở app và xử lý hiển thị banner thông báo nhắc việc trong mobile/lib/core/notification_handler.dart", "US2 - Mùa vụ & PHI", "Sprint 2", "High", 2, "TV2 (Lead Mobile)", "To Do"),

    # Phase 5: US3 - Trợ lý AI Kỹ sư Nông nghiệp (T025-T028) -> Sprint 2
    ("QL-30", "Sub-task", "[T025] Xây dựng AI Service (Throttle, Prompt Guard, Cache, Key Rotation)", "Pipeline AI: Giới hạn 3 req/phút, Prompt Guard chặn ngoài ngành, Semantic Cache DB, kẹp tri thức SOFRI, xoay vòng 4 API Key Gemini trong backend/app/services/ai_service.py", "US3 - AI Kỹ sư Nông nghiệp", "Sprint 2", "Highest", 5, "TV3 (Lead Backend)", "To Do"),
    ("QL-31", "Sub-task", "[T026] Xây dựng API Chatbot AI, Lịch sử hội thoại & Đánh giá hữu ích", "Endpoints POST /ai/chat, xem lịch sử phiên chat và đánh giá phản hồi (PATCH feedback) trong backend/app/api/ai.py", "US3 - AI Kỹ sư Nông nghiệp", "Sprint 2", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-32", "Sub-task", "[T027] Nạp tri thức khuyến nông VietGAP & câu hỏi FAQ dự phòng", "Seed 30 đoạn văn bản tri thức chuẩn SOFRI và 20 câu hỏi thường gặp vào ai_knowledge_cache trong backend/app/seed.py", "US3 - AI Kỹ sư Nông nghiệp", "Sprint 2", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-33", "Sub-task", "[T028] Xây dựng màn hình Chatbot Kỹ sư Nông nghiệp trên Mobile", "Giao diện chat trực quan với trợ lý AI, hiển thị gợi ý câu hỏi mẫu, tag nguồn trả lời và nút đánh giá hữu ích trong mobile/lib/features/ai_chat/ai_chat_screen.dart", "US3 - AI Kỹ sư Nông nghiệp", "Sprint 2", "Highest", 5, "TV2 (Lead Mobile)", "To Do"),

    # Phase 6: US4 - Web Admin HTX (T029-T033) -> Sprint 2
    ("QL-34", "Sub-task", "[T029] Xây dựng API Grid Map, Thẩm định mùa vụ & Khôi phục log xóa", "Endpoints GET /coop/grid-map, duyệt kế hoạch vụ mùa (PATCH review) và khôi phục nhật ký bị xóa mềm trong backend/app/api/coop.py", "US4 - Web Admin HTX", "Sprint 2", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-35", "Sub-task", "[T030] Xây dựng API Phát cảnh báo dịch hại và kích hoạt Push Notification", "Endpoint tạo cảnh báo dịch hại (POST /warnings) và tự động kích hoạt gửi FCM hàng loạt đến nông dân trong backend/app/services/warning_service.py", "US4 - Web Admin HTX", "Sprint 2", "High", 3, "TV3 (Lead Backend)", "To Do"),
    ("QL-36", "Sub-task", "[T031] Thiết kế trang Bản đồ lưới Thửa ruộng 3 màu (Grid Map)", "Giao diện Web hiển thị các thửa ruộng trực quan theo mã màu (Xanh: Bình thường, Đỏ: Đang cách ly thuốc, Vàng: Cảnh báo dịch) trong web-admin/src/pages/GridMapPage.tsx", "US4 - Web Admin HTX", "Sprint 2", "Highest", 5, "TV1 (PM) / Dev", "To Do"),
    ("QL-37", "Sub-task", "[T032] Thiết kế trang Thẩm định Kế hoạch mùa vụ & Khôi phục nhật ký", "Giao diện cho cán bộ HTX duyệt/trả kế hoạch canh tác và quản lý danh sách nhật ký xóa mềm trong web-admin/src/pages/SeasonReviewPage.tsx", "US4 - Web Admin HTX", "Sprint 2", "High", 3, "TV1 (PM) / Dev", "To Do"),
    ("QL-38", "Sub-task", "[T033] Thiết kế trang Phát cảnh báo dịch hại diện rộng Web Admin", "Biểu mẫu phát lệnh cảnh báo dịch bệnh khẩn cấp kèm chọn vùng ảnh hưởng và biện pháp xử lý trong web-admin/src/pages/WarningsPage.tsx", "US4 - Web Admin HTX", "Sprint 2", "High", 2, "TV1 (PM) / Dev", "To Do"),

    # Phase 7: US5 - Xuất Báo cáo VietGAP (T034-T037) -> Sprint 3
    ("QL-39", "Sub-task", "[T034] Xây dựng Engine xuất Sổ nhật ký VietGAP PDF & Excel", "Dùng WeasyPrint tạo mẫu PDF chuẩn Cục Trồng trọt có logo HTX, bảng chi phí, ảnh thực địa và openpyxl tạo file .xlsx trong backend/app/services/report_service.py", "US5 - Báo cáo VietGAP", "Sprint 3", "Highest", 5, "TV3 (Lead Backend)", "To Do"),
    ("QL-40", "Sub-task", "[T035] Xây dựng API tải về báo cáo mùa vụ VietGAP (.pdf, .xlsx)", "Endpoints xuất file GET /reports/seasons/{id}/vietgap.pdf và .xlsx kèm phân quyền hợp lệ trong backend/app/api/reports.py", "US5 - Báo cáo VietGAP", "Sprint 3", "High", 2, "TV3 (Lead Backend)", "To Do"),
    ("QL-41", "Sub-task", "[T036] Thiết kế trang Thống kê Chi phí & Tải báo cáo trên Web Admin", "Dashboard biểu đồ chi phí phân bón/thuốc/nhân công (Recharts) và các nút xuất báo cáo trong web-admin/src/pages/ReportsPage.tsx", "US5 - Báo cáo VietGAP", "Sprint 3", "High", 3, "TV1 (PM) / Dev", "To Do"),
    ("QL-42", "Sub-task", "[T037] Tích hợp nút Xuất & Chia sẻ sổ nhật ký VietGAP trên Mobile", "Bổ sung nút tải/chia sẻ file PDF sổ nhật ký VietGAP trực tiếp trên điện thoại nông dân trong mobile/lib/features/seasons/season_report_button.dart", "US5 - Báo cáo VietGAP", "Sprint 3", "High", 2, "TV2 (Lead Mobile)", "To Do"),

    # Phase 8: Polish, Test & Deploy (T038-T041) -> Sprint 3
    ("QL-43", "Task", "[T038] Xây dựng bộ Kiểm thử tự động Pytest API & Integration (>= 40 cases)", "Viết >= 40 test cases phủ toàn bộ API Auth, Farms, Seasons, Khóa PHI, Dynamic Rescheduling, Soft Delete, Audit trong backend/tests/test_api_mvp.py", "Polish & QA", "Sprint 3", "Highest", 5, "TV4 (Lead QA)", "To Do"),
    ("QL-44", "Task", "[T039] Xây dựng bộ Benchmark kiểm thử chuyên môn Chatbot AI (>= 30 kịch bản)", "Viết script kiểm thử >= 30 kịch bản nông nghiệp, đo thời gian < 3s, kiểm tra prompt guard và cache hit trong backend/tests/test_ai_scenarios.py", "Polish & QA", "Sprint 3", "Highest", 5, "TV4 (Lead QA)", "To Do"),
    ("QL-45", "Task", "[T040] Cấu hình Dockerfile, CORS, Swagger UI và Deploy Cloud Render.com", "Chuẩn bị backend/Dockerfile, cấu hình Render.com / Cloudflare Tunnel để demo kết nối Mobile thật lên Cloud", "Polish & QA", "Sprint 3", "Highest", 3, "TV3 / TV1", "To Do"),
    ("QL-46", "Task", "[T041] Thực thi thẩm định toàn diện 5 kịch bản End-to-End theo quickstart.md", "Chạy kiểm thử thực tế toàn bộ 5 User Stories từ thiết bị thật trước khi đóng gói Release Candidate v1.0-rc", "Polish & QA", "Sprint 3", "Highest", 3, "TV4 (Lead QA)", "To Do")
]

# Color styling for rows
epic_fill = PatternFill(start_color="EFF6FF", end_color="EFF6FF", fill_type="solid") # light blue
data_font = Font(name="Segoe UI", size=10)
bold_data_font = Font(name="Segoe UI", size=10, bold=True)

for row_idx, item in enumerate(items, start=2):
    ws.append(item)
    is_epic = item[1] == "Epic"
    
    for col_idx in range(1, len(item) + 1):
        cell = ws.cell(row=row_idx, column=col_idx)
        cell.font = bold_data_font if is_epic or col_idx in [1, 2, 7, 8] else data_font
        cell.border = thin_border
        
        if is_epic:
            cell.fill = epic_fill
            
        # Alignments
        if col_idx in [1, 2, 6, 7, 8, 10]:
            cell.alignment = Alignment(horizontal="center", vertical="center")
        elif col_idx in [5, 9]:
            cell.alignment = Alignment(horizontal="left", vertical="center")
        else:
            cell.alignment = Alignment(horizontal="left", vertical="center", wrap_text=True)
            
    ws.row_dimensions[row_idx].height = 24 if not is_epic else 26

# Set column widths
col_widths = {
    "A": 12, # Issue Key
    "B": 14, # Issue Type
    "C": 48, # Summary
    "D": 75, # Description
    "E": 28, # Epic Link
    "F": 18, # Sprint
    "G": 12, # Priority
    "H": 14, # Story Points
    "I": 22, # Assignee Role
    "J": 12  # Status
}

for col_letter, width in col_widths.items():
    ws.column_dimensions[col_letter].width = width

wb.save("docs/JIRA_BACKLOG_TASKS.xlsx")
print("SUCCESS: Generated docs/JIRA_BACKLOG_TASKS.xlsx with 46 items.")
