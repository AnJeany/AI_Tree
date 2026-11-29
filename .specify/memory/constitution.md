# AgriLog AI - Project Constitution

> **Dự án:** App nhật ký canh tác và nhắc lịch chăm sóc cây trồng tích hợp chatbot AI (Đề tài #86 - Mã: `QL29-M`)  
> **Quy chuẩn:** Scrum Guide 2020 (8 tuần - 3 Sprint chính) | **Mục tiêu điểm số:** 9.5/10  
> **Học phần:** Quản lý Dự án Công nghệ Thông tin – Giảng viên: ThS. Nguyễn Hữu Trung  

---

## Core Principles

### I. Quy chuẩn Scrum 2020 & Tam giác đồng bộ (NON-NEGOTIABLE)
1. **Tính nhất quán dữ liệu 100%:** Toàn bộ công việc kỹ thuật phải đồng bộ tuyệt đối giữa:
   * **Jira Software (User Stories & Tasks):** Quản lý Product Backlog, ước lượng Story Points (Fibonacci), theo dõi Burndown Chart.
   * **GitHub (Version Control):** Mọi commit phải có mã Jira `[QL-XX] Động từ + mô tả` (ví dụ: `[QL-12] Tao API lich bon phan`). Merge code vào `develop` bắt buộc qua Pull Request có review approve.
   * **Microsoft Project (`.mpp`):** Đồng bộ cấu trúc WBS 3-4 cấp độ, lưu Baseline cố định tại mốc M2 (Tuần 2), cập nhật % Complete theo từng Sprint.
   * **Báo cáo EVM (D10):** Tính toán chuẩn xác các chỉ số BCWS (PV), BCWP (EV), ACWP (AC), SV, CV, SPI, CPI khớp với tiến độ thật.
2. **Quy tắc phân nhánh Git (Git Flow):**
   * `main`: Nhánh phát hành ổn định, chỉ merge từ `develop` khi kết thúc Sprint (gắn tag release `v0.1`, `v0.2`, `v1.0`).
   * `develop`: Nhánh tích hợp chính của cả nhóm.
   * `feature/QL-XX-ten-chuc-nang`: Nhánh phát triển của từng cá nhân.

---

### II. Rào chắn Phạm vi Dự án (Project Scope Guardrails)
1. **Phạm vi Trong dự án (In-Scope - Hệ thống AgriLog AI):**
   * **Ràng buộc kiến trúc:** 100% Thuần phần mềm (Pure Software) — Tuyệt đối KHÔNG sử dụng cảm biến IoT cắm đất (pH, NPK, độ ẩm), trạm thời tiết vật lý hay vi điều khiển. Chỉ sử dụng Camera và dịch vụ định vị (Location Services) có sẵn trên điện thoại của nông dân.
   * **Mobile App (Flutter):** Chụp ảnh thực địa kèm metadata thời gian/tọa độ, ghi nhật ký 1-chạm, xem timeline lịch mùa vụ, cơ chế hoãn/lùi lịch linh hoạt (Dynamic Rescheduling), hạch toán chi phí đầu vào, nhận push notification nhắc việc.
   * **Web Admin (ReactJS):** Bản đồ lưới giám sát thửa ruộng (Grid Map), thẩm định & phê duyệt lịch canh tác, phát cảnh báo dịch bệnh diện rộng, dashboard phân tích sản lượng/chi phí, xuất báo cáo chuẩn hóa VietGAP.
   * **Backend & CSDL (FastAPI + PostgreSQL):** REST API OpenAPI/Swagger UI, Task Scheduler quét thông báo định kỳ, phân quyền RBAC 3 cấp, Audit Trail chống gian lận số liệu, CSDL quan hệ $\ge$ 8 bảng có ERD chi tiết.
   * **AI Engine:** Chatbot Gemini 1.5 Flash API (Text-based), System Prompt Guard chặn ngoài ngành, lưu log hội thoại, bộ test case $\ge$ 30 kịch bản nông nghiệp.
2. **Phạm vi Ngoài dự án (Out-of-Scope - Không thực hiện):**
   * Không phát triển thiết bị phần cứng IoT hoặc trạm quan trắc thời tiết vật lý.
   * Không tích hợp thanh toán trực tuyến hoặc sàn thương mại điện tử mua bán nông sản.
   * Không tự huấn luyện (train) mô hình AI từ đầu (tuân thủ quy định đề cương môn học).

---

### III. Tiêu chuẩn Kiến trúc & Công nghệ Cố định
1. **Mobile Client:** Flutter (Online-first, kết nối REST API chuẩn HTTPS, giao diện tối giản cho nông dân).
2. **Web Portal:** ReactJS / Next.js (Dành cho Cán bộ kỹ thuật HTX, thư viện biểu đồ Recharts/Chart.js).
3. **Back-end Service:** FastAPI (Python) hoặc Node.js (Express), cấu trúc Clean Architecture / Controller-Service-Repository.
4. **Cơ sở dữ liệu:** PostgreSQL (Lưu trữ trên Supabase hoặc Neon.tech), thiết kế chuẩn hóa $\ge$ 8 bảng, có khóa ngoại, index và sơ đồ ERD chi tiết. Có sẵn extension `pgvector` phục vụ tri thức RAG.
5. **AI Integration:** Google Gemini 1.5 Flash API kết hợp Semantic Cache trong PostgreSQL (giảm thiểu chi phí token, phản hồi tức thời dưới 1s cho các câu hỏi phổ biến).

---

### IV. Định nghĩa Hoàn thành (Definition of Done - DoD) & Clean Code
Một tính năng chỉ được đánh dấu "Done" và chuyển sang cột nghiệm thu khi:
1. Chạy được thực tế trên môi trường Staging/Dev, không có lỗi dừng đột ngột (crash/unhandled exception).
2. API endpoint tương ứng đã được kiểm thử (200 OK) và cập nhật tài liệu đầy đủ trên Swagger UI.
3. Không hardcode bí mật: Toàn bộ API Keys, JWT Secret, Database Connection String phải nằm trong file `.env`.
4. Mã nguồn tuân thủ nguyên tắc YAGNI (ưu tiên đơn giản, không viết trừu tượng hóa thừa thãi, dễ maintain).
5. Đã tạo Pull Request vào nhánh `develop`, giải quyết hết conflict và được ít nhất 1 thành viên review chấp thuận.

---

### V. Đảm bảo Chất lượng, Kiểm thử & Nghĩa vụ Demo
1. **Chỉ tiêu kiểm thử bắt buộc:**
   * Tối thiểu **40 test cases** kiểm thử chức năng và tích hợp API (Postman/Pytest).
   * Tối thiểu **30 kịch bản test chuyên môn** cho Chatbot AI kỹ sư nông nghiệp (S07).
2. **Nghĩa vụ Demo chạy thật (Executable Increments):**
   * Tuyệt đối không demo bằng slide hoặc ảnh chụp màn hình.
   * **Mốc M3 (Cuối Sprint 1):** Demo bản dựng `v0.1` (Đăng nhập, phân quyền, CRUD danh mục, Swagger API).
   * **Mốc M4 (Cuối Sprint 2 - Báo cáo Giữa kỳ 15%):** Demo bản dựng `v0.2` (Luồng khép kín Nông dân $\leftrightarrow$ Cán bộ HTX + AI hỏi đáp).
   * **Mốc M6 (Bảo vệ Cuối kỳ 50%):** Demo bản dựng hoàn chỉnh `v1.0` (File cài đặt Mobile APK + Link Web deploy Cloud).

---

## Governance & Compliance

* **Hiệu lực thi hành:** Hiến pháp này có giá trị tối cao đối với toàn bộ thành viên Scrum Team (4 thành viên). Mọi tài liệu đặc tả (`spec.md`), kế hoạch kỹ thuật (`plan.md`) và danh sách công việc (`tasks.md`) của Spec Kit bắt buộc phải tuân thủ nghiêm ngặt các điều khoản trong hiến pháp này.
* **Kiểm soát thay đổi:** Mọi sửa đổi liên quan đến công nghệ, phạm vi hoặc kiến trúc cốt lõi phải được thảo luận trong buổi Sprint Retrospective và được phê duyệt bởi Product Owner (TV1) và Scrum Team.

**Phiên bản Hiến pháp:** 1.0.0 | **Ngày phê chuẩn:** 22/11/2026 | **Trạng thái:** ACTIVE (ĐANG ÁP DỤNG)
