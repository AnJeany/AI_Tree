# BỘ GIÁO DỤC VÀ ĐÀO TẠO  
### TRƯỜNG ĐẠI HỌC CÔNG NGHỆ TP.HCM (HUTECH)  
**KHOA CÔNG NGHỆ THÔNG TIN**  
**MÔN HỌC: QUẢN LÝ DỰ ÁN CÔNG NGHỆ THÔNG TIN (MAN104)**  

---

# 📜 BẢN TÔN CHỈ DỰ ÁN (PROJECT CHARTER)
### Mã tài liệu: D01 – Bài 2: Quản lý Phạm vi Dự án

---

## 1. THÔNG TIN CHUNG (PROJECT GENERAL INFORMATION)

| Mục | Nội dung chi tiết |
|:---|:---|
| **Tên dự án (Project Title)** | **App nhật ký canh tác và nhắc lịch chăm sóc cây trồng tích hợp chatbot AI** |
| **Mã đề tài** | **QL29-M (Đề tài số 86 - Lĩnh vực 29: Nông nghiệp)** |
| **Độ khó đề tài** | Khá (3 điểm) — Điểm trần tối đa: **9.5 điểm** |
| **Ngày bắt đầu (Start Date)** | 17/11/2026 |
| **Ngày kết thúc dự kiến (Projected Finish Date)** | 10/01/2027 (Kéo dài trong 8 tuần) |
| **Mô hình & Khung làm việc** | **Scrum 2020** (Tổng cộng 8 Sprint, nhịp độ **1 tuần / Sprint**) |
| **Giám đốc dự án / Trưởng nhóm (Project Manager)** | **Nguyễn Trần Khôi** |
| **Thông tin liên hệ Giám đốc dự án** | SĐT: [Để trống] — Email: [Để trống] |
| **Giảng viên hướng dẫn & Đánh giá** | **ThS. Nguyễn Hữu Trung** |
| **Đơn vị phối hợp khảo sát & thử nghiệm** | **Hợp tác xã Nông nghiệp Công nghệ cao Củ Chi (TP.HCM)** |

---

## 2. THÔNG TIN VỀ KINH PHÍ DỰ ÁN (BUDGET INFORMATION)

Tổng ngân sách ước tính ban đầu: **1.500.000 VNĐ** (Một triệu năm trăm nghìn đồng), phục vụ cho các hạng mục chi phí công nghệ trong 8 tuần triển khai:

| STT | Khoản mục chi phí | Dự toán (VNĐ) | Ghi chú & Mục đích sử dụng |
|:---:|---|:---:|---|
| 1 | **Dịch vụ LLM API cho Chatbot AI** | 500.000 | Token API (OpenAI GPT-4o mini / Google Gemini Flash) phục vụ hỏi đáp khuyến nông và tool calling |
| 2 | **Hạ tầng Cloud Hosting & Tên miền** | 400.000 | Thuê VPS/Cloud (Render, Railway hoặc VPS cá nhân) chạy Docker Back-end & Database PostgreSQL |
| 3 | **Dịch vụ Lưu trữ Đa phương tiện** | 200.000 | Lưu trữ hình ảnh nhật ký canh tác thực tế của nông dân (Cloudinary / AWS S3) |
| 4 | **Dịch vụ API Thời tiết chuyên sâu** | 150.000 | Chi phí dự phòng nâng cấp API dự báo thời tiết nông vụ (OpenWeatherMap / WeatherAPI) |
| 5 | **Chi phí Khảo sát & Dự phòng rủi ro** | 250.000 | Chi phí đi lại khảo sát thực tế tại đơn vị HTX nông nghiệp và chi phí phát sinh |
| **TỔNG CỘNG** | | **1.500.000 VNĐ** | *(Ngân sách tự túc phân bổ đều giữa các thành viên dự án)* |

---

## 3. BỐI CẢNH & MỤC TIÊU DỰ ÁN (PROJECT OBJECTIVES)

### 3.1. Bối cảnh bài toán thực tế
Hiện nay tại nhiều hợp tác xã và nông hộ, việc ghi chép nhật ký mùa vụ chủ yếu thực hiện thủ công trên sổ giấy, dễ thất lạc, khó tra cứu và thiếu minh chứng truy xuất nguồn gốc (hình ảnh thực tế). Bên cạnh đó, bà con nông dân thường quên hoặc thực hiện sai lệch thời điểm bón phân, tưới nước, dẫn đến giảm năng suất cây trồng. Cán bộ kỹ thuật của hợp tác xã gặp khó khăn khi phải quản lý và giám sát hàng chục thửa ruộng cùng lúc.

