# 🏃 CẨM NANG WORKFLOW SCRUM 2020 – ÁP DỤNG THỰC TẾ CHO DỰ ÁN QLDA CNTT

> **Tài liệu tham khảo nội bộ:** Nhóm 5 – Đề tài #86 (QL29-M)  
> **Dựa trên:** Scrum Guide 2020 & Đề cương môn Quản lý Dự án CNTT (ThS. Nguyễn Hữu Trung)

---

## 📑 MỤC LỤC
1. [Bản chất Cốt lõi của Scrum: Mô hình Vòng lặp (Feedback Loop)](#1-bản-chất-cốt-lõi-của-scrum-mô-hình-vòng-lặp-feedback-loop)
2. [Ba Vai trò trong Scrum (Scrum Team) & Trách nhiệm 5 Thành viên](#2-ba-vai-trò-trong-scrum-scrum-team--trách-nhiệm-5-thành-viên)
3. [Ba Tạo tác (Artifacts) & Ba Cam kết (Commitments)](#3-ba-tạo-tác-artifacts--ba-cam-kết-commitments)
4. [Vòng đời Chi tiết 1 Sprint (Áp dụng Sprint 2 tuần)](#4-vòng-đời-chi-tiết-1-sprint-áp-dụng-sprint-2-tuần)
5. [Quy trình Chi tiết Từng Sự kiện (Time-box, Cách họp & Đầu ra)](#5-quy-trình-chi-tiết-từng-sự-kiện-time-box-cách-họp--đầu-ra)
6. [Mối Liên kết Giữa Sự kiện Scrum và Bộ Hồ sơ QLDA (D01–D27)](#6-mối-liên-kết-giữa-sự-kiện-scrum-và-bộ-hồ-sơ-qlda-d01d27)
7. [Checklist Thực hành Hàng ngày & Hàng tuần cho Nhóm](#7-checklist-thực-hành-hàng-ngày--hàng-tuần-cho-nhóm)

---

## 1. BẢN CHẤT CỐT LÕI CỦA SCRUM: MÔ HÌNH VÒNG LẶP (FEEDBACK LOOP)

Trong quản lý dự án truyền thống (**Waterfall - Thác nước**), nhóm làm tuần tự: *Khảo sát $\rightarrow$ Thiết kế $\rightarrow$ Code $\rightarrow$ Test $\rightarrow$ Bàn giao*. Nhược điểm chí mạng là đến tận cuối kỳ mới có sản phẩm demo, nếu hiểu sai ý Giảng viên/Khách hàng từ đầu thì gần như không kịp sửa và nguy cơ rớt môn rất cao.

**Scrum (Khung phát triển linh hoạt - Agile Framework)** giải quyết vấn đề này bằng cách:
* Chia dự án 8 tuần thành **3 Sprint chính** (mỗi Sprint kéo dài đúng **2 tuần**), cộng thêm Sprint 0 (khởi động) và Tuần 8 (bàn giao).
* Cuối mỗi Sprint, nhóm bắt buộc phải tạo ra một **Increment (Phần mềm chạy thật được)**.
* Đem phần mềm chạy được này cho Giảng viên xem trực tiếp (**Sprint Review**) để nhận góp ý và điều chỉnh ngay lập tức cho Sprint tiếp theo.

```
+-----------------------------------------------------------------------------------+
|                            VÒNG LẶP SCRUM TRONG DỰ ÁN                             |
+-----------------------------------------------------------------------------------+
|                                                                                   |
|  [Product Backlog] (Danh sách tất cả tính năng dự án do PO quản lý trên Jira)      |
|         │                                                                         |
|         ▼  (1. Sprint Planning: 1.5 - 2h đầu Sprint)                              |
|  [Sprint Backlog] (Các tính năng chọn làm trong 2 tuần + Sprint Goal)             |
|         │                                                                         |
|         ▼  (2. Trong Sprint 2 tuần: Code, Test, Design)                           |
|    ┌────────────────────────────────────────────────────────┐                     |
|    │  Daily Scrum: Họp nhanh 15 phút (≥ 3 lần/tuần)         │                     |
|    │  - Hôm qua làm gì? - Hôm nay làm gì? - Gặp vướng gì?   │                     |
|    └────────────────────────────────────────────────────────┘                     |
|         │                                                                         |
|         ▼  (3. Sprint Review: Cuối tuần 2 của Sprint)                             |
|  [Demo Phần mềm chạy thật cho Giảng viên] ──► Nghiệm thu Increment / Góp ý       |
|         │                                                                         |
|         ▼  (4. Sprint Retrospective: Ngay sau Review)                             |
|  [Họp Cải tiến Nội bộ 5 thành viên] ────────► Rút kinh nghiệm, cải tiến Sprint sau|
|                                                                                   |
+-----------------------------------------------------------------------------------+
```

---

## 2. BA VAI TRÒ TRONG SCRUM (SCRUM TEAM) & TRÁCH NHIỆM 5 THÀNH VIÊN

Trong Scrum 2020, Scrum Team là một khối thống nhất, không phân chia thứ bậc "sếp - lính" mà cùng chịu trách nhiệm về toàn bộ sản phẩm:

### 2.1. Product Owner (PO) – Do bạn TV1 phụ trách
* **Nhiệm vụ:** Người đại diện cho giá trị của sản phẩm. PO chịu trách nhiệm trả lời câu hỏi: **"LÀM CÁI GÌ ĐỂ MANG LẠI GIÁ TRỊ NHẤT?"**
* **Trách nhiệm cụ thể:**
  * Tiếp xúc với Hợp tác xã / Nông hộ thực tế để lấy yêu cầu bài toán.
  * Xây dựng và liên tục cập nhật **Product Backlog** trên Jira.
  * Viết **User Stories** kèm theo tiêu chí nghiệm thu rõ ràng (**Acceptance Criteria - AC**).
  * Quyết định thứ tự ưu tiên của các tính năng (tính năng nào làm trước ở Sprint 1, tính năng nào làm sau ở Sprint 2, 3).
  * Nghiệm thu xem các tính năng do Developers làm ra có đạt yêu cầu hay không.

### 2.2. Scrum Master (SM) – Do bạn TV2 phụ trách
* **Nhiệm vụ:** Người dẫn đường về quy trình ("Servant Leader"). SM chịu trách nhiệm trả lời câu hỏi: **"LÀM SAO ĐỂ CẢ NHÓM LÀM VIỆC THEO ĐÚNG QUY TRÌNH SCRUM VÀ ĐẠT HIỆU SUẤT CAO NHẤT?"**
* **Trách nhiệm cụ thể:**
  * Điều phối các sự kiện Scrum: Sprint Planning, Daily Scrum, Sprint Review, Sprint Retrospective.
  * Giúp nhóm loại bỏ các rào cản, khó khăn cản trở tiến độ (*impediments*).
  * Quản lý tiến độ trên **Microsoft Project (.mpp)**, theo dõi đường găng (Critical Path) và chỉ số EVM (D10).
  * Giám sát biểu đồ **Burndown Chart** trên Jira để cảnh báo nhóm nếu có nguy cơ trễ hạn.

### 2.3. Developers (Các nhà phát triển) – Gồm TV3, TV4, TV5 (và TV1, TV2 khi tham gia kỹ thuật)
* **Nhiệm vụ:** Những người trực tiếp bắt tay vào làm việc để biến User Story thành phần mềm chạy được (**Increment**).
* **Trách nhiệm cụ thể:**
  * **TV3 (UI/UX Designer):** Thiết kế Prototype Figma, quản trị kênh truyền thông và biên bản họp.
  * **TV4 (Tech Lead):** Thiết kế CSDL (ERD $\ge$ 8 bảng), viết Back-end API (Swagger), tích hợp Chatbot AI và quản trị GitHub.
  * **TV5 (QA/QC Tester):** Viết bộ Test Cases ($\ge$ 40 test cases), test Chatbot AI ($\ge$ 30 câu hỏi), quản lý Sổ theo dõi Rủi ro (D21).
  * **Cam kết:** Bắt buộc tuân thủ **Định nghĩa Hoàn thành (Definition of Done - DoD)** trước khi bàn giao bất kỳ tính năng nào.

---

## 3. BA TẠO TÁC (ARTIFACTS) & BA CAM KẾT (COMMITMENTS)

Mỗi tạo tác trong Scrum gắn liền với một cam kết minh bạch để đo lường tiến độ:

| Tạo tác (Artifact) | Cam kết tương ứng (Commitment) | Ý nghĩa & Cách quản lý trong đồ án |
|---|---|---|
| **Product Backlog** | **Product Goal**<br>*(Mục tiêu Sản phẩm)* | **Product Goal:** Xây dựng hệ sinh thái AgriLog AI hoàn chỉnh (Mobile App + Web Admin + AI) phục vụ nông nghiệp chính xác.<br>$\rightarrow$ Quản trị tập trung trên Jira với $\ge 25$ User Stories. |
| **Sprint Backlog** | **Sprint Goal**<br>*(Mục tiêu Sprint)* | **Sprint Goal:** Mục tiêu ngắn hạn cụ thể cho từng 2 tuần (Ví dụ: Sprint 1 Goal là "Dựng xong khung hệ thống và danh mục lõi").<br>$\rightarrow$ Quản trị trên Scrum Board của Jira + Biểu đồ Burndown. |
| **Increment** | **Definition of Done (DoD)**<br>*(Định nghĩa Hoàn thành)* | Phần mềm chạy thật, tích hợp mượt mà, không lỗi nghiêm trọng và được đóng gói thành các phiên bản có tag Git: `v0.1`, `v0.2`, `v1.0-rc`, `v1.0`. |

---

## 4. VÒNG ĐỜI CHI TIẾT 1 SPRINT (ÁP DỤNG SPRINT 2 TUẦN)

Một Sprint 2 tuần điển hình sẽ chạy theo lịch trình như sau:

```
TUẦN 1 CỦA SPRINT:
- Thứ 2: Họp Sprint Planning (1.5h - 2h) ──► Chốt Sprint Goal & Sprint Backlog
- Thứ 3 - Chủ nhật: Thực thi Sprint (Design UI, Lập trình Backend/Frontend, Daily Scrum ≥ 3 lần/tuần)

TUẦN 2 CỦA SPRINT:
- Thứ 2 - Thứ 5: Tiếp tục phát triển, Tích hợp nhánh, Viết Test case, Fix bugs
- Thứ 6: Đóng băng tính năng, Kiểm thử tổng thể theo DoD, Chuẩn bị bản Demo (APK / Web Link)
- Thứ 7 / Chủ nhật (hoặc buổi học):
  ├─ Sprint Review (45 - 60 phút): Demo trực tiếp cho Giảng viên nghiệm thu (Lập D04)
  └─ Sprint Retrospective (30 - 45 phút): Nhóm tự họp rút kinh nghiệm nội bộ (Lập D16)
```

---

## 5. QUY TRÌNH CHI TIẾT TỪNG SỰ KIỆN (TIME-BOX, CÁCH HỌP & ĐẦU RA)

### 5.1. Sprint Planning (Lập Kế hoạch Sprint)
* **Thời điểm:** Đầu mỗi Sprint (Sáng Thứ 2 tuần đầu tiên của Sprint).
* **Thời lượng (Time-box):** Tối đa 1.5 – 2 tiếng.
* **Người tham gia:** Cả nhóm 5 thành viên (PO, SM, Developers).
* **Nội dung cuộc họp:**
  1. **Chủ đề 1 (Tại sao Sprint này có giá trị?):** PO đề xuất mục tiêu kinh doanh $\rightarrow$ Cả nhóm thảo luận chốt **Sprint Goal**.
  2. **Chủ đề 2 (Có thể làm được gì trong Sprint này?):** PO trình bày các User Story ưu tiên hàng đầu. Nhóm Developer đánh giá năng lực (Velocity dự kiến) để chọn lượng User Story phù hợp đưa vào Sprint Backlog.
  3. **Chủ đề 3 (Làm thế nào để hoàn thành công việc đã chọn?):** Nhóm Developers bẻ nhỏ User Story thành các công việc kỹ thuật chi tiết (tasks: tạo database, viết API, vẽ Figma, dựng màn hình, viết unit test).
* **Sản phẩm đầu ra:**
  * Sprint Goal rõ ràng.
  * Bảng Sprint Backlog trên Jira có đầy đủ tasks và phân công người phụ trách.
  * Cập nhật thời lượng công việc vào file MS Project (`.mpp`).

### 5.2. Daily Scrum (Họp Hằng Ngày)
* **Thời điểm:** Cố định mỗi ngày (hoặc tối thiểu 3 lần/tuần: Thứ 2, Thứ 4, Thứ 6 vào lúc 21h00).
* **Thời lượng (Time-box):** Đúng **15 phút**, đứng họp hoặc họp online ngắn gọn, không bàn lan man.
* **Người tham gia:** Developers (Scrum Master điều phối, PO có thể tham dự).
* **Nội dung 3 câu hỏi bắt buộc:** Mỗi thành viên lần lượt trả lời đúng 3 câu hỏi:
  1. *Hôm qua tôi đã làm gì giúp nhóm đạt được Sprint Goal?*
  2. *Hôm nay tôi sẽ làm gì để giúp nhóm đạt được Sprint Goal?*
  3. *Tôi có đang gặp vướng mắc hay trở ngại (impediment) nào cản trở công việc không?*
* **Lưu ý quan trọng:** Nếu phát sinh vấn đề kỹ thuật phức tạp cần bàn bạc, ghi nhận lại để họp riêng nhóm nhỏ sau Daily Scrum, tuyệt đối không biến Daily Scrum thành buổi tranh cãi kỹ thuật.
* **Sản phẩm đầu ra:**
  * Bảng Jira được cập nhật trạng thái (To Do $\rightarrow$ In Progress $\rightarrow$ Done).
  * Biên bản tóm tắt Daily Scrum ghi vào tài liệu **D18**.

### 5.3. Product Backlog Refinement (Làm mịn Backlog)
* **Thời điểm:** Diễn ra khoảng giữa Sprint (thường vào Thứ 4 hoặc Thứ 5 tuần thứ 2 của Sprint).
* **Thời lượng:** Khoảng 30 – 60 phút.
* **Mục đích:** Chuẩn bị sẵn sàng cho Sprint tiếp theo để buổi Sprint Planning tới không bị mất thời gian.
* **Công việc cụ thể:**
  * PO rà soát lại các User Stories sắp tới: cập nhật mô tả, bổ sung tiêu chí nghiệm thu (AC).
  * Nhóm Developer cùng ước lượng lại độ phức tạp (Story Points theo thang Fibonacci 1, 2, 3, 5, 8).
  * Tách nhỏ những User Story quá to (Epics) thành những story nhỏ hơn có thể làm xong trong 1 sprint.

### 5.4. Sprint Review (Đánh giá & Demo Sản phẩm)
* **Thời điểm:** Cuối mỗi Sprint (Cuối tuần thứ 2 của Sprint, thường vào buổi học trên lớp).
* **Thời lượng:** 45 – 60 phút.
* **Người tham gia:** Toàn bộ Scrum Team + **Giảng viên hướng dẫn (ThS. Nguyễn Hữu Trung)** đóng vai trò Khách hàng / Stakeholder chính.
* **Cách thức tiến hành:**
  1. PO (TV1) tuyên bố những User Story nào đã "Done" (hoàn thành) và những story nào chưa xong.
  2. **Demo phần mềm trực tiếp:** Chạy thử bản build thật trên điện thoại hoặc link web đã deploy (tuyệt đối không chiếu slide hay hình chụp để demo).
  3. Giảng viên bấm thử, đánh giá tính năng theo **Definition of Done (DoD)** và đóng góp ý kiến.
  4. Cả nhóm thảo luận với Thầy về những gì sẽ ưu tiên làm tiếp theo trong Sprint sau.
* **Sản phẩm đầu ra:**
  * **D04: Biên bản nghiệm thu phạm vi (Scope Validation)** có xác nhận của Giảng viên.
  * Increment được gắn Tag Release trên GitHub (`v0.1`, `v0.2`, `v1.0-rc`).

### 5.5. Sprint Retrospective (Cải tiến Quy trình Nội bộ)
* **Thời điểm:** Diễn ra ngay sau khi kết thúc buổi Sprint Review.
* **Thời lượng:** 30 – 45 phút.
* **Người tham gia:** Chỉ có nội bộ 5 thành viên nhóm (không có Giảng viên).
* **Mục đích:** Nhìn nhận lại cách thức làm việc trong 2 tuần qua về mặt *con người, mối quan hệ, quy trình và công cụ* nhằm tìm ra giải pháp làm việc tốt hơn.
* **Khung thảo luận (3 Cột kinh điển):**
  * **What went well (Làm tốt):** Những điểm tích cực cần duy trì (Ví dụ: *Cả nhóm commit code đúng mã Jira, bạn TV4 hỗ trợ giải thích API rất nhiệt tình*).
  * **What didn't go well (Chưa tốt):** Những tồn đọng, thiếu sót (Ví dụ: *Figma nộp trễ 2 ngày làm dev frontend bị động; Daily Scrum hay vào trễ 10 phút*).
  * **Action items (Hành động cải tiến cụ thể cho Sprint sau):** Chọn ra **1 đến 2 hành động cụ thể nhất**, có người chịu trách nhiệm và có deadline rõ ràng để cam kết thực hiện ngay trong Sprint kế tiếp.
* **Sản phẩm đầu ra:**
  * **D16: Biên bản Retrospective & Phiếu đánh giá chéo thành viên**.

---

## 6. MỐI LIÊN KẾT GIỮA SỰ KIỆN SCRUM VÀ BỘ HỒ SƠ QLDA (D01–D27)

| Giai đoạn / Sự kiện Scrum | Việc kỹ thuật phần mềm | Hồ sơ Quản lý Dự án tương ứng |
|---|---|---|
| **Sprint 0 (Tuần 1)** | Khảo sát nhu cầu HTX nông nghiệp, tạo GitHub repo, dựng Jira board, tạo file MS Project. | **D01** (Charter), **D02** (Scope), **D03** (WBS & Backlog sơ bộ), **D14** (RACI), **D17** (Truyền thông), **D24** (Stakeholders) $\rightarrow$ **Mốc M1** |
| **Đầu Sprint 1 (Tuần 2)** | Sprint Planning 1: Chọn User Story cho khung hệ thống, thiết kế DB ERD $\ge$ 8 bảng. | **D05** (AON/PERT), **D06** (Gantt/Release Plan), **D08** (Cost Baseline), **D09** (NPV/ROI), **D11** (Kế hoạch Chất lượng/DoD), **D20** (RBS), **D21** (Sổ rủi ro), **D23** (Make-or-buy LLM), **D25** (KH tích hợp) $\rightarrow$ **Mốc M2** |
| **Cuối Sprint 1 (Tuần 3)** | Sprint Review 1 (Demo v0.1: Đăng nhập, phân quyền, CRUD danh mục mùa vụ, Swagger). | **D04** (Nghiệm thu S1), **D07** (Burndown S1), **D10** (EVM S1), **D12** (Test case S1), **D16** (Retro 1), **D18** (Biên bản họp), **D26** (Change Log) $\rightarrow$ **Mốc M3** |
| **Đầu Sprint 2 (Tuần 4)** | Sprint Planning 2: Phát triển lịch bón phân, nhật ký ảnh, tích hợp Chatbot AI v1. | **D15** (Cân đối tài nguyên), **D22** (Cây quyết định rủi ro/EMV), **D18** (Báo cáo tuần 4). |
| **Cuối Sprint 2 (Tuần 5)** | Sprint Review 2 (Demo v0.2: Khép kín luồng Nông dân $\leftrightarrow$ Kỹ thuật viên + AI hỏi đáp). | **D04** (Nghiệm thu S2), **D07** (Burndown S2), **D10** (EVM S2 + EAC), **D12** (Test case S2), **D16** (Retro 2), **D26** (CCB duyệt thay đổi) $\rightarrow$ **Mốc M4 (Báo cáo Giữa kỳ 15%)** |
| **Đầu Sprint 3 (Tuần 6)** | Sprint Planning 3: Mở rộng API thời tiết, Tool calling AI, chạy thử nghiệm UAT tại HTX. | **D13** (Phân tích lỗi Pareto + Ishikawa + PDCA), **D18** (Báo cáo tuần 6). |
| **Cuối Sprint 3 (Tuần 7)** | Review 3 (Demo v1.0-rc): Kiểm thử tải, tối ưu offline mode, đóng toàn bộ bugs. | **D04** (Nghiệm thu S3), **D07** (Burndown S3), **D10** (EVM S3), **D12** (Hồ sơ kiểm thử cuối & UAT), **D16** (Retro 3), **D21** (Đóng sổ rủi ro), **D27** (KH triển khai) $\rightarrow$ **Mốc M5** |
| **Phát hành (Tuần 8)** | Release v1.0, bàn giao cho HTX, quay video demo, hoàn tất hồ sơ bảo vệ. | **D19** (Báo cáo tổng kết & Bài học KN), **D27** (Biên bản bàn giao), **S06** (Video demo + Slide), **S08** (.mpp, Jira, Git), **S09** (Xác nhận của HTX) $\rightarrow$ **Mốc M6 (Bảo vệ Cuối kỳ 50%)** |

---

## 7. CHECKLIST THỰC HÀNH HÀNG NGÀY & HÀNG TUẦN CHO NHÓM

### Mỗi ngày (Daily Routine):
- [ ] Dev bắt đầu làm task: Kéo User Story từ cột `To Do` sang `In Progress` trên Jira.
- [ ] Tạo nhánh feature: `git checkout -b feature/QL-XX-ten-chuc-nang`.
- [ ] Commit code có mã Jira: `git commit -m "[QL-XX] Mo ta cong viec"`.
- [ ] Tham gia họp Daily Scrum 15 phút đúng giờ, báo cáo rõ 3 câu hỏi.
- [ ] Khi xong việc: Tạo Pull Request (PR) vào nhánh `develop`, nhờ ít nhất 1 bạn review trước khi merge.
- [ ] Kéo task sang cột `Ready for Test` để bạn Tester (TV5) kiểm thử.

### Mỗi tuần (Weekly Routine):
- [ ] Bạn SM (TV2) cập nhật tiến độ công việc (% hoàn thành) vào MS Project (`.mpp`) và kiểm tra biểu đồ Burndown trên Jira.
- [ ] Bạn TV3 tổng hợp nhật ký họp trong tuần thành **Báo cáo tuần D18**.
- [ ] Bạn PO (TV1) dành 30 phút rà soát lại các User Stories của tuần tiếp theo (**Refinement**).
- [ ] Cuối Sprint: Tổ chức đầy đủ 2 buổi họp liên tiếp: **Sprint Review (Demo)** và **Sprint Retrospective (Cải tiến)**.
