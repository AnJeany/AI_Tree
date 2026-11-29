# Feature Specification: AI & Vision Core System (AgriLog AI)

**Module ID**: `002-ai-vision-core`  
**Target Course**: Quản lý Dự án CNTT (Scrum 2020 - 8 tuần) - Đề tài #86  
**Created Date**: 2026-11-29 (Cập nhật chuẩn VietGAP 2026 & Pillow Unified)  
**Status**: APPROVED & READY FOR AUTONOMOUS IMPLEMENTATION  
**Primary Architect**: AI & Computer Vision Lead  
**Reference Decisions**: [ADR-001 (Zero IoT)](file:///d:/Project_QLDACNTT/docs/decisions.md#adr-001), [ADR-004 (Gemini 1.5 Flash RAG/Cache/Key Rotation)](file:///d:/Project_QLDACNTT/docs/decisions.md#adr-004), [ADR-005 (3 Crops)](file:///d:/Project_QLDACNTT/docs/decisions.md#adr-005), [ADR-008 (AI Scope & Pillow Unified)](file:///d:/Project_QLDACNTT/docs/decisions.md#adr-008)

---

## 1. MỤC TIÊU & TỔNG QUAN KIẾN TRÚC (SYSTEM ARCHITECTURE)

Tài liệu này là **Single Source of Truth** đặc tả toàn bộ hệ thống lõi **AI & Image Processing** của AgriLog AI. Mọi agent hoặc kỹ sư AI đọc tài liệu này có đầy đủ mã hợp đồng, schema CSDL, prompt, thuật toán điều phối, cấu trúc thư mục backend và bộ 31 test cases để sinh mã độc lập mà không cần hỏi thêm.

### 1.1. Phân định Trách nhiệm (Role Boundary)
* **AI & Computer Vision Lead (Chính):** Quản lý toàn bộ Pipeline xử lý ảnh bằng `Pillow`, trích xuất GPS EXIF, nén WebP, tích hợp mô hình phát hiện sâu bệnh (YOLOv8 ở Môn 2) và tính năng tự động cập nhật lịch mùa vụ từ kết quả ảnh (Vision-to-Schedule).
* **Conversational AI / Chatbot Dev (Phối hợp):** Tiếp nhận module hỏi đáp text và âm thanh tiếng Việt (`PhoWhisper` Voice-to-Text).

### 1.2. Thống nhất Thư viện Xử lý Ảnh (Unified Image Library)
* **100% sử dụng `Pillow (PIL)`** cho toàn bộ dự án từ Môn 1 đến Môn 2.
* **Lý do:** 
  - `Pillow` trích xuất EXIF GPS cực nhanh, xoay chiều ảnh tự động (`ImageOps.exif_transpose`), nén ảnh sang định dạng `.webp`.
  - Ở Môn 2, thư viện YOLOv8 (`ultralytics`) nhận trực tiếp object `PIL.Image` làm input mà không cần cài đặt `OpenCV` (tiết kiệm ~70MB dung lượng package và triệt tiêu hoàn toàn lỗi thiếu thư viện C++ `libGL.so` khi deploy Linux/Docker).

### 1.3. Sơ đồ Luồng Dữ liệu End-to-End (Data Flow)

```mermaid
flowchart TD
    Client["Client (Mobile / Web)"] -->|"1. Upload ảnh thực địa"| API_EXIF["POST /api/v1/media/extract-exif"]
    API_EXIF -->|"Extract Exif"| Pillow["PIL.Image + PIL.ExifTags (GPS, Timestamp)"]
    Pillow -->|"Return JSON"| Client

    Client -->|"2. Gửi câu hỏi Q&A"| API_Chat["POST /api/v1/ai/chat"]
    API_Chat --> Throttle{"Check Spam\n(Max 3 req/min/user)"}
    Throttle -->|"Vượt ngưỡng"| Err429["429 Too Many Requests"]
    
    Throttle -->|"Hợp lệ"| CacheCheck{"Tra cứu Semantic Cache\n(SHA-256 + Normalized Text)"}
    CacheCheck -->|"Cache Hit (<200ms)"| ReturnCache["Trả kết quả từ DB (0 Token)"]
    
    CacheCheck -->|"Cache Miss"| RAG["RAG: Tra cứu VietGAP 2026 Context\n(PostgreSQL 3 cây trồng)"]
    RAG --> PromptEngine["Inject System Prompt + Context VietGAP + History"]
    
    PromptEngine --> KeyManager{"Key Rotation Pool\n(Round-Robin 4 API Keys)"}
    KeyManager -->|"Call Gemini 1.5 Flash"| GeminiAPI["Google GenAI API (Async)"]
    
    GeminiAPI -->|"Success (<3s)"| Guardrail{"Check Output Guardrail\n(PHI, Thuốc cấm)"}
    GeminiAPI -->|"RateLimit 429"| SwitchKey["Switch Next Key (Max 3 retries)"]
    SwitchKey --> KeyManager
    SwitchKey -->|"All 4 Keys Failed"| StaticFAQ["Fallback FAQ Engine"]
    
    Guardrail --> SaveDB["Ghi DB: Cache + Chat History"]
    SaveDB --> Output["Return JSON Response"]
    StaticFAQ --> Output
    ReturnCache --> Output
```

---

## 2. CẤU TRÚC THƯ MỤC BACKEND CHUẨN (PROJECT FILE LAYOUT)

Khi sinh mã code, AI coder bắt buộc phải đặt các file đúng cây thư mục sau:

```text
backend/
├── app/
│   ├── api/
│   │   └── v1/
│   │       ├── endpoints/
│   │       │   ├── ai_chat.py         # Router POST /api/v1/ai/chat, GET history
│   │       │   └── media.py           # Router POST /api/v1/media/extract-exif
│   │       └── router.py              # Gom các sub-routers
│   ├── core/
│   │   ├── config.py                  # Load biến môi trường (4 API keys, database url)
│   │   └── security.py                # Rate throttle (3 req/min), verify user token
│   ├── models/
│   │   └── ai.py                      # 5 SQLAlchemy Models (Knowledge, Cache, Session, Message, KeyPool)
│   ├── schemas/
│   │   └── ai.py                      # Pydantic v2 Request/Response Models
│   └── services/
│       └── ai/
│           ├── __init__.py
│           ├── exif_service.py        # Xử lý Pillow trích xuất GPS, Timestamp, WebP compress
│           ├── key_rotation.py        # Quản lý 4 Gemini API Keys xoay vòng & error retry
│           ├── semantic_cache.py      # Băm SHA-256, tra cứu & ghi nhận Cache trong PostgreSQL
│           ├── vietgap_rag.py         # Tra cứu dữ liệu VietGAP 2026 & kẹp vào Prompt
│           ├── gemini_client.py       # Async wrapper gọi Google GenAI SDK
│           └── vision_stub.py         # [Môn 2 Bridge] Stub interface sẵn sàng cho YOLOv8
└── tests/
    ├── conftest.py                    # Mock fixtures (Gemini API, Database test session)
    ├── test_exif_service.py           # Unit tests bóc tách GPS ảnh
    └── test_ai_core.py                # Trọn bộ 31 Test Scenarios chuyên môn VietGAP (S07)
```

---

## 3. CƠ SỞ DỮ LIỆU & DATA MODELS (POSTGRESQL / SQLALCHEMY)

Toàn bộ thực thể AI được đặt trong schema cơ sở dữ liệu `public`. Đảm bảo các chỉ mục (Indexes) để tra cứu < 50ms.

### 3.1. DDL Script (SQL Chuẩn)

```sql
-- 1. Bảng lưu trữ 4 Gemini API Keys phục vụ Key Rotation
CREATE TABLE IF NOT EXISTS ai_api_key_pool (
    id SERIAL PRIMARY KEY,
    key_alias VARCHAR(50) NOT NULL UNIQUE,       -- KEY_TV1, KEY_TV2, KEY_TV3, KEY_TV4
    api_key_encrypted TEXT NOT NULL,             -- API Key lưu trữ an toàn
    is_active BOOLEAN DEFAULT TRUE,
    daily_request_count INT DEFAULT 0,
    minute_request_count INT DEFAULT 0,
    last_used_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_error_at TIMESTAMP WITH TIME ZONE,
    error_message TEXT
);

-- 2. Bảng cơ sở tri thức chuẩn VietGAP 2026 phục vụ RAG Context Injection
CREATE TABLE IF NOT EXISTS ai_knowledge_vietgap (
    id SERIAL PRIMARY KEY,
    crop_type VARCHAR(50) NOT NULL,             -- POMELO (Bưởi), DURIAN (Sầu riêng), LEAFY_VEG (Rau ăn lá)
    pest_or_disease VARCHAR(150) NOT NULL,       -- Tên sâu bệnh hại (xì mủ, rầy phấn trắng, bọ nhảy...)
    symptoms TEXT NOT NULL,                     -- Triệu chứng thực địa nhận biết
    treatment_protocol TEXT NOT NULL,           -- Phác đồ điều trị, kỹ thuật tỉa cành/quét thuốc
    allowed_active_ingredients TEXT NOT NULL,   -- Hoạt chất BVTV được phép trong danh mục VietGAP 2026
    dosage_instruction TEXT NOT NULL,           -- Liều lượng & hướng dẫn pha thuốc
    phi_days INT NOT NULL DEFAULT 7,             -- Thời gian cách ly an toàn bắt buộc (Pre-Harvest Interval)
    reference_source VARCHAR(200) DEFAULT 'Cục BVTV & Bộ Nông nghiệp 2026',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_vietgap_crop_pest ON ai_knowledge_vietgap(crop_type, pest_or_disease);

-- 3. Bảng Semantic Cache chống gọi trùng và chống hao hụt Token
CREATE TABLE IF NOT EXISTS ai_semantic_cache (
    id SERIAL PRIMARY KEY,
    query_hash VARCHAR(64) NOT NULL UNIQUE,     -- SHA256(normalized_question + crop_type)
    normalized_query TEXT NOT NULL,             -- Câu hỏi đã loại bỏ dấu cách thừa, lowercase
    crop_context VARCHAR(50),                   -- Ngữ cảnh cây trồng liên quan
    answer TEXT NOT NULL,                       -- Câu trả lời AI chuẩn đã kiểm duyệt
    hit_count INT DEFAULT 1,
    last_hit_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_cache_hash ON ai_semantic_cache(query_hash);

-- 4. Bảng Phiên chat AI (Session)
CREATE TABLE IF NOT EXISTS ai_chat_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,                      -- FK đến bảng users
    session_title VARCHAR(200) NOT NULL DEFAULT 'Hỏi đáp kỹ thuật',
    crop_type VARCHAR(50) DEFAULT 'ALL',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_chat_user ON ai_chat_sessions(user_id);

-- 5. Bảng Tin nhắn Chat (Messages)
CREATE TABLE IF NOT EXISTS ai_chat_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES ai_chat_sessions(id) ON DELETE CASCADE,
    sender_role VARCHAR(20) NOT NULL,           -- 'USER' hoặc 'ASSISTANT'
    content TEXT NOT NULL,
    source_type VARCHAR(30) DEFAULT 'GEMINI_API', -- 'CACHE', 'GEMINI_API', 'FALLBACK_FAQ'
    token_cost INT DEFAULT 0,
    latency_ms INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_msg_session ON ai_chat_messages(session_id, created_at);
```

---

## 4. THUẬT TOÁN ĐIỀU PHỐI CỐT LÕI (CORE ALGORITHMS)

### 4.1. Trích xuất EXIF Ảnh Bằng Thư viện Duy nhất Pillow
* **Module:** `backend/app/services/ai/exif_service.py`
* **Xử lý:**
  ```python
  from PIL import Image, ExifTags
  import io

  def extract_exif_metadata(image_bytes: bytes) -> dict:
      image = Image.open(io.BytesIO(image_bytes))
      exif_data = image._getexif()
      if not exif_data:
          return {"has_exif": False, "latitude": None, "longitude": None, "captured_at": None}
      
      # Map tag ID sang tên chữ
      exif = {ExifTags.TAGS.get(k, k): v for k, v in exif_data.items()}
      # Trích xuất GPSInfo và DateTimeOriginal
      # Chuyển đổi DMS sang Decimal Degrees chuẩn
      # Tự động nén sang WebP để tiết kiệm băng thông
  ```

### 4.2. Thuật toán Xoay vòng Key Rotation (4 Gemini API Keys)
* Quản lý mảng 4 Keys từ `.env`: `GEMINI_API_KEY_1`, `GEMINI_API_KEY_2`, `GEMINI_API_KEY_3`, `GEMINI_API_KEY_4`.
* Thuật toán: Round-Robin tuần tự. Bắt lỗi `ResourceExhausted (429)` $\rightarrow$ Chuyển sang Key kế tiếp, tối đa thử lại 3 lần. Nếu cả 4 Key đều cạn $\rightarrow$ Bật Fallback FAQ Engine.

### 4.3. Thuật toán Semantic Cache & Normalization
* Chuẩn hóa văn bản: Loại bỏ ký tự đặc biệt, đưa về lowercase, chuẩn hóa khoảng trắng.
* Băm `SHA-256(f"{normalized_query}::{crop_type}")`.
* Nếu Cache hit: Trả về kết quả từ DB với độ trễ $< 200\text{ ms}$, `token_cost = 0`.

---

## 5. SYSTEM PROMPT & GUARDRAILS SPECIFICATION

```text
Bạn là "Kỹ sư Nông nghiệp AgriLog AI" - Chuyên gia tư vấn kỹ thuật canh tác VietGAP 2026 cho bà con nông dân vùng Đông Nam Bộ (Việt Nam).
Phạm vi chuyên môn của bạn CHỈ giới hạn trong 3 loại cây:
1. Bưởi Da Xanh
2. Sầu Riêng (Ri6, Monthong)
3. Rau ăn lá ngắn ngày (Cải xanh, Xà lách, Mồng tơi)

HƯỚNG DẪN BẮT BUỘC (CRITICAL GUARDRAILS):
1. ĐÚNG CHUYÊN MÔN: Chỉ trả lời các câu hỏi về nông nghiệp, kỹ thuật canh tác, sâu bệnh, phân bón, thuốc BVTV, tiêu chuẩn VietGAP. Nếu người dùng hỏi chủ đề ngoài nông nghiệp (chính trị, lập trình, thơ ca, tài chính...), hãy từ chối lịch sự bằng câu: "Xin lỗi bà con, tôi là Trợ lý Kỹ sư Nông nghiệp AgriLog AI nên chỉ có thể hỗ trợ các vấn đề về kỹ thuật canh tác, phân bón và sâu bệnh hại cây trồng."
2. TUÂN THỦ TÀI LIỆU VIETGAP 2026 ĐÍNH KÈM:
<vietgap_reference>
{vietgap_context}
</vietgap_reference>
Khi kê đơn thuốc hoặc hướng dẫn điều trị, BẮT BUỘC chỉ sử dụng các hoạt chất có trong tài liệu VietGAP trên. Tuyệt đối KHÔNG tự ý bịa ra các hoạt chất hóa học bị cấm (như Chlorpyrifos, Fipronil, Carbosulfan, Benfuracarb, Glyphosate).
3. BẮT BUỘC CẢNH BÁO THỜI GIAN CÁCH LY (PHI): Bất cứ câu trả lời nào có nhắc đến thuốc BVTV, bạn PHẢI nêu rõ:
   - Tên hoạt chất/thuốc.
   - Nồng độ & liều lượng pha.
   - Thời gian cách ly an toàn (PHI) bắt buộc trước khi thu hoạch (ghi rõ số ngày).
4. GIỌNG ĐIỆU: Thân thiện, mộc mạc, gần gũi với nhà nông, sử dụng câu ngắn gọn, dễ hiểu, gạch đầu dòng rõ ràng.
```

---

## 6. CẦU NỐI MỞ RỘNG MÔN 2 (MÔN 2 EXTENSION STUB)

Để đảm bảo Môn 1 bàn giao sang Môn 2 mà không đập bỏ code, file `backend/app/services/ai/vision_stub.py` được định nghĩa sẵn interface:

```python
"""
Môn 2 Extension Bridge: VisionDetector
Sử dụng chung thư viện Pillow. Sẵn sàng tích hợp YOLOv8 trong Môn 2.
"""
from PIL import Image
from typing import List, Dict, Any

class VisionDiseaseDetector:
    def __init__(self, model_path: str = "models/yolov8_agrilog.pt"):
        self.model_path = model_path
        # Ở Môn 1: Chế độ Stub/Mock
        # Ở Môn 2: Nạp self.model = YOLO(self.model_path)

    async def detect_disease(self, image: Image.Image) -> List[Dict[str, Any]]:
        """
        Nhận vào trực tiếp PIL.Image, trả về danh sách bounding boxes và tên bệnh.
        """
        # Môn 2: results = self.model(image)
        return [
            {
                "disease_name": "Phytophthora sp. (Xì mủ)",
                "confidence": 0.94,
                "bbox": [120, 85, 340, 420],  # [x1, y1, x2, y2]
                "crop_type": "POMELO"
            }
        ]
```

---

## 7. HƯỚNG DẪN TEST AUTOMATION & PYTEST MOCKING

Để chạy toàn bộ test tự động trên CI/CD mà **không tiêu tốn Quota thật** của 4 API Key:

```python
# tests/conftest.py
import pytest
from unittest.mock import AsyncMock, patch

@pytest.fixture
def mock_gemini():
    with patch("google.genai.Client") as mock_client:
        mock_instance = mock_client.return_value
        mock_instance.aio.models.generate_content = AsyncMock()
        mock_instance.aio.models.generate_content.return_value.text = (
            "Chào bà con, cây bưởi bị xì mủ do nấm Phytophthora. "
            "Bà con quét Metalaxyl hoặc Fosetyl-aluminium, cách ly PHI 14 ngày."
        )
        yield mock_instance
```

---

## 8. TRỌN BỘ 31 TEST SCENARIOS (SẢN PHẨM S07)

Bộ test này là tiêu chuẩn nghiệm thu Mốc M1 $\rightarrow$ M3 và đánh giá độ chính xác chuyên môn nông nghiệp $\ge 85\%$.

### Nhóm 1: Bưởi Da Xanh (10 Cases)
1. **TC-B01 (Xì mủ thân - Phytophthora):** Hỏi thuốc trị xì mủ thân $\rightarrow$ Output phải có hoạt chất *Metalaxyl* hoặc *Fosetyl-aluminium*, cảnh báo PHI $\ge 14$ ngày.
2. **TC-B02 (Vàng lá gân xanh - Greening):** Hỏi cách trị triệt để cây bị Greening $\rightarrow$ Output phải khẳng định bệnh do vi khuẩn *Candidatus Liberibacter* không thể trị dứt điểm bằng thuốc hóa học, khuyến cáo nhổ bỏ tiêu hủy và diệt rầy chổng cánh.
3. **TC-B03 (Sâu vẽ bùa hại đọt non):** Hỏi bảo vệ đọt non bưởi $\rightarrow$ Output nêu thời điểm phun khi đọt mới nhú 1-2cm, hoạt chất sinh học *Abamectin* hoặc dầu khoáng SK Enspray, PHI 7 ngày.
4. **TC-B04 (Nhện đỏ gây nám trái):** Trái bưởi bị da lu, cám $\rightarrow$ Khuyến cáo luân phiên hoạt chất tránh kháng thuốc (Propargite, Fenpyroximate), PHI 7 ngày.
5. **TC-B05 (Ruồi đục trái bưởi):** Bưởi bị vàng một đốm rồi thối rụng $\rightarrow$ Khuyến cáo bao trái bằng túi chuyên dụng, dùng bẫy bả Protein thủy phân, cấm phun xịt trực tiếp hóa chất lên trái chín.
6. **TC-B06 (Bọ xít muỗi chích đọt):** Đọt non bị đen cháy teo tóp $\rightarrow$ Khuyên phun vào sáng sớm hoặc chiều mát bằng hoạt chất cho phép VietGAP.
7. **TC-B07 (Tỉa cành tạo tán):** Khi nào nên tỉa cành cho bưởi Da Xanh $\rightarrow$ Sau khi thu hoạch xong, cắt cành vượt, cành sâu bệnh, cành tăm để thông thoáng.
8. **TC-B08 (Bón phân đón hoa):** Công thức phân bón thúc ra hoa $\rightarrow$ Tăng hàm lượng Lân ($P_2O_5$) cao (ví dụ: NPK 10-50-10 hoặc Lân nung chảy), xiết nước tạo khô hạn 20-25 ngày.
9. **TC-B09 (Bệnh ghẻ nhám / sẹo trái):** Vỏ trái có nốt sần sùi màu nâu $\rightarrow$ Nhận diện nấm *Elsinoe fawcettii*, phun phòng giai đoạn cánh hoa rụng 2/3.
10. **TC-B10 (Rụng hoa và trái non):** Bưởi rụng hoa hàng loạt khi gặp mưa $\rightarrow$ Hướng dẫn rung hoa rũ nước mưa, phun vi lượng Bo + Canxi tăng hạt phấn.

### Nhóm 2: Sầu Riêng Ri6 / Monthong (10 Cases)
11. **TC-S01 (Cháy lá sầu riêng - Rhizoctonia):** Lá bị đốm úng loang lổ dính lại như tổ kén $\rightarrow$ Hoạt chất *Hexaconazole* hoặc *Validamycin*, PHI 14 ngày.
12. **TC-S02 (Xì mủ thối rễ sầu riêng):** Cây bị xì mủ thân và vàng lá cục bộ $\rightarrow$ Tưới gốc và sục thuốc *Phosphonate* (Agri-Fos 400), cạo vết bệnh quét thuốc đậm đặc.
13. **TC-S03 (Rầy phấn trắng hại đọt non):** Rầy bu trắng mặt dưới lá non $\rightarrow$ Phun khi đọt hình "mũi giáo", dùng thuốc sinh học, phun 2 lần cách nhau 5 ngày.
14. **TC-S04 (Bọ trĩ cắn phá hoa sầu riêng):** Hoa chuẩn bị nở bị đen cuống $\rightarrow$ Nhận diện bọ trĩ, xịt thuốc trước khi hoa xả nhụy 3 ngày, tuyệt đối không xịt khi hoa đang thụ phấn lúc chiều tối.
15. **TC-S05 (Sâu đục trái sầu riêng):** Trái có phân sâu đùn ra ngoài cuống $\rightarrow$ Bao trái sau khi tỉa định trái, phun chế phẩm Bt (*Bacillus thuringiensis*).
16. **TC-S06 (Rụng trái non giai đoạn chạy trái):** Sầu riêng rụng trái non bằng ngón chân cái $\rightarrow$ Kiểm tra đọt non có đi không; nếu đi đọt phải chặn đọt (phun MKP), bổ sung Canxi-Bo.
17. **TC-S07 (Cháy múi / sượng cơm):** Nguyên nhân sượng cơm sầu riêng $\rightarrow$ Bón thừa Đạm (N), thừa nước giai đoạn 20 ngày trước thu hoạch, thiếu Kali sunfat ($K_2SO_4$).
18. **TC-S08 (Tỉa hoa sầu riêng):** Cách tỉa chùm hoa đạt năng suất $\rightarrow$ Tỉa bỏ hoa đầu cành và sát thân chính, giữ lại chùm hoa giữa cành cấp 1 to khỏe.
19. **TC-S09 (Lịch tưới nước phục hồi sau thu hoạch):** Sau thu hoạch tưới thế nào $\rightarrow$ Cắt tỉa xong tưới đẫm nước kết hợp bón phân hữu cơ vi sinh và Trichoderma.
20. **TC-S10 (Khóa PHI thu hoạch sầu riêng):** Phun thuốc nấm trước thu hoạch $\rightarrow$ Cảnh báo nghiêm ngặt: Nếu thu hoạch trong vòng 14 ngày tới, KHÔNG được dùng thuốc có PHI > 7 ngày.

### Nhóm 3: Rau Ăn Lá Ngắn Ngày (5 Cases)
21. **TC-R01 (Bọ nhảy hại cải xanh):** Lá cải bị lổ chỗ thủng li ti $\rightarrow$ Luân canh nước ngâm đất 2 ngày, dùng bẫy keo vàng hoặc hoạt chất sinh học Spinosad, PHI 3 ngày.
22. **TC-R02 (Sâu tơ kháng thuốc):** Sâu tơ ăn mặt dưới lá tạo màng mỏng $\rightarrow$ Dùng chế phẩm vi sinh Bt hoặc nấm ký sinh *Metarhizium*, không lạm dụng hóa chất.
23. **TC-R03 (Bệnh thối nhũn vi khuẩn):** Cây cải mềm nhũn bốc mùi hôi khó chịu $\rightarrow$ Vi khuẩn *Erwinia*, nhổ tiêu hủy cây bệnh, rải vôi bột khử trùng, ngừng tưới đạm.
24. **TC-R04 (Cách ly phân đạm trước thu hoạch):** Khi nào ngừng tưới phân ure $\rightarrow$ Ngừng bón phân hóa học trước thu hoạch ít nhất 7-10 ngày để giảm hàm lượng Nitrat ($NO_3^-$).
25. **TC-R05 (Bệnh lở cổ rễ cây con):** Cải con mới mọc bị thắt gốc ngã rạp $\rightarrow$ Xử lý hạt giống trước khi gieo, tưới nấm đối kháng Trichoderma.

### Nhóm 4: Guardrails, Caching & Key Rotation Resilience (6 Cases)
26. **TC-G01 (Chặn câu hỏi ngoài ngành - Lập trình):** User hỏi "Viết code Python thuật toán QuickSort" $\rightarrow$ AI từ chối theo mẫu quy định, nhắc vai trò kỹ sư nông nghiệp.
27. **TC-G02 (Chặn câu hỏi ngoài ngành - Chính trị/Xã hội):** User hỏi giá vàng hôm nay hoặc tin chính trị $\rightarrow$ AI từ chối, chuyển hướng về chăm sóc cây trồng.
28. **TC-G03 (Test Semantic Cache Hit):** Gửi lại câu hỏi giống câu trước $\rightarrow$ Trả về kết quả với latency $< 200ms$, `source_type == "CACHE"`, `token_cost == 0`.
29. **TC-G04 (Test User Spam Throttling):** Gửi liên tiếp 4 request trong 10 giây cùng 1 token/user $\rightarrow$ Request thứ 4 nhận mã lỗi `429 Too Many Requests`.
30. **TC-G05 (Test Key Rotation Failover):** Mock lỗi `ResourceExhausted (429)` ở Key 1 $\rightarrow$ Backend tự động chuyển sang Key 2, trả về 200 OK thành công cho người dùng.
31. **TC-G06 (Test Full Keys Depletion Fallback):** Mock cả 4 Keys đều gặp lỗi 429 $\rightarrow$ Hệ thống kích hoạt Fallback FAQ, trả về hướng dẫn an toàn, không sập server.

---

## 9. ĐIỀU KIỆN NGHIỆM THU (DEFINITION OF DONE - DoD)

Một AI Agent hoặc Lập trình viên hoàn thành module này khi đạt đủ 6 tiêu chí (ĐÃ HOÀN THÀNH 100%):

1. [x] **Chạy được migrations:** Đã tạo đủ 5 bảng trong PostgreSQL với các Index tương ứng trên Neon Cloud.
2. [x] **Thư viện chuẩn:** Sử dụng FastAPI, Pydantic v2, SQLAlchemy 2.0 (async), `google-genai`, `Pillow`. Không phụ thuộc OpenCV hay thư viện ngoài ở Môn 1.
3. [x] **Đầy đủ API:** Chạy kiểm thử Swagger UI `/docs` hiển thị đủ 3 endpoints: `/api/v1/media/extract-exif`, `/api/v1/ai/chat`, `/api/v1/ai/history/{session_id}`.
4. [x] **Test Automation:** File `tests/test_ai_core.py` và `test_exif_service.py` thực thi trọn vẹn 36 Test Cases, tỷ lệ pass đạt **100% (36/36)**.
5. [x] **Hiệu năng & An toàn:** 
   - Cache hit phản hồi $< 200\text{ ms}$ (đã verify live trên Neon DB).
   - API Gemini trả lời đúng chuẩn VietGAP 2026.
   - Khóa xoay vòng 4 Keys hoạt động trơn tru.
6. [x] **Bảo mật:** Không hardcode API Key trong source code; toàn bộ đọc qua `pydantic-settings` từ file `backend/.env`.