### 3.2. Mục tiêu cụ thể theo chuẩn S.M.A.R.T
1. **Về Sản phẩm phần mềm (Deliverables):**
   * **Mobile App (Nông dân):** Cho phép nông dân ghi nhật ký canh tác kèm ảnh dưới **1 phút/lần**; hỗ trợ **chế độ Offline** lưu trữ cục bộ khi mất sóng và tự động đồng bộ khi có mạng; gửi Push Notification nhắc lịch tưới tiêu, bón phân chính xác 100%.
   * **Web Quản trị (Cán bộ kỹ thuật):** Theo dõi tập trung trạng thái mùa vụ, tiến độ sinh trưởng, duyệt quy trình chăm sóc và xem biểu đồ chi phí/sản lượng của tối thiểu 20 thửa ruộng.
   * **Back-end REST API & CSDL:** Hệ thống API có tài liệu Swagger chuẩn hóa, cơ sở dữ liệu quan hệ PostgreSQL chuẩn $\ge$ 8 bảng.
   * **Chatbot AI (Kỹ sư nông nghiệp ảo):** Tích hợp qua API LLM sẵn có, đóng vai trò trợ lý hỏi đáp kỹ thuật canh tác, tư vấn triệu chứng sâu bệnh dựa trên tài liệu khuyến nông; có khả năng **Tool Calling** thao tác ghi nhật ký qua giọng nói/text.
2. **Về Tiến độ & Quy trình (Scrum):**
   * Hoàn thành đúng hạn trong **8 tuần (8 Sprint - 1 tuần/sprint)**.
   * Đạt đầy đủ 6 mốc kiểm tra của Giảng viên (**M1 $\rightarrow$ M6**), sẵn sàng bản demo Increment chạy thật ở cuối mỗi sprint.
3. **Về Chất lượng & Minh chứng thực tế:**
   * $\ge 40$ test cases chức năng, $\ge 30$ prompts kiểm thử chất lượng Chatbot AI.
   * Có biên bản khảo sát nhu cầu ban đầu và phiếu xác nhận đánh giá thử nghiệm người dùng (UAT) từ HTX nông nghiệp đối tác.

---

## 4. CÁCH TIẾP CẬN DỰ ÁN (APPROACH)

Dự án áp dụng khung làm việc **Scrum 2020** với nhịp độ phát triển linh hoạt và các tiêu chuẩn kỹ thuật sau:

1. **Khung quy trình (Process Framework):**
   * Vận hành theo Scrum 2020: 8 Sprint (mỗi tuần 1 Sprint).
   * Họp **Daily Scrum** định kỳ 3 lần/tuần (Thứ 2, Thứ 4, Thứ 6 lúc 21h00 - 15 phút) để rà soát tiến độ và tháo gỡ trở ngại.
   * Cuối mỗi Sprint tổ chức **Sprint Review** (demo phần mềm chạy thật cho Giảng viên/Stakeholders nghiệm thu) và **Sprint Retrospective** (họp nội bộ cải tiến quy trình).
2. **Công nghệ & Kiến trúc đề xuất:**
   * **Mobile App:** Flutter (hỗ trợ Android/iOS, tích hợp SQLite/Isar để lưu offline).
   * **Web Admin:** ReactJS (hoặc Next.js) kết hợp TailwindCSS/Ant Design.
   * **Back-end & API:** Python FastAPI hoặc Node.js (Express), tài liệu hóa API bằng Swagger/OpenAPI.
   * **Cơ sở dữ liệu:** PostgreSQL (CSDL quan hệ $\ge 8$ bảng).
   * **AI & Cloud Services:** OpenAI API / Google Gemini Flash, Firebase Cloud Messaging (thông báo nhắc lịch), OpenWeatherMap API (thời tiết nông vụ).
3. **Quản trị công cụ & Minh chứng minh bạch:**
   * **GitHub:** Private repo, tuân thủ Git Flow (`main`, `develop`, `feature/*`), bắt buộc commit message có mã Jira (vd: `[QL-12]`), PR cần $\ge 1$ người review. Cả 4 thành viên đều phải có đóng góp code.
   * **Jira Software:** Quản trị Product Backlog ($\ge 25$ User Stories), Sprint Backlog, Scrum Board, Burndown Chart.
   * **Microsoft Project:** Lập WBS, gán tài nguyên, lưu Kế hoạch cơ sở (Baseline) ở Mốc M2 và theo dõi chỉ số EVM hàng tuần.

---

## 5. VAI TRÒ VÀ TRÁCH NHIỆM (ROLES AND RESPONSIBILITIES)

Nhóm gồm **4 thành viên** với cơ cấu tổ chức tự quản:

