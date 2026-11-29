# SỔ GHI CHÉP QUYẾT ĐỊNH DỰ ÁN (PROJECT DECISIONS LOG - ADR)

> **Dự án:** App nhật ký canh tác và nhắc lịch chăm sóc cây trồng tích hợp chatbot AI (AgriLog AI - Đề tài #86)  
> **Môn học:** Quản lý Dự án CNTT (Scrum 2020 - 8 tuần) – Giảng viên: ThS. Nguyễn Hữu Trung  
> **Mục đích:** Lưu trữ toàn bộ các quyết định kiến trúc, công nghệ và phạm vi nghiệp vụ để mọi thành viên trong nhóm đối chiếu và hiểu rõ lý do đằng sau mỗi quyết định.

---

## DANH SÁCH CÁC QUYẾT ĐỊNH (ARCHITECTURE DECISION RECORDS)

### 📌 ADR-001: Hệ thống 100% Thuần Phần Mềm (Zero IoT / Zero Phần cứng)
* **Ngày chốt:** 22/11/2026
* **Bối cảnh:** Một số đề tài nông nghiệp thường đề xuất cảm biến đất (pH, độ ẩm) hoặc trạm thời tiết vật lý, gây rủi ro lớn về phần cứng và kinh phí.
* **Quyết định:** 
  * Dự án là **100% thuần phần mềm** (Mobile App + Web Admin + Backend Cloud + AI API).
  * Thu thập dữ liệu thông qua Camera và GPS mặc định có sẵn trên điện thoại thông minh của nông dân.
  * Đưa toàn bộ cảm biến đất, phần cứng IoT, vi điều khiển vào mục **Out-of-Scope (Ngoài phạm vi)**.
* **Hệ quả:** Tiết kiệm chi phí phần cứng (0 đồng), loại bỏ rủi ro hư hỏng cảm biến khi demo, tập trung 100% vào logic phần mềm.

---

### 📌 ADR-002: Lược bỏ Offline Sync & Weather API khỏi MVP Cốt Lõi
* **Ngày chốt:** 22/11/2026
* **Bối cảnh:** Cơ chế Offline-First (SQLite + Conflict Resolution) và tích hợp Weather API có nguy cơ gây phình to phạm vi (Scope Creep), làm trễ tiến độ 8 tuần môn học.
* **Quyết định:**
  * Bỏ tính năng Offline Sync cục bộ $\rightarrow$ Mobile App kết nối trực tiếp REST API qua 4G/Wifi (Online-first).
  * Thay thế tính năng lấy điểm 9.5 bằng 3 tính năng phần mềm thiết thực:
    1. **Hoãn/Lùi lịch linh hoạt (Dynamic Rescheduling - FR-014)** khi thời tiết xấu hoặc cây chưa ra đọt.
    2. **Bản đồ lưới giám sát trực quan (Grid Map)** theo màu sắc trên Web HTX.
    3. **Engine xuất sổ nhật ký điện tử chuẩn biểu mẫu VietGAP (PDF/Excel)** có tích hợp ảnh chụp.
* **Hệ quả:** Giảm tải độ phức tạp kỹ thuật cho TV2 (Mobile), đảm bảo kịp tiến độ demo đúng hẹn các mốc M3 (v0.1) và M4 (v0.2).

---

### 📌 ADR-003: Lựa chọn Hệ Quản Trị Cơ Sở Dữ Liệu PostgreSQL
* **Ngày chốt:** 22/11/2026
* **Bối cảnh:** Cần chọn CSDL quan hệ chuẩn $\ge$ 8 bảng, có sơ đồ ERD chi tiết và hỗ trợ mở rộng tìm kiếm tri thức AI.
* **Quyết định:**
  * Chọn **PostgreSQL**.
  * Chạy cục bộ bằng Docker / pgAdmin trong quá trình lập trình.
  * Host trực tuyến miễn phí bằng **Supabase** hoặc **Neon.tech** để phục vụ demo trực tiếp cho Giảng viên.
* **Lý do & Hệ quả:** PostgreSQL chuẩn hóa kiểu dữ liệu quan hệ mạnh mẽ, hỗ trợ sẵn extension `pgvector` phục vụ lưu trữ vector tài liệu khuyến nông (RAG) khi cần.

---

### 📌 ADR-004: Tích hợp AI qua Google Gemini 1.5 Flash API kết hợp RAG, Cache & Key Rotation
* **Ngày chốt:** 22/11/2026 *(Cập nhật bổ sung: 25/11/2026)*
* **Bối cảnh:** Cần trợ lý ảo trả lời kỹ thuật nông nghiệp bằng tiếng Việt, phản hồi nhanh dưới 3s, không tốn tiền API, không bịa kiến thức thuốc BVTV (Hallucination), không bị nghẽn Rate Limit khi demo và không vi phạm quy chế (cấm tự train model).
* **Quyết định:**
  * Sử dụng **Google Gemini Flash API** (mặc định **`gemini-3.8-flash`** trong `config.py` do các API Key mới của Google AI Studio đã ngừng hỗ trợ `gemini-1.5-flash` và `gemini-2.5-flash`; Free Tier: 15 RPM, 1.500 lượt gọi/ngày/key).
  * **Kiến trúc luồng gọi:** Mobile App $\rightarrow$ Backend FastAPI $\rightarrow$ Gemini API. (Không gọi thẳng từ Mobile để bảo mật API Key trong file `.env`).
  * **Chống AI bịa kiến thức (RAG nhẹ / Context Injection):** Backend tra cứu đoạn tài liệu khuyến nông chuẩn VietGAP từ PostgreSQL kẹp thẳng vào System Prompt để ép AI chỉ trả lời dựa trên tri thức chuẩn của nhóm.
  * **Chống Rate Limit 3 lớp:**
    1. **Semantic Cache (PostgreSQL):** Câu hỏi phổ biến trả về từ cache (0 token, phản hồi < 0.2s).
    2. **Key Rotation (Xoay vòng 4 Key):** 4 thành viên tạo 4 API Key miễn phí $\rightarrow$ Backend xoay vòng Round-Robin đạt **60 RPM / 6.000 lượt/ngày**.
    3. **User Throttle & Fallback:** Chặn user spam quá 3 câu/phút; dự phòng bảng FAQ tĩnh nếu toàn bộ key nghẽn.
* **Hệ quả:** Đáp ứng 100% tiêu chí đề cương, độ chính xác $\ge 85\%$, miễn nhiễm Rate Limit khi demo trước Hội đồng.

---

### 📌 ADR-005: Khoanh vùng 3 Cây Trồng Chủ Lực Đông Nam Bộ
* **Ngày chốt:** 22/11/2026
* **Bối cảnh:** Nếu làm cho tất cả cây trồng trên đời thì dữ liệu bị loãng, không sâu sắc và khó xây dựng quy trình mẫu chuẩn.
* **Quyết định:**
  * Giới hạn dữ liệu quy trình mẫu và tri thức AI vào **3 cây trồng đặc trưng vùng Đông Nam Bộ**:
    1. **Bưởi Da Xanh** (Cây ăn trái chu kỳ dài, kỹ thuật xử lý đọt và hoa).
    2. **Sầu Riêng Ri6/Monthong** (Giá trị kinh tế cao, lịch bón phân và thời gian cách ly PHI khắt khe).
    3. **Rau ăn lá ngắn ngày - Cải xanh/Xà lách** (Chu kỳ 30 ngày, phục vụ demo trọn vẹn 1 vụ mùa từ gieo hạt đến thu hoạch trong 1 buổi học).
* **Hệ quả:** Dữ liệu chuẩn mực theo tài liệu của Viện Cây ăn quả Miền Nam (SOFRI) và Sở NN&PTNT Đồng Nai; câu trả lời của AI chính xác và thực tế.

---

### 📌 ADR-006: Tính Năng Mở Rộng Được Đánh Giá và Quyết Định tại Đầu Sprint 3 (Tuần 6)
* **Ngày chốt:** 22/11/2026
* **Bối cảnh:** Cần tránh việc cam kết cứng các tính năng mở rộng từ Tuần 1 gây rủi ro "cháy tiến độ".
* **Quyết định:**
  * Mọi tính năng mở rộng chỉ được xem là "Tiềm năng" trong Product Backlog (Priority: P3).
  * Đầu Sprint 3 (Tuần 6), nhóm sẽ họp đánh giá Velocity thực tế của Sprint 1 & 2 để quyết định:
    * Nếu thừa thời gian: Triển khai thêm Bản đồ Grid Map hoặc Xuất PDF VietGAP để lấy điểm trần 9.5.
    * Nếu nhiều bug/chậm tiến độ: Dành toàn bộ thời gian đóng bugs, tối ưu MVP để bảo toàn điểm 8.5 – 9.0.
* **Hệ quả:** Kiểm soát rủi ro tuyệt đối, đúng chuẩn phương pháp luận Agile/Scrum.

---

### 📌 ADR-007: Kiến trúc Triển khai Backend (Hybrid Dev & Cloud Demo)
* **Ngày chốt:** 22/11/2026
* **Bối cảnh:** App di động cài file APK trên điện thoại thật bắt buộc phải kết nối được vào Backend để demo cho Thầy xem trực tiếp.
* **Quyết định:**
  * **Lúc Dev:** Cả nhóm chạy Backend FastAPI trên máy cá nhân (`http://localhost:8000`).
  * **Lúc Demo:** Deploy Backend lên **Render.com** (miễn phí) để có đường link HTTPS công khai. Phương án dự phòng: Chạy trên laptop nhóm và dùng **Cloudflare Tunnel** bắn link ra ngoài.
* **Hệ quả:** Đảm bảo 100% lúc lên bảng demo trước Hội đồng, điện thoại nông dân bấm là chạy ngay lập tức, không phụ thuộc vào mạng WiFi của trường.

---

### 📌 ADR-008: Phân Định Phạm Vi Mảng AI & Vision Giữa Môn 1 và Môn 2
* **Ngày chốt:** 29/11/2026 (Cập nhật thống nhất Pillow & Phân công Voice AI)
* **Bối cảnh:** Thành viên phụ trách AI/Vision cần lộ trình rõ ràng để hoàn thành Môn 1 đúng hạn nộp Thầy Trung, sau đó mở rộng thành đồ án chuyên sâu cho Môn 2 (đủ $\ge 5$ tính năng nặng). Đồng thời tối ưu thư viện ảnh và phân định rõ ranh giới chuyên môn với dev Chatbot.
* **Quyết định:**
  * **Thống nhất 1 thư viện ảnh duy nhất (Pillow):** Sử dụng `Pillow (PIL)` cho cả 2 môn. Môn 1 dùng Pillow bóc tách GPS EXIF và nén WebP; Môn 2 thư viện YOLOv8 (`ultralytics`) nhận trực tiếp object `PIL.Image` làm input mà không cần cài `OpenCV` (tiết kiệm 70MB dung lượng, tránh lỗi thiếu C++ `libGL.so` trên Linux).
  * **Phân định chuyên môn Voice AI:** Chuyển phần Voice AI (`PhoWhisper` Speech-to-Text) sang phân công của Dev phụ trách Chatbot/NLP (Conversational AI). Thành viên AI Lead tập trung 100% chuyên sâu vào **Computer Vision & Image Intelligence**.
  * **Tài liệu tham chiếu chuẩn hóa:** Bản đặc tả chi tiết [specs/002-ai-vision-core/spec.md](file:///d:/Project_QLDACNTT/specs/002-ai-vision-core/spec.md) và bộ dữ liệu tri thức [docs/vietgap/](file:///d:/Project_QLDACNTT/docs/vietgap/).
  * **Phạm vi Môn 1 (QLDA CNTT - 8 tuần - Đề tài #86):**
    1. Chụp ảnh thực địa & trích xuất EXIF metadata (GPS, Timestamp) bằng `Pillow`.
    2. Chatbot AI Kỹ sư Nông nghiệp dùng Google Gemini 1.5 Flash API (Async call).
    3. RAG nhẹ kẹp tài liệu VietGAP 2026 cho 3 cây trồng (Bưởi Da Xanh, Sầu Riêng, Rau ăn lá) chống AI bịa thuốc cấm.
    4. Semantic Cache & Xoay vòng 4 API Key (Key Rotation) chống Rate Limit (60 RPM / 6.000 RPD).
    5. Bộ kịch bản kiểm thử 31 câu hỏi chuyên môn nông nghiệp (Sản phẩm S07) kèm Pytest Mock fixtures.
  * **Phạm vi Môn 2 (Chuyên đề / Đồ án Tốt nghiệp - Full Computer Vision & MLOps):**
    1. Computer Vision: Train/fine-tune model nhận diện sâu bệnh qua ảnh lá/thân (YOLOv8 dùng trực tiếp `PIL.Image`).
    2. AI-Driven Adaptive Scheduling (Vision-to-Schedule): Nhìn ảnh nhận diện trạng thái cây (nhú đọt, vàng lá, nấm bệnh) để tự động điều chỉnh/chèn lịch tưới nước, bón phân.
    3. Multimodal Diagnosis (Vision + Vector RAG): Kết hợp nhãn bệnh từ YOLOv8 với `pgvector` trên PostgreSQL để sinh phác đồ điều trị chuyên sâu.
    4. AI Model Serving & Feedback Loop (MLOps): Dựng Server AI chạy GPU riêng (FastAPI + vLLM/Triton) và cơ chế gắn nhãn retrain từ phản hồi nông dân.
* **Hệ quả:** Môn 1 an toàn tuyệt đối, không dính rủi ro train model hay quá tải server; Môn 2 có nền tảng hoàn hảo kế thừa 100% code Môn 1 để nâng cấp thành đồ án xuất sắc.
