# 📚 CẨM NANG TOÀN DIỆN MÔN QLDA CNTT – ĐỀ TÀI #86

> **Môn học:** Quản lý Dự án Công nghệ Thông tin (Scrum 2020 – 8 tuần)  
> **Giảng viên ra đề / hướng dẫn:** ThS. Nguyễn Hữu Trung  
> **Nhóm thực hiện:** Nhóm 5 sinh viên  
> **Đề tài số 86:** App nhật ký canh tác và nhắc lịch chăm sóc cây trồng tích hợp chatbot AI (Mã đề tài: `QL29-M`)  
> **Độ khó:** Khá (3 điểm) $\rightarrow$ **Điểm trần tối đa: 9.5 điểm**

---

## 📑 MỤC LỤC
1. [Tổng quan Đề tài #86 & Yêu cầu Kỹ thuật](#1-tổng-quan-đề-tài-86--yêu-cầu-kỹ-thuật)
2. [Cơ cấu Tổ chức & Phân vai 5 Thành viên](#2-cơ-cấu-tổ-chức--phân-vai-5-thành-viên)
3. [Quy chế & Tiêu chí Đánh giá (Rubric & Mốc điểm)](#3-quy-chế--tiêu-chí-đánh-giá-rubric--mốc-điểm)
4. [Lộ trình 8 Tuần & 6 Mốc Kiểm tra của Giảng viên (M1 - M6)](#4-lộ-trình-8-tuần--6-mốc-kiểm-tra-của-giảng-viên-m1---m6)
5. [Quy trình Scrum Chuẩn 2020 Áp dụng cho Dự án](#5-quy-trình-scrum-chuẩn-2020-áp-dụng-cho-dự-án)
6. [Thiết lập 3 Công cụ Bắt buộc: GitHub, Jira, MS Project](#6-thiết-lập-3-công-cụ-bắt-buộc-github-jira-ms-project)
7. [Danh mục & Hướng dẫn Thực hiện Toàn bộ Sản phẩm D01–D27 & S01–S09](#7-danh-mục--hướng-dẫn-thực-hiện-toàn-bộ-sản-phẩm-d01d27--s01s09)
8. [Kế hoạch Hành động Chi tiết Tuần 1 (Sprint 0 - Mốc M1)](#8-kế-hoạch-hành-động-chi-tiết-tuần-1-sprint-0---mốc-m1)
9. [Mẫu Hướng dẫn Soạn thảo Nhanh các Tài liệu Tuần 1 (D01, D02, D03, D14, D17, D24)](#9-mẫu-hướng-dẫn-soạn-thảo-nhanh-các-tài-liệu-tuần-1)

---

## 1. TỔNG QUAN ĐỀ TÀI #86 & YÊU CẦU KỸ THUẬT

### 1.1. Thông tin Đề tài
* **Tên đề tài:** App nhật ký canh tác và nhắc lịch chăm sóc cây trồng tích hợp chatbot AI
* **Lĩnh vực:** Nông nghiệp (Lĩnh vực 29)
* **Khách hàng mục tiêu / Đơn vị thực tế:** Hợp tác xã (HTX) nông nghiệp, hộ nông dân trồng cây ăn quả/rau màu, trang trại nông sản sạch.
* **Người dùng chính:**
  * **Nông dân:** Ghi nhật ký mùa vụ (chụp ảnh thực tế), nhận thông báo nhắc lịch bón phân/tưới tiêu, tra cứu sâu bệnh/kỹ thuật qua AI.
  * **Cán bộ kỹ thuật:** Sử dụng Web quản trị để giám sát tiến độ mùa vụ của nhiều hộ, phê duyệt lịch chăm sóc, cảnh báo rủi ro sâu bệnh vùng.

### 1.2. Yêu cầu Hệ thống Bắt buộc (Architecture & MVP)
1. **Mobile App:** Ứng dụng Android/iOS cho Nông dân (Công nghệ: Flutter). Hỗ trợ chụp ảnh thực địa kèm trích xuất thời gian/tọa độ, ghi nhật ký 1-chạm, hoãn lịch chăm sóc linh hoạt.
2. **Web Quản trị:** Cho cán bộ kỹ thuật và quản trị viên (Công nghệ: ReactJS). Quản lý danh mục giống cây, quy trình canh tác, danh sách hộ nông dân, dashboard thống kê.
3. **Back-end & REST API:** Kiến trúc API rõ ràng, có tài liệu Swagger / OpenAPI đầy đủ (Python FastAPI, deploy Cloud miễn phí Render.com).
4. **Cơ sở dữ liệu:** CSDL quan hệ chuẩn $\ge$ 8 bảng (PostgreSQL trên Supabase). Phải có sơ đồ ERD chi tiết.
5. **Chatbot AI (Kỹ sư Nông nghiệp Ảo - Bắt buộc):**
   * Sử dụng Google Gemini 1.5 Flash API kết hợp Semantic Cache. **Không tự huấn luyện (train) mô hình AI từ đầu.**
   * Nhiệm vụ: Trả lời hỏi đáp kỹ thuật canh tác, chẩn đoán triệu chứng sâu bệnh thông qua tài liệu khuyến nông đã nạp trước (tập trung 3 cây trồng Đông Nam Bộ: Bưởi Da Xanh, Sầu Riêng, Rau ăn lá VietGAP).
   * Giới hạn phạm vi: Chatbot có system prompt chặn không trả lời các chủ đề ngoài nông nghiệp/canh tác. Có ghi log hội thoại.
6. **Báo cáo & Thống kê:** Màn hình biểu đồ thống kê sản lượng/chi phí mùa vụ.
7. **Phân quyền người dùng:** Tối thiểu 3 vai trò rõ rệt: Admin hệ thống, Cán bộ kỹ thuật HTX, Hộ Nông dân.

### 1.3. Tính năng Mở rộng Tiềm năng (Đánh giá & Quyết định tại Sprint 3)
* **Cơ chế Hoãn/Lùi lịch canh tác linh hoạt:** Tự động dời lịch và tính lại chu kỳ khi gặp thời tiết xấu hoặc cây chưa ra đọt.
* **Bản đồ lưới giám sát trực quan (Grid Map):** Hiển thị trạng thái các thửa ruộng theo mã màu thời gian thực trên Web HTX.
* **Engine xuất báo cáo chuẩn hóa VietGAP:** Tự động kết xuất toàn bộ nhật ký và ảnh minh chứng thành file PDF/Excel đạt chuẩn lưu trữ.
*(Nhóm sẽ căn cứ theo tiến độ hoàn thành MVP tại đầu Sprint 3 để quyết định đưa vào triển khai, đảm bảo không rủi ro vỡ tiến độ).*

---

## 2. CƠ CẤU TỔ CHỨC & PHÂN VAI 4 THÀNH VIÊN

Nhóm gồm **4 thành viên** với cơ cấu gọn nhẹ: **1 PM kiêm PO + 2 Fullstack Developers + 1 QA/QC Tester**:

```
+-------------------------------------------------------------------------------+
|                            SCRUM TEAM (4 THÀNH VIÊN)                          |
+-------------------------------------------------------------------------------+
|  TV1: PM kiêm PO (Product Owner & Scrum Master)                               |
|  - Quản lý Phạm vi, Tiến độ, Chi phí, Tích hợp & Khảo sát HTX                 |
+-------------------------------------------------------------------------------+
|  TV2: Fullstack 1 (Lead Mobile & UI/UX Designer) - Developer                  |
|  - Thiết kế Figma, Lập trình Mobile App Flutter, Ghi nhật ký ảnh, Truyền thông|
+-------------------------------------------------------------------------------+
|  TV3: Fullstack 2 (Lead Backend, Web Admin & AI) - Developer                  |
|  - Database (ERD ≥ 8 bảng), REST API Swagger, Web ReactJS, LLM Chatbot AI     |
+-------------------------------------------------------------------------------+
|  TV4: QA/QC Tester & Release Manager - Developer                              |
|  - Kế hoạch Chất lượng, Bộ Test cases (≥ 40 test + 30 test AI), Sổ Rủi ro    |
+-------------------------------------------------------------------------------+
```

| TV | Chức danh | Vai trò Scrum | Phụ trách Kỹ thuật | Lĩnh vực QLDA chủ trì | Bộ hồ sơ D01–D27 phụ trách | Công cụ chính |
|:---:|---|---|---|---|---|---|
| **TV1** | **Project Manager (PM) kiêm Product Owner (PO)** | PO + Scrum Master | Quản lý Product Backlog, khảo sát nghiệp vụ HTX, viết SRS | **Bài 2:** Phạm vi<br>**Bài 3:** Thời gian<br>**Bài 4:** Chi phí<br>**Bài 9:** Tích hợp & Stakeholders | **D01, D02, D03, D04, D05, D06, D07, D08, D09, D10, D24, D25, D26, D27**<br>*(Sản phẩm: S01, S08, S09)* | Jira, MS Project (.mpp), Google Docs |
| **TV2** | **Fullstack 1 (Lead Mobile & UI/UX)** | Developer | Thiết kế Prototype Figma, lập trình Mobile App Flutter, xử lý Camera & Ghi nhật ký ảnh | **Bài 6:** Quản lý Nhân sự<br>**Bài 7:** Quản lý Truyền thông | **D14, D15, D16, D17, D18, D19**<br>*(Sản phẩm: S02, S04)* | Figma, Android Studio / VS Code, Zalo/Teams |
| **TV3** | **Fullstack 2 (Lead Backend, Web & AI)** | Developer | Thiết kế CSDL (ERD $\ge$ 8 bảng), viết API Swagger, lập trình Web Quản trị React, tích hợp Chatbot AI | **Bài 9:** Quản lý Mua sắm (LLM API, Cloud server, Domain) | **D23 (Make-or-Buy)**<br>*(Sản phẩm: S03, S04, S05, S07)* | VS Code, Postman, Swagger, Cloud |
| **TV4** | **QA/QC Tester & Release Lead** | Developer | Soạn kịch bản kiểm thử, test API, test Chatbot AI, làm slide & quay video demo | **Bài 5:** Quản lý Chất lượng<br>**Bài 8:** Quản lý Rủi ro | **D11, D12, D13, D20, D21, D22**<br>*(Sản phẩm: S06)* | Jira (Bugs), Postman, Excel |

> [!CAUTION]
> **Quy định bắt buộc về đóng góp cá nhân:**
> * Tất cả 4 thành viên **bắt buộc phải có commit mã nguồn trên GitHub** và có tasks được phân công / hoàn thành trên Jira.
> * Giảng viên sẽ kiểm tra trực tiếp lịch sử commit GitHub và Jira board để đối chiếu điểm "Làm việc theo nhóm" (20% tổng số điểm).

---

## 3. QUY CHẾ & TIÊU CHÍ ĐÁNH GIÁ (RUBRIC & MỐC ĐIỂM)

### 3.1. Cơ cấu Điểm Học phần
* **Điểm quá trình (Báo cáo Tuần 5 - Mốc M4):** Chiếm **15%** tổng điểm (Đánh giá chuẩn đầu ra CLO3).
* **Điểm thi Cuối kỳ (Bảo vệ Tuần 8 - Mốc M6):** Chiếm **50%** tổng điểm (Đánh giá chuẩn đầu ra CLO2 + CLO3).
* **Công thức chốt điểm:**  
  $$\text{Điểm Cuối Kỳ} = \min(\text{Điểm Tổng Hợp Rubric}, \text{Điểm Tối Đa Theo Độ Khó})$$
  *(Đề tài #86 độ khó Khá $\rightarrow$ Điểm tối đa có thể đạt là 9.5).*

### 3.2. Rubric Chấm Báo cáo Thuyết trình (M4 và M6)
1. **Nội dung trình bày (50%):** Đúng chuẩn lý thuyết QLDA (PMBOK/Scrum), số liệu logic, minh chứng đầy đủ, chạy demo trực tiếp mượt mà.
2. **Kỹ năng trình bày (10%):** Slide chuyên nghiệp, giọng nói rõ ràng, tự tin, quản lý thời gian tốt (time-box).
3. **Trả lời câu hỏi phản biện (20%):** Hiểu rõ bản chất vấn đề, trả lời tự tin, súc tích, đúng trọng tâm câu hỏi của Hội đồng/Giảng viên.
4. **Làm việc theo nhóm (20%):** Phân chia công việc rõ ràng, tất cả thành viên đều tham gia phát biểu và có minh chứng đóng góp code/tài liệu đồng đều trên Git/Jira.

### 3.3. Các Mức Xếp loại Hoàn thành Phần mềm
* **Mức Tốt (9.0 – 9.5 điểm):** Hoàn thành 100% MVP + $\ge 1$ tính năng mở rộng (Hoãn lịch linh hoạt / Grid Map / Xuất PDF VietGAP); Chatbot AI phản hồi chuẩn xác; Có xác nhận trải nghiệm từ đơn vị thực tế (HTX); Có CI/CD triển khai tự động.
* **Mức Khá (7.0 – 8.9 điểm):** Hoàn thiện 100% MVP; Demo chạy ổn định; Có tài liệu Swagger đầy đủ; Chatbot từ chối trả lời ngoài phạm vi nông nghiệp; UAT đạt yêu cầu.
* **Mức Trung bình (5.0 – 6.9 điểm):** Hoàn thành $\ge 70\%$ chức năng MVP; Có đủ Mobile, Web, Backend, Database; Chatbot chạy ở mức hỏi đáp đơn giản.
* **Mức Yếu (< 5.0 điểm):** Không demo được phần mềm, thiếu các thành phần cốt lõi hoặc không có minh chứng khảo sát thực tế.

---

## 4. LỘ TRÌNH 8 TUẦN & 6 MỐC KIỂM TRA CỦA GIẢNG VIÊN (M1 - M6)

```mermaid
flowchart TD
    W1["Tuần 1: Sprint 0 (Khởi động)"] -->|Mốc M1: Duyệt đề tài, công cụ| W2["Tuần 2-3: Sprint 1 (Khung hệ thống)"]
    W2 -->|Mốc M2: Duyệt Baseline MSP<br>Mốc M3: Demo v0.1 & EVM S1| W3["Tuần 4-5: Sprint 2 (Nghiệp vụ chính + AI)"]
    W3 -->|Mốc M4: Demo v0.2 & Báo cáo GK 15%| W4["Tuần 6-7: Sprint 3 (Hoàn thiện + UAT)"]
    W4 -->|Mốc M5: Demo v1.0-rc| W5["Tuần 8: Phát hành & Nghiệm thu"]
    W5 -->|Mốc M6: Demo v1.0 & Bảo vệ CK 50%| Done["Kết thúc Dự án"]
```

| Tuần | Sprint | Mục tiêu Sprint (Sprint Goal) | Sự kiện Scrum | Hồ sơ QLDA bàn giao | Mốc Đánh giá GV |
|:---:|:---:|---|---|---|:---:|
| **1** | **Sprint 0** | Khởi động dự án, chốt yêu cầu bài toán, cài đặt và tích hợp đầy đủ công cụ. | - Kick-off Meeting<br>- Product Backlog Refinement | **D01, D02, D03 (sơ bộ), D14, D17, D24** | **M1: Duyệt đề tài, tôn chỉ, kiểm tra GitHub/Jira/MSP** |
| **2** | **Sprint 1** *(Nửa 1)* | Dựng khung hệ thống (Architecture baseline), cơ sở dữ liệu, xác thực & CRUD danh mục lõi. | - Sprint Planning 1<br>- Daily Scrum ($\ge 3$ lần/tuần) | **D03 (hoàn chỉnh), D05, D06, D08, D09, D11, D20, D21, D23, D25** | **M2: Duyệt Kế hoạch Cơ sở, lưu Baseline trong MS Project** |
| **3** | **Sprint 1** *(Nửa 2)* | Hoàn thiện v0.1 (Đăng nhập, phân quyền, quản lý mùa vụ & thửa ruộng, API Swagger). | - Daily Scrum<br>- Sprint Review 1 (Demo)<br>- Retrospective 1 | **D04 (S1), D07 (S1), D10 (EVM S1), D12 (S1), D16 (Retro1), D18, D21, D26** | **M3: Demo Increment v0.1, kiểm tra Burndown Chart & EVM** |
| **4** | **Sprint 2** *(Nửa 1)* | Xây dựng chức năng nghiệp vụ trọng tâm (Lịch chăm sóc, nhật ký kèm ảnh, tích hợp Chatbot AI v1). | - Sprint Planning 2<br>- Daily Scrum | **D15, D18, D22 (Cây quyết định/EMV)** | *Giám sát tiến độ Sprint 2* |
| **5** | **Sprint 2** *(Nửa 2)* | Hoàn thiện v0.2, luồng nghiệp vụ khép kín từ Nông dân $\leftrightarrow$ Kỹ thuật viên, AI hỏi đáp. | - Daily Scrum<br>- Sprint Review 2<br>- Retrospective 2<br>- Họp CCB | **D04 (S2), D07 (S2), D10 (EVM S2), D12 (S2), D16, D18, D21, D26 (Change Log)** | **M4: Demo v0.2 + Báo cáo Thuyết trình Giữa kỳ (15% Điểm)** |
| **6** | **Sprint 3** *(Nửa 1)* | Thử nghiệm thực tế tại đơn vị (UAT), đánh giá bổ sung tính năng mở rộng (nếu đủ điều kiện), báo cáo thống kê. | - Sprint Planning 3<br>- Daily Scrum | **D13 (Pareto + Ishikawa), D18** | *Giám sát thử nghiệm UAT* |
| **7** | **Sprint 3** *(Nửa 2)* | Đóng toàn bộ bugs, tối ưu hiệu năng và trải nghiệm người dùng, hoàn thiện bản Release Candidate (v1.0-rc). | - Daily Scrum<br>- Sprint Review 3<br>- Retrospective 3 | **D04 (S3), D07 (S3), D10 (S3), D12 (Full), D16, D21 (Đóng rủi ro), D27** | **M5: Nghiệm thu Demo v1.0-rc trước khi phát hành** |
| **8** | **Release** | Triển khai chính thức v1.0, bàn giao cho đơn vị nông nghiệp, đóng dự án và bảo vệ đồ án. | - Họp Tổng kết Dự án<br>- Bảo vệ trước Hội đồng | **D19 (Bài học KN), D27 (Biên bản bàn giao), S06, S08, S09; Trọn bộ D01-D27 & S01-S09** | **M6: Demo Hoàn thiện + Báo cáo Bảo vệ Cuối kỳ (50% Điểm)** |

---

## 5. QUY TRÌNH SCRUM CHUẨN 2020 ÁP DỤNG CHO DỰ ÁN

Môn học vận hành theo đúng **Scrum Guide 2020**, bao gồm 3 Vai trò, 5 Sự kiện và 3 Tạo tác:

### 5.1. Ba Tạo tác & Cam kết Tương ứng (Artifacts & Commitments)
1. **Product Backlog** $\rightarrow$ Cam kết: **Product Goal (Mục tiêu sản phẩm)**
   * Được quản lý tập trung trên Jira bởi TV1 (PO).
   * Mục tiêu sản phẩm: Hệ sinh thái quản lý mùa vụ thông minh tích hợp trợ lý ảo phục vụ nông nghiệp chính xác.
2. **Sprint Backlog** $\rightarrow$ Cam kết: **Sprint Goal (Mục tiêu Sprint)**
   * Được lựa chọn trong buổi Sprint Planning, đại diện cho những việc cần làm để đạt được Sprint Goal.
   * Theo dõi qua Scrum Board và Burndown Chart (D07) bởi TV2 (Scrum Master).
3. **Increment** $\rightarrow$ Cam kết: **Definition of Done (Định nghĩa Hoàn thành - DoD)**
   * Là phần mềm hoạt động được, kiểm thử đạt chuẩn và sẵn sàng demo.
   * Các phiên bản gắn Tag trên Git: `v0.1` (Cuối S1), `v0.2` (Cuối S2), `v1.0-rc` (Cuối S3), `v1.0` (Tuần 8).

### 5.2. Năm Sự kiện Scrum (Events Time-box)
* **Sprint (2 tuần/sprint):** Sprint 0 kéo dài 1 tuần; Sprint 1, 2, 3 mỗi sprint kéo dài 2 tuần; Tuần 8 dành cho release và nghiệm thu.
* **Sprint Planning (1.5 - 2 giờ):** Xác định *Tại sao Sprint này có giá trị (Sprint Goal)*, *Những gì có thể làm xong*, và *Làm thế nào để hoàn thành công việc*.
* **Daily Scrum (15 phút, $\ge 3$ lần/tuần):** Trả lời 3 câu hỏi cốt lõi: Hôm qua tôi làm gì? Hôm nay tôi sẽ làm gì? Có khó khăn/trở ngại nào cản trở không? (Ghi chép vào D18).
* **Sprint Review (45 - 60 phút):** Nhóm demo trực tiếp Increment trên môi trường chạy thật cho Giảng viên. Giảng viên nghiệm thu và góp ý điều chỉnh Product Backlog. Lập biên bản D04.
* **Sprint Retrospective (45 phút):** Diễn ra ngay sau Review. Đánh giá về con người, quy trình, công cụ, tìm ra ít nhất 1 điểm cải tiến cụ thể cho sprint tiếp theo. Lập biên bản D16.

---

## 6. THIẾT LẬP 3 CÔNG CỤ BẮT BUỘC: GITHUB, JIRA, MS PROJECT

> [!IMPORTANT]
> **Tính Nhất quán Dữ liệu (Tam giác Đồng bộ):**  
> Dữ liệu giữa **Jira (User Story/Tasks)** $\leftrightarrow$ **MS Project (WBS, % hoàn thành, Baseline)** $\leftrightarrow$ **GitHub (Commits, Pull Requests)** $\leftrightarrow$ **EVM D10 (PV, EV, AC)** phải khớp nhau 100%.

### 6.1. GitHub Setup
1. Tạo Repo: Để chế độ **Private**, đặt tên theo cú pháp: `QLDACNTT_Nhom05_DeTai86`.
2. Mời Giảng viên ThS. Nguyễn Hữu Trung và 4 thành viên còn lại vào Repo.
3. Quy tắc phân nhánh (Git Flow):
   * `main`: Nhánh ổn định, chỉ merge từ `develop` qua Pull Request khi kết thúc Sprint (kèm tag release `v0.1`, `v0.2`,...).
   * `develop`: Nhánh tích hợp chính trong Sprint.
   * `feature/<ma-issue>-ten-chuc-nang`: Nhánh làm việc của từng thành viên (Ví dụ: `feature/QL-14-api-lich-bon-phan`).
4. Quy ước Commit & PR:
   * Mọi commit phải có tiền tố mã Jira: `[QL-14] Them API lay danh sach lich bon phan`.
   * Mọi Pull Request phải có ít nhất 1 thành viên review và approve trước khi merge.
5. `README.md` tại thư mục gốc: Mô tả đề tài, danh sách thành viên, công nghệ sử dụng và hướng dẫn chi tiết cách clone, cài đặt môi trường và chạy ứng dụng.

### 6.2. Jira Software Setup (Scrum Board)
1. Tạo project loại **Scrum** (Software Development), đặt Key (Ví dụ: `QL`).
2. Mời Giảng viên và toàn bộ 5 thành viên tham gia.
3. Cấu trúc Epic theo các cụm chức năng MVP:
   * `EPIC-01: Quản lý Tài khoản & Phân quyền`
   * `EPIC-02: Quản lý Thửa ruộng & Giống cây`
   * `EPIC-03: Lập kế hoạch & Nhắc lịch chăm sóc`
   * `EPIC-04: Nhật ký canh tác (Hình ảnh & Ghi nhanh 1-chạm)`
   * `EPIC-05: Web Portal cho Cán bộ Kỹ thuật`
   * `EPIC-06: Trợ lý AI Kỹ sư Nông nghiệp`
   * `EPIC-07: Mở rộng Tiềm năng (Đánh giá & Quyết định tại Sprint 3)`
4. Tạo $\ge 25$ User Stories chuẩn cấu trúc:  
   * *"Là [Người dùng], tôi muốn [Hành động] để [Lợi ích]"*.
   * Phải có **Acceptance Criteria (AC)** rõ ràng.
   * Ước lượng **Story Point** (theo dãy Fibonacci: 1, 2, 3, 5, 8).
5. Kết nối GitHub với Jira (Jira GitHub Integration) để tự động chuyển trạng thái issue khi có commit/PR.

### 6.3. Microsoft Project Setup (.mpp)
1. Xây dựng WBS 3 - 4 cấp độ, hoàn toàn đồng bộ với WBS trong tài liệu D03.
2. Nhập đầy đủ Task, thời lượng (Duration), mối quan hệ trước sau (Predecessors: FS, SS) để xác định **Đường găng (Critical Path)**.
3. Thiết lập **Resource Sheet**: Nhập tên 5 thành viên, gán chi phí/giờ (Std Rate) để tính toán ngân sách.
4. Gán tài nguyên cho từng task. Kiểm tra biểu đồ sử dụng tài nguyên (Resource Usage) để tránh quá tải (Overallocated).
5. **Lưu Baseline (Cơ sở dự án) tại mốc M2 (Tuần 2).** Tuyệt đối không thay đổi Baseline gốc trừ khi có phê duyệt từ CCB (Change Control Board).
6. Cuối mỗi sprint, cập nhật `% Complete` và `Actual Cost` để tự động tính bảng Earned Value (BCWS, BCWP, ACWP, SV, CV, SPI, CPI).

---

## 7. DANH MỤC & HƯỚNG DẪN THỰC HIỆN TOÀN BỘ SẢN PHẨM D01–D27 & S01–S09

### 7.1. Danh mục Hồ sơ Quản lý Dự án (D01 – D27)

```
DANH MỤC HỒ SƠ QUẢN LÝ DỰ ÁN (D01 - D27)
├── KHỞI ĐỘNG & PHẠM VI (Bài 2 & Bài 9)
│   ├── D01: Tôn chỉ dự án (Project Charter) & SOW (Tuần 1)
│   ├── D02: Bản phát biểu phạm vi (Scope Statement) (Tuần 1)
│   ├── D03: Cấu trúc phân rã công việc (WBS) & Product Backlog (Tuần 1-2)
│   ├── D04: Biên bản nghiệm thu phạm vi (Scope Validation) (Tuần 3, 5, 7)
│   └── D24: Sổ đăng ký & Ma trận phân tích Stakeholders (Tuần 1)
├── TIẾN ĐỘ & THỜI GIAN (Bài 3)
│   ├── D05: Sơ đồ mạng AON, phân tích PERT (a-m-b) & Đường găng (Tuần 2)
│   ├── D06: Biểu đồ Gantt & Kế hoạch phát hành các phiên bản (Tuần 2)
│   └── D07: Sprint Backlog, Biểu đồ Burndown, Velocity & Phân tích trễ (Tuần 3, 5, 7)
├── CHI PHÍ & TÀI CHÍNH (Bài 4)
│   ├── D08: Ước lượng chi phí dưới lên (Bottom-up) & Cost Baseline (Tuần 2)
│   ├── D09: Phân tích hiệu quả đầu tư (NPV, ROI, Thời gian hoàn vốn) (Tuần 2)
│   └── D10: Báo cáo Quản lý giá trị thu được (EVM: PV, EV, AC, SPI, CPI) (Tuần 3, 5, 7)
├── CHẤT LƯỢNG DỰ ÁN (Bài 5)
│   ├── D11: Kế hoạch quản lý chất lượng (ISO 25010, DoD, Coding Convention) (Tuần 2)
│   ├── D12: Bộ hồ sơ kiểm thử (Test cases ≥ 40, Test Chatbot ≥ 30, Báo cáo UAT) (Tuần 3-7)
│   └── D13: Phân tích nguyên nhân lỗi (Biểu đồ Pareto, Xương cá Ishikawa, PDCA) (Tuần 6)
├── NHÂN SỰ & TRUYỀN THÔNG (Bài 6 & Bài 7)
│   ├── D14: Sơ đồ tổ chức, Ma trận RACI & Ma trận kỹ năng nhóm (Tuần 1)
│   ├── D15: Lịch tài nguyên, biểu đồ tải & Kế hoạch cân đối tài nguyên (Tuần 4)
│   ├── D16: Biên bản Retrospective & Phiếu đánh giá chéo thành viên (Tuần 3, 5, 7)
│   ├── D17: Kế hoạch quản lý truyền thông (Ma trận liên lạc, kênh n(n-1)/2) (Tuần 1)
│   ├── D18: Bộ biên bản họp Daily/Sprint & Báo cáo tiến độ hàng tuần (Tuần 2-7)
│   └── D19: Báo cáo tổng kết dự án & Hồ sơ Bài học kinh nghiệm (Tuần 8)
├── RỦI RO DỰ ÁN (Bài 8)
│   ├── D20: Kế hoạch quản lý rủi ro & Cấu trúc phân rã rủi ro (RBS) (Tuần 2)
│   ├── D21: Sổ theo dõi rủi ro (Risk Register ≥ 12 rủi ro + Ma trận PxI) (Tuần 2, 3, 5, 7)
│   └── D22: Phân tích định lượng rủi ro (Cây quyết định EMV / Monte Carlo) (Tuần 4)
└── MUA SẮM & TÍCH HỢP (Bài 9)
    ├── D23: Kế hoạch mua sắm & Phân tích Tự làm hay Mua (Make-or-Buy LLM API) (Tuần 2-3)
    ├── D25: Kế hoạch quản lý dự án tích hợp (Project Management Plan) (Tuần 2)
    ├── D26: Quy trình kiểm soát thay đổi (Biên bản họp CCB, Change Log) (Tuần 3-7)
    └── D27: Kế hoạch triển khai, Tài liệu bàn giao & Nghiệm thu kết thúc (Tuần 7-8)
```

### 7.2. Danh mục Sản phẩm Phần mềm (S01 – S09)
* **S01 – Bản đặc tả yêu cầu phần mềm (SRS):** Tổng hợp Use case, User Story, luồng nghiệp vụ nông nghiệp.
* **S02 – Bản thiết kế Prototype Figma:** Thiết kế giao diện Mobile (Nông dân) và Web (Cán bộ kỹ thuật).
* **S03 – Tài liệu kiến trúc & CSDL:** Sơ đồ kiến trúc tổng thể, ERD chuẩn $\ge$ 8 bảng, Swagger/OpenAPI UI.
* **S04 – Mã nguồn dự án (GitHub):** Repo chuẩn, commit đều đặn cả 5 người, tuân thủ Clean Code.
* **S05 – Bản dựng sản phẩm (Executable Demo):** File cài đặt Mobile APK + Đường link Web Quản trị đã deploy trên Cloud (Vercel/Render/Railway) chạy dữ liệu thật.
* **S06 – Video Demo & Slide Báo cáo:** Video dài 5 - 7 phút quay trọn vẹn luồng nghiệp vụ và slide bảo vệ.
* **S07 – Gói tích hợp Chatbot AI:** File cấu hình Prompt kỹ sư nông nghiệp, tập tài liệu tri thức (Knowledge Base) và script kiểm thử 30 câu hỏi chuyên môn.
* **S08 – Gói minh chứng công cụ:** File Microsoft Project (`.mpp`), link Jira Board hoạt động, link GitHub.
* **S09 – Bộ minh chứng thực tế:** Biên bản khảo sát nhu cầu ban đầu (Tuần 1) và Phiếu xác nhận đánh giá thử nghiệm UAT có đóng dấu/chữ ký từ Hợp tác xã/Nông hộ (Tuần 7-8).

---

## 8. KẾ HOẠCH HÀNH ĐỘNG CHI TIẾT TUẦN 1 (SPRINT 0 - MỐC M1)

> [!NOTE]
> Mục tiêu tuần 1 là đạt **Mốc M1**: Hoàn thiện bộ khung pháp lý, phạm vi và công cụ để Giảng viên phê duyệt cho phép bắt đầu lập trình vào Tuần 2.

### Checklist Công việc Tuần 1

```markdown
- [ ] 1. Khảo sát thực tế:
      - [ ] Liên hệ 1 HTX / Hộ nông dân trồng rau hoặc cây ăn quả.
      - [ ] Soạn 5-7 câu hỏi phỏng vấn về cách họ ghi chép mùa vụ và quản lý phân/thuốc hiện nay.
      - [ ] Lập Biên bản khảo sát thực tế (lưu làm bằng chứng cho S09).

- [ ] 2. Thiết lập Công cụ (Chủ trì: TV4 + TV2):
      - [ ] Khởi tạo Repo GitHub Private `QLDACNTT_Nhom05_DeTai86`.
      - [ ] Tạo nhánh `develop`, `main` và phân quyền bảo vệ nhánh.
      - [ ] Mời Giảng viên ThS. Nguyễn Hữu Trung vào GitHub và Jira.
      - [ ] Tạo Jira Project (Scrum), cấu hình 7 Epics và nhập 25 User Stories sơ bộ.
      - [ ] Tạo file MS Project `QLDA_Nhom05.mpp`, nhập khung WBS và Resource Sheet.

- [ ] 3. Soạn thảo Hồ sơ Bắt buộc Tuần 1:
      - [ ] D01: SOW & Tôn chỉ dự án (TV1 + TV2).
      - [ ] D02: Bản phát biểu phạm vi - Scope Statement (TV1).
      - [ ] D03: Khung WBS 3 cấp độ (TV1).
      - [ ] D14: Cơ cấu tổ chức, ma trận RACI và bảng kỹ năng 5 bạn (TV3).
      - [ ] D17: Kế hoạch truyền thông, lịch họp Daily Scrum (TV3).
      - [ ] D24: Sổ đăng ký & Phân tích Stakeholders (TV1).

- [ ] 4. Tổ chức Sự kiện Scrum Tuần 1:
      - [ ] Họp Kick-off Meeting nhóm: Phân vai chính thức, chốt tech stack (Flutter + React + FastAPI + Postgres).
      - [ ] Lập Biên bản cuộc họp Kick-off (D18 - Báo cáo tuần 1).
      - [ ] Nộp hồ sơ và link công cụ cho Giảng viên duyệt Mốc M1.
```

---

## 9. MẪU HƯỚNG DẪN SOẠN THẢO NHANH CÁC TÀI LIỆU TUẦN 1

Dưới đây là khung nội dung đã được cá nhân hóa sát sườn cho Đề tài #86 để nhóm bạn có thể điền thông tin và hoàn thành ngay:

### 9.1. Mẫu D01: Tôn chỉ Dự án (Project Charter)
* **Tên dự án:** Hệ thống Quản lý Nhật ký Canh tác Thông minh Tích hợp Trợ lý AI Kỹ sư Nông nghiệp (AgriLog AI).
* **Mục tiêu dự án:**
  * Xây dựng Mobile App giúp bà con nông dân ghi nhật ký canh tác nhanh dưới 1 phút (kèm ảnh) và nhận thông báo nhắc lịch bón phân, phun thuốc chính xác 100%.
  * Cung cấp Web Portal cho cán bộ kỹ thuật HTX theo dõi tập trung diện tích canh tác của tối thiểu 20 hộ nông dân.
  * Tích hợp Chatbot AI giải đáp kỹ thuật canh tác tức thời với độ chính xác theo tài liệu khuyến nông đạt $\ge 85\%$.
* **Thời gian thực hiện:** 8 tuần (Từ Tuần 1 đến Tuần 8).
* **Ngân sách ước tính sơ bộ:** Chi phí hạ tầng và API khoảng 1.000.000 – 1.500.000 VNĐ (Chủ yếu chi phí LLM Token và Domain/Cloud).
* **Các bên liên quan chính:** Giảng viên hướng dẫn (ThS. Nguyễn Hữu Trung), Ban chủ nhiệm HTX Nông nghiệp đối tác, Nhóm dự án 5 thành viên.

### 9.2. Mẫu D02: Bản Phát biểu Phạm vi (Scope Statement)
* **Trong phạm vi (In-Scope):**
  * Quản lý thông tin thửa ruộng, lô đất, giống cây trồng (tập trung 3 cây Đông Nam Bộ: Bưởi Da Xanh, Sầu Riêng, Rau ăn lá VietGAP).
  * Tự động sinh lịch chăm sóc mẫu theo quy trình chuẩn và gửi Push Notification nhắc nhở.
  * Cơ chế hoãn/lùi lịch canh tác linh hoạt (Dynamic Rescheduling) theo thời tiết và thể trạng cây.
  * Chụp ảnh và ghi chép nhật ký canh tác thời gian thực kèm metadata GPS/thời gian.
  * Tự động tính thời gian cách ly (PHI) và khóa an toàn thu hoạch khi xịt thuốc BVTV.
  * Quản lý hạch toán thu chi đầu vào (tiền giống, phân, thuốc, công cày).
  * Web quản trị cho cán bộ kỹ thuật: duyệt kế hoạch, xem báo cáo nhật ký, cảnh báo dịch hại diện rộng.
  * Chatbot AI tư vấn kỹ thuật nông nghiệp bằng tiếng Việt (Gemini 1.5 Flash API + Cache).
  * Tính năng mở rộng tiềm năng (Đánh giá tại Sprint 3): Bản đồ lưới giám sát thửa ruộng (Grid Map), xuất sổ nhật ký điện tử chuẩn VietGAP.
* **Ngoài phạm vi (Out-of-Scope):**
  * Không bao gồm sàn thương mại điện tử mua bán nông sản.
  * Không phát triển thiết bị phần cứng cảm biến IoT cắm đất hay trạm thời tiết vật lý (100% thuần phần mềm).
  * Không hỗ trợ thanh toán ví điện tử trực tuyến phức tạp trong phiên bản này.
  * Không tự huấn luyện (train) mô hình AI từ đầu.

### 9.3. Mẫu D03: Cấu trúc Phân rã Công việc (WBS Cấp 1 & Cấp 2)
```
1. DỰ ÁN QUẢN LÝ CANH TÁC NÔNG NGHIỆP (AGRILOG AI)
   ├── 1.1. Quản lý Dự án (Project Management)
   │    ├── 1.1.1. Khởi động & Lập kế hoạch (Charter, Scope, WBS, Schedule, Cost)
   │    ├── 1.1.2. Giám sát & Điều khiển (Daily Scrum, EVM, Quản lý Rủi ro)
   │    └── 1.1.3. Đóng dự án & Nghiệm thu bàn giao
   ├── 1.2. Phân tích Yêu cầu & Thiết kế (Requirements & Design)
   │    ├── 1.2.1. Khảo sát thực tế HTX nông nghiệp
   │    ├── 1.2.2. Đặc tả User Stories & Luồng nghiệp vụ
   │    ├── 1.2.3. Thiết kế Prototype UI/UX Mobile & Web trên Figma
   │    └── 1.2.4. Thiết kế Kiến trúc hệ thống & CSDL (ERD ≥ 8 bảng)
   ├── 1.3. Phát triển Phần mềm (Development)
   │    ├── 1.3.1. Xây dựng Back-end API & Swagger Documentation
   │    ├── 1.3.2. Xây dựng Mobile App (Nông dân) & Ghi nhật ký ảnh 1-chạm
   │    ├── 1.3.3. Xây dựng Web Portal (Cán bộ kỹ thuật) & Dashboard Thống kê
   │    └── 1.3.4. Tích hợp Chatbot AI (Prompt Engineering & Gemini API)
   ├── 1.4. Đảm bảo Chất lượng & Kiểm thử (QA & Testing)
   │    ├── 1.4.1. Lập Kế hoạch kiểm thử & Thiết kế Bộ Test Case
   │    ├── 1.4.2. Kiểm thử Tích hợp & Kiểm thử Chatbot AI
   │    └── 1.4.3. Tổ chức Thử nghiệm Người dùng thực tế (UAT) tại HTX
   └── 1.5. Triển khai & Chuyển giao (Deployment & Handover)
        ├── 1.5.1. Triển khai Back-end/Web lên Cloud Server & Xuất file APK
        ├── 1.5.2. Biên soạn Tài liệu hướng dẫn sử dụng cho Nông dân
        └── 1.5.3. Quay Video Demo sản phẩm & Chuẩn bị Báo cáo Bảo vệ
```

### 9.4. Mẫu D14: Ma trận RACI cho Nhóm 4 Thành viên
*(**R** = Responsible - Người trực tiếp làm; **A** = Accountable - Người chịu trách nhiệm chính; **C** = Consulted - Người được tham vấn; **I** = Informed - Người được thông báo).*

| Gói công việc chính | TV1 (PM kiêm PO) | TV2 (Fullstack 1 - Mobile) | TV3 (Fullstack 2 - Backend/AI) | TV4 (QC Lead) |
|---|:---:|:---:|:---:|:---:|
| Thu thập yêu cầu & Khảo sát HTX (S01, S09) | **A / R** | C | C | I |
| Lập kế hoạch Tiến độ & Baseline (MSP) | **A / R** | I | I | I |
| Thiết kế Prototype Figma (Mobile & Web) | C | **A / R** | C | I |
| Xây dựng CSDL & Back-end Swagger API | I | C | **A / R** | C |
| Lập trình Mobile App & Ghi nhật ký ảnh | I | **A / R** | C | I |
| Lập trình Web Admin & Dashboard | I | I | **A / R** | I |
| Tích hợp Chatbot AI (Gemini API & Cache) | C | I | **A / R** | C |
| Thiết kế Test Case & Thực hiện Kiểm thử (D12) | I | I | I | **A / R** |
| Tổ chức UAT tại HTX & Lấy phiếu xác nhận | **A / R** | I | I | C |
| Soạn thảo Báo cáo EVM & Chi phí (D08, D10) | **A / R** | I | I | I |
| Quản lý Sổ Rủi ro (D21) | C | I | I | **A / R** |
| Kế hoạch Truyền thông & Báo cáo tuần (D17, D18) | I | **A / R** | I | I |

### 9.5. Mẫu D17: Kế hoạch Quản lý Truyền thông
* **Công thức số lượng kênh giao tiếp trong nhóm 4 người:**  
  $$N_{\text{channels}} = \frac{n(n - 1)}{2} = \frac{4(4 - 1)}{2} = 6 \text{ kênh liên lạc trực tiếp}.$$
* **Quy chế kênh truyền thông:**
  * **Zalo nhóm:** Dành cho thông báo khẩn cấp, nhắc nhở lịch họp hàng ngày.
  * **GitHub Issues & PRs:** Trao đổi về code, fix bug, review mã nguồn.
  * **Jira Comments:** Thảo luận chi tiết về phạm vi của từng User Story/Task.
  * **Google Drive:** Lưu trữ tập trung các phiên bản tài liệu D01–D27 và biên bản họp.
  * **Họp Daily Scrum:** Họp trực tiếp 15 phút vào 21h00 các ngày Thứ 2, Thứ 4, Thứ 6 qua Google Meet/Discord.

### 9.6. Mẫu D24: Sổ Đăng ký Stakeholder & Lưới Quyền lực – Mức độ Quan tâm
* **Giảng viên ThS. Nguyễn Hữu Trung:** Quyền lực CAO – Mức độ quan tâm CAO $\rightarrow$ *Chiến lược: Quản lý chặt chẽ (Manage Closely)*. Báo cáo tiến độ hàng tuần, demo đúng hẹn các mốc M1–M6.
* **Chủ nhiệm HTX / Đại diện Hộ nông dân:** Quyền lực THẤP đến TRUNG BÌNH – Mức độ quan tâm CAO $\rightarrow$ *Chiến lược: Luôn thông báo đầy đủ (Keep Informed)*. Lấy ý kiến khi thiết kế giao diện và mời tham gia thử nghiệm UAT.
* **Nhóm Sinh viên Thực hiện:** Quyền lực CAO – Mức độ quan tâm CAO $\rightarrow$ *Chiến lược: Đồng hành & Phối hợp liên tục*.

---

## 📌 BƯỚC TIẾP THEO CHO NHÓM
1. Mở file [huong-dan-mon-hoc.md](file:///C:/Users/antha/.gemini/antigravity/brain/317acddf-ec3f-41a3-b366-e08d7cdd16c9/huong-dan-mon-hoc.md) để tra cứu bất cứ lúc nào trong suốt 8 tuần.
2. Bạn hãy phân công cụ thể 5 thành viên nhóm mình tương ứng với TV1, TV2, TV3, TV4, TV5.
3. Nếu cần tạo file mẫu chi tiết (.docx hoặc markdown) cho bất kỳ tài liệu cụ thể nào của Tuần 1 (như **D01 Tôn chỉ dự án** hoặc **D03 Product Backlog $\ge$ 25 User Stories**), hãy báo tôi để tôi viết sẵn nội dung chuẩn chỉ cho đề tài này!