| STT | Họ và tên | MSSV | Chức danh & Vai trò Scrum | Lĩnh vực QLDA chủ trì | Thông tin liên hệ |
|:---:|---|:---:|---|---|---|
| **1** | **Nguyễn Trần Khôi** | [Để trống] | **Project Manager (PM) kiêm Product Owner (PO)**<br>*(Scrum Master + PO)* | - Quản lý Phạm vi (Bài 2)<br>- Tiến độ & Baseline (Bài 3)<br>- Chi phí & EVM (Bài 4)<br>- Tích hợp & Stakeholders (Bài 9)<br>*Hồ sơ: D01–D10, D24–D27, S01, S08, S09* | SĐT: [Để trống]<br>Email: [Để trống] |
| **2** | **Mai Phát Đạt** | **238060435** | **Fullstack Developer 1 (Lead Mobile & UI/UX)**<br>*(Developer)* | - Thiết kế Prototype Figma (S02)<br>- Lập trình Mobile App Flutter & Offline SQLite<br>- Quản lý Nhân sự & RACI (Bài 6)<br>- Quản lý Truyền thông (Bài 7)<br>*Hồ sơ: D14–D19, S02, S04* | SĐT: **0932183689**<br>Email: stipud172@gmail.com |
| **3** | **Vũ Đinh Minh Hoàng** | **2380600747** | **Fullstack Developer 2 (Lead Backend & AI)**<br>*(Developer)* | - Thiết kế CSDL (ERD $\ge$ 8 bảng)<br>- Viết Back-end REST API & Swagger UI<br>- Lập trình Web Quản trị ReactJS<br>- Tích hợp LLM Chatbot AI & Weather API<br>- Quản lý Mua sắm (Bài 9: D23 Make-or-Buy)<br>*Hồ sơ: D23, S03, S04, S05, S07* | SĐT: **0833782929**<br>Email: minhhoanghcm10@gmail.com |
| **4** | **Thái Vũ Trường An** | **2380600022** | **QA/QC Tester & Release Manager**<br>*(Developer)* | - Quản lý Chất lượng & DoD (Bài 5)<br>- Thiết kế Test Cases ($\ge 40$ test + $\ge 30$ test AI)<br>- Quản lý Rủi ro (Bài 8: D20–D22)<br>- Biên tập Video Demo 5-7p & Slide bảo vệ (S06)<br>*Hồ sơ: D11–D13, D20–D22, S06* | SĐT: **0938289897**<br>Email: antha1902@gmail.com |

---

## 6. KÝ TÊN XÁC NHẬN CỦA CÁC THÀNH VIÊN THAM GIA

Bằng việc ký tên dưới đây, tất cả thành viên trong nhóm cam kết hiểu rõ tôn chỉ dự án, chấp hành nghiêm túc quy trình Scrum, chủ động hoàn thành các gói công việc được phân công đúng thời hạn và duy trì hoạt động minh bạch trên các hệ thống GitHub, Jira và MS Project.

| STT | Họ và tên thành viên | Vai trò trong dự án | Chữ ký xác nhận |
|:---:|---|---|:---:|
| 1 | **Nguyễn Trần Khôi** | Project Manager kiêm Product Owner | *(Ký và ghi rõ họ tên)* |
| 2 | **Mai Phát Đạt** | Fullstack 1 (Lead Mobile & UI/UX) | *(Ký và ghi rõ họ tên)* |
| 3 | **Vũ Đinh Minh Hoàng** | Fullstack 2 (Lead Backend & AI) | *(Ký và ghi rõ họ tên)* |
| 4 | **Thái Vũ Trường An** | QA/QC Tester & Release Lead | *(Ký và ghi rõ họ tên)* |

---

## 7. CHÚ THÍCH & Ý KIẾN CỦA CÁC BÊN LIÊN QUAN (STAKEHOLDER COMMENTS)

* **Ý kiến Giảng viên hướng dẫn (ThS. Nguyễn Hữu Trung):**  
  * *Tình trạng phê duyệt đề tài:* $\square$ Đạt yêu cầu chấp thuận $\quad \square$ Yêu cầu chỉnh sửa  
  * *Nhận xét sơ bộ Mốc M1:* ...................................................................................................................................................  
  * *Chữ ký của Giảng viên:* .................................................................................................................................................
* **Ý kiến Đại diện Đơn vị Khảo sát (HTX Nông nghiệp Củ Chi):**  
  * Nhất trí hỗ trợ cung cấp thông tin quy trình canh tác thực tế, tạo điều kiện để nhóm sinh viên khảo sát nhu cầu bà con nông dân và tham gia đánh giá thử nghiệm nghiệm thu (UAT) ở Sprint cuối.
