# Work Breakdown Structure: AI & Vision Core System Tasks

**Module ID**: `002-ai-vision-core`  
**Reference Specification**: [specs/002-ai-vision-core/spec.md](file:///d:/Project_QLDACNTT/specs/002-ai-vision-core/spec.md)  
**Target Milestone**: M1 (Setup & Specs) $\rightarrow$ M3 (Increment v0.1 API Demo)  
**Assignee Role**: AI & Computer Vision Lead  
**Created Date**: 2026-11-29 (Bản Cập Nhật Airtight Code Blueprint)  
**Status**: COMPLETED (12/12 Tasks Implemented - 36/36 Pytest Passed)

---

## 0. PREREQUISITES, DEPENDENCIES & ENVIRONMENT SETUP

Để một AI Agent thực thi từ đầu đến cuối mà không bị lỗi thiếu package hay xung đột phiên bản, bắt buộc cấu hình các file nền tảng sau:

### 0.1. File `backend/requirements.txt`
```text
fastapi>=0.110.0,<1.0.0
uvicorn[standard]>=0.28.0,<1.0.0
pydantic>=2.6.0,<3.0.0
pydantic-settings>=2.2.0,<3.0.0
sqlalchemy>=2.0.28,<3.0.0
asyncpg>=0.29.0,<1.0.0
alembic>=1.13.1,<2.0.0
pillow>=10.2.0,<11.0.0
google-genai>=0.1.1,<1.0.0
python-multipart>=0.0.9
httpx>=0.27.0
pytest>=8.1.0
pytest-asyncio>=0.23.5
```

### 0.2. File `backend/.env.example`
```env
# Database PostgreSQL Async
DATABASE_URL=postgresql+asyncpg://postgres:postgres@localhost:5432/agrilog_db

# 4 Gemini Free Tier API Keys (Key Rotation)
GEMINI_API_KEY_1=AIzaSy...key1
GEMINI_API_KEY_2=AIzaSy...key2
GEMINI_API_KEY_3=AIzaSy...key3
GEMINI_API_KEY_4=AIzaSy...key4

# Security & App Config
SECRET_KEY=agrilog_dev_secret_key_2026
ENVIRONMENT=development
```

---

## 1. TỔNG QUAN TIẾN ĐỘ & PHÂN BỔ STORY POINTS (SCRUM 8 TUẦN)

* **Tổng số Tasks**: 12 Tasks độc lập (`T001` $\rightarrow$ `T012`)
* **Tổng Story Points (Fibonacci)**: **30 Story Points**
* **Kế hoạch bàn giao:**
  * **Sprint 1 (Tuần 2–3 - Mốc M2 & M3):** Hoàn thành toàn bộ `T001` $\rightarrow$ `T012` để nghiệm thu Increment v0.1 (Có Swagger UI, trích xuất ảnh GPS thật, tra cứu Cache/RAG VietGAP và chạy tự động bộ 31 test cases S07 trước Giảng viên).

---

## 2. DANH SÁCH CHI TIẾT CÁC TASKS KỸ THUẬT (AIRTIGHT BLUEPRINT)

### PHASE 1: CSDL & DỮ LIỆU TRI THỨC VIETGAP (DATA LAYER)

#### [T001] [P1] [2 SP] Xây dựng CSDL & SQLAlchemy Models cho Module AI
* **Assignee**: AI & Vision Lead
* **Dependencies**: None
* **Target Files**:
  * `backend/app/core/database.py` (Khởi tạo `Base`, `engine`, `async_sessionmaker`)
  * `backend/app/models/ai.py`
  * `backend/app/models/__init__.py`
* **Blueprint Kỹ thuật**:
  * File `backend/app/core/database.py`:
    ```python
    from sqlalchemy.ext.asyncio import create_async_engine, AsyncSession, async_sessionmaker
    from sqlalchemy.orm import declarative_base

    Base = declarative_base()
    # async engine using DATABASE_URL
    ```
  * File `backend/app/models/ai.py`: Định nghĩa 5 SQLAlchemy models thừa kế từ `Base`:
    1. `AiApiKeyPool`: `id`, `key_alias`, `api_key_encrypted`, `is_active`, `daily_request_count`, `minute_request_count`, `last_used_at`, `last_error_at`, `error_message`.
    2. `AiKnowledgeVietgap`: `id`, `crop_type`, `pest_or_disease`, `symptoms`, `treatment_protocol`, `allowed_active_ingredients`, `dosage_instruction`, `phi_days`, `reference_source`, `created_at`.
    3. `AiSemanticCache`: `id`, `query_hash` (unique index), `normalized_query`, `crop_context`, `answer`, `hit_count`, `last_hit_at`, `created_at`.
    4. `AiChatSession`: `id` (UUID), `user_id` (UUID), `session_title`, `crop_type`, `is_active`, `created_at`, `updated_at`.
    5. `AiChatMessage`: `id` (UUID), `session_id` (FK `ai_chat_sessions.id`), `sender_role`, `content`, `source_type`, `token_cost`, `latency_ms`, `created_at`.
* **Verification Command**:
  ```bash
  python -c "from app.models.ai import AiKnowledgeVietgap, AiSemanticCache; print('Models loaded successfully')"
  ```

---

#### [T002] [P1] [2 SP] Tạo Migration Alembic & Nạp Seed Data VietGAP 2026
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T001`
* **Target Files**:
  * `backend/alembic/versions/xxxx_create_ai_tables.py`
  * `backend/scripts/seed_ai_data.py`
* **Blueprint Kỹ thuật**:
  * Tạo file migration Alembic sinh 5 bảng trên vào PostgreSQL kèm các Index: `idx_vietgap_crop_pest`, `idx_cache_hash`, `idx_msg_session`.
  * Viết script Python `seed_ai_data.py`:
    - Đọc file [docs/vietgap/seed_vietgap_knowledge_2026.sql](file:///d:/Project_QLDACNTT/docs/vietgap/seed_vietgap_knowledge_2026.sql).
    - Thực thi raw SQL vào PostgreSQL qua `session.execute(text(sql))`.
    - Kiểm tra số lượng bản ghi sau khi nạp: Đảm bảo $\ge 12$ dòng tri thức cho 3 cây trồng.
* **Verification Command**:
  ```bash
  alembic upgrade head && python scripts/seed_ai_data.py
  ```

---

#### [T003] [P1] [1 SP] Xây dựng Pydantic v2 Schemas cho AI & Media
* **Assignee**: AI & Vision Lead
* **Dependencies**: None
* **Target Files**:
  * `backend/app/schemas/ai.py`
* **Blueprint Kỹ thuật**:
  ```python
  from pydantic import BaseModel, Field
  from typing import Optional, List, Literal
  from uuid import UUID
  from datetime import datetime

  class ExifData(BaseModel):
      latitude: Optional[float] = None
      longitude: Optional[float] = None
      captured_at: Optional[datetime] = None
      device_make: Optional[str] = None
      device_model: Optional[str] = None

  class ExifExtractResponse(BaseModel):
      success: bool
      has_exif: bool
      data: Optional[ExifData] = None
      message: str

  class AiChatRequest(BaseModel):
      session_id: UUID
      crop_type: Literal['POMELO', 'DURIAN', 'LEAFY_VEG', 'ALL'] = 'ALL'
      question: str = Field(..., min_length=3, max_length=500)

  class AiChatResponse(BaseModel):
      session_id: UUID
      question: str
      answer: str
      source_type: Literal['CACHE', 'GEMINI_API', 'FALLBACK_FAQ']
      latency_ms: int
      phi_days_warning: Optional[int] = None
      cached: bool = False
  ```
* **Verification Command**:
  ```bash
  pytest tests/test_schemas.py -k "test_ai_schemas"
  ```

---

### PHASE 2: DỊCH VỤ XỬ LÝ ẢNH PILLOW & EXIF (VISION FOUNDATION)

#### [T004] [P1] [3 SP] Phát triển ExifService Trích xuất Metadata bằng Pillow
* **Assignee**: AI & Vision Lead
* **Dependencies**: None
* **Target Files**:
  * `backend/app/services/ai/exif_service.py`
* **Blueprint Kỹ thuật (Chuẩn Pillow 10+)**:
  ```python
  from PIL import Image, ExifTags, ImageOps
  import io
  from typing import Tuple, Optional
  from datetime import datetime

  class ExifService:
      @staticmethod
      def _convert_to_degrees(value) -> float:
          """Chuyển đổi DMS (Degrees, Minutes, Seconds) sang Decimal chuẩn"""
          d = float(value[0])
          m = float(value[1])
          s = float(value[2])
          return d + (m / 60.0) + (s / 3600.0)

      @classmethod
      def extract_metadata(cls, image_bytes: bytes) -> dict:
          image = Image.open(io.BytesIO(image_bytes))
          
          # Tự động xoay ảnh theo Orientation
          image = ImageOps.exif_transpose(image)
          
          exif = image._getexif()
          if not exif:
              return {"has_exif": False, "latitude": None, "longitude": None, "captured_at": None}

          # Map tag names
          named_tags = {ExifTags.TAGS.get(k, k): v for k, v in exif.items()}
          gps_info = named_tags.get("GPSInfo")
          
          lat, lon = None, None
          if gps_info:
              # Map GPSTAGS
              gps_data = {ExifTags.GPSTAGS.get(k, k): v for k, v in gps_info.items()}
              if "GPSLatitude" in gps_data and "GPSLatitudeRef" in gps_data:
                  lat = cls._convert_to_degrees(gps_data["GPSLatitude"])
                  if gps_data["GPSLatitudeRef"] == "S":
                      lat = -lat
              if "GPSLongitude" in gps_data and "GPSLongitudeRef" in gps_data:
                  lon = cls._convert_to_degrees(gps_data["GPSLongitude"])
                  if gps_data["GPSLongitudeRef"] == "W":
                      lon = -lon

          captured_at = None
          if "DateTimeOriginal" in named_tags:
              try:
                  captured_at = datetime.strptime(named_tags["DateTimeOriginal"], "%Y:%m:%d %H:%M:%S")
              except Exception:
                  pass

          return {
              "has_exif": bool(lat and lon),
              "latitude": lat,
              "longitude": lon,
              "captured_at": captured_at,
              "device_make": named_tags.get("Make"),
              "device_model": named_tags.get("Model")
          }
  ```
* **Verification Command**:
  ```bash
  pytest tests/test_exif_service.py -v
  ```

---

#### [T005] [P1] [2 SP] Xây dựng Endpoint POST `/api/v1/media/extract-exif`
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T003`, `T004`
* **Target Files**:
  * `backend/app/api/v1/endpoints/media.py`
  * `backend/app/api/v1/router.py`
* **Blueprint Kỹ thuật**:
  * Endpoint nhận `file: UploadFile = File(...)`.
  * Validate MIME type: chỉ nhận `image/jpeg`, `image/png`, `image/webp`, `image/heic`.
  * Đọc bytes: `image_bytes = await file.read()`.
  * Gọi `ExifService.extract_metadata(image_bytes)`.
  * Trả về `ExifExtractResponse(success=True, has_exif=..., data=..., message="...")`.
* **Verification Command**:
  ```bash
  curl -X POST "http://localhost:8000/api/v1/media/extract-exif" -F "file=@tests/fixtures/sample_pomelo_gps.jpg"
  ```

---

### PHASE 3: LÕI AI CHỐNG TẮC NGHẼN & RAG (AI ENGINE)

#### [T006] [P1] [3 SP] Xây dựng KeyRotationService Quản lý 4 Gemini API Keys
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T001`
* **Target Files**:
  * `backend/app/services/ai/key_rotation.py`
* **Blueprint Kỹ thuật**:
  ```python
  import asyncio
  from typing import List
  from google import genai
  import os

  class KeyRotationManager:
      def __init__(self, api_keys: List[str] = None):
          self.keys = api_keys or [
              os.getenv(f"GEMINI_API_KEY_{i}") for i in range(1, 5) if os.getenv(f"GEMINI_API_KEY_{i}")
          ]
          self.current_idx = 0
          self._lock = asyncio.Lock()

      async def get_client(self) -> Tuple[genai.Client, int]:
          async with self._lock:
              key = self.keys[self.current_idx]
              client = genai.Client(api_key=key)
              return client, self.current_idx

      async def rotate_on_error(self, failed_idx: int) -> genai.Client:
          async with self._lock:
              if self.current_idx == failed_idx:
                  self.current_idx = (self.current_idx + 1) % len(self.keys)
              key = self.keys[self.current_idx]
              return genai.Client(api_key=key)
  ```
* **Verification Command**:
  ```bash
  pytest tests/test_key_rotation.py -v
  ```

---

#### [T007] [P1] [2 SP] Xây dựng SemanticCacheService Chống Hao Phí Token
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T001`
* **Target Files**:
  * `backend/app/services/ai/semantic_cache.py`
* **Blueprint Kỹ thuật**:
  * Chuẩn hóa:
    ```python
    import hashlib
    import re
    from sqlalchemy.ext.asyncio import AsyncSession
    from sqlalchemy import select, update
    from app.models.ai import AiSemanticCache

    def compute_query_hash(question: str, crop_type: str) -> str:
        clean_text = re.sub(r'[^\w\s]', '', question.lower().strip())
        clean_text = re.sub(r'\s+', ' ', clean_text)
        payload = f"{clean_text}::{crop_type.upper()}"
        return hashlib.sha256(payload.encode('utf-8')).hexdigest()
    ```
  * `async def get_cache(db: AsyncSession, q_hash: str) -> Optional[str]`:
    Query bảng `AiSemanticCache`. Nếu có: tăng `hit_count`, cập nhật `last_hit_at`, trả về `answer`.
* **Verification Command**:
  ```bash
  pytest tests/test_semantic_cache.py -v
  ```

---

#### [T008] [P1] [3 SP] Xây dựng VietgapRagService Tra Cứu Tri Thức VietGAP 2026
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T001`, `T002`
* **Target Files**:
  * `backend/app/services/ai/vietgap_rag.py`
* **Blueprint Kỹ thuật**:
  * Hàm `async def retrieve_vietgap_context(db: AsyncSession, crop_type: str, user_question: str) -> Tuple[str, Optional[int]]`:
    - Truy vấn bảng `AiKnowledgeVietgap` lọc theo `crop_type`.
    - Tìm kiếm từ khóa xuất hiện trong câu hỏi (sử dụng `or_(*[AiKnowledgeVietgap.pest_or_disease.ilike(f"%{kw}%")])`).
    - Ghép thành chuỗi ngữ cảnh chuẩn:
      ```text
      - Bệnh: {item.pest_or_disease}
        Triệu chứng: {item.symptoms}
        Phác đồ xử lý: {item.treatment_protocol}
        Hoạt chất VietGAP cho phép: {item.allowed_active_ingredients}
        Liều lượng: {item.dosage_instruction}
        Thời gian cách ly (PHI): {item.phi_days} ngày.
      ```
    - Trả về tuple: `(formatted_text, max_phi_days)`.
* **Verification Command**:
  ```bash
  pytest tests/test_vietgap_rag.py -v
  ```

---

#### [T009] [P1] [3 SP] Xây dựng GeminiClient Tích hợp Guardrails An Toàn
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T006`, `T008`
* **Target Files**:
  * `backend/app/services/ai/gemini_client.py`
  * `backend/app/services/ai/prompts.py`
* **Blueprint Kỹ thuật**:
  * Cài đặt `SYSTEM_PROMPT_TEMPLATE` bất biến (quy định tại Section 5 của `spec.md`).
  * Gọi async model qua SDK:
    ```python
    response = await client.aio.models.generate_content(
        model='gemini-1.5-flash',
        contents=user_prompt,
        config=genai.types.GenerateContentConfig(
            system_instruction=system_instruction,
            temperature=0.2, # Thấp để chống bịa
            max_output_tokens=800
        )
    )
    ```
  * Xử lý retry 3 lần khi bắt gặp `genai.errors.APIError` (mã 429).
  * Kèm bộ từ khóa Static FAQ Fallback đề phòng toàn bộ 4 Key đều nghẽn mạng.
* **Verification Command**:
  ```bash
  pytest tests/test_gemini_client.py -v
  ```

---

### PHASE 4: TÍCH HỢP API, CẦU NỐI MÔN 2 & KIỂM THỬ S07

#### [T010] [P1] [3 SP] Xây dựng Router POST `/api/v1/ai/chat` & Quản lý Session
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T006`, `T007`, `T008`, `T009`
* **Target Files**:
  * `backend/app/api/v1/endpoints/ai_chat.py`
  * `backend/app/core/security.py` (Rate Limiter: max 3 requests / phút / user_id)
* **Blueprint Kỹ thuật**:
  * Khởi tạo `APIRouter()`.
  * Endpoint `POST /chat`:
    1. Check Spam Throttle (In-memory dict timestamp hoặc Redis). Vượt ngưỡng $\rightarrow$ `raise HTTPException(status_code=429, detail="Bạn đã gửi câu hỏi quá nhanh. Vui lòng đợi 1 phút.")`.
    2. Check Cache Hit $\rightarrow$ Nếu Hit: return ngay `AiChatResponse(source_type='CACHE', cached=True)`.
    3. Tra cứu VietGAP RAG $\rightarrow$ Gọi Gemini Client.
    4. Ghi nhận tin nhắn vào bảng `AiChatMessage` và ghi nhận Cache vào `AiSemanticCache`.
  * Endpoint `GET /history/{session_id}`: Lấy 20 tin nhắn gần nhất theo thời gian tạo.
* **Verification Command**:
  ```bash
  curl -X POST "http://localhost:8000/api/v1/ai/chat" \
    -H "Content-Type: application/json" \
    -d '{"session_id": "3fa85f64-5717-4562-b3fc-2c963f66afa6", "crop_type": "POMELO", "question": "Bưởi bị xì mủ quét thuốc gì?"}'
  ```

---

#### [T011] [P2] [1 SP] Xây dựng Môn 2 Extension Bridge (Pillow & YOLOv8 Stub)
* **Assignee**: AI & Vision Lead
* **Dependencies**: None
* **Target Files**:
  * `backend/app/services/ai/vision_stub.py`
* **Blueprint Kỹ thuật**:
  * Class `VisionDiseaseDetector`:
    ```python
    from PIL import Image
    from typing import List, Dict, Any

    class VisionDiseaseDetector:
        def __init__(self, weights_path: str = "models/yolov8_agrilog.pt"):
            self.weights_path = weights_path

        async def detect_disease(self, image: Image.Image) -> List[Dict[str, Any]]:
            # Interface chuẩn nhận PIL.Image trực tiếp (Không qua OpenCV)
            # Ở Môn 1: Trả về Stub Data hợp lệ
            return [{
                "disease_name": "Phytophthora sp. (Xì mủ)",
                "confidence": 0.94,
                "bbox": [120, 85, 340, 420],
                "crop_type": "POMELO"
            }]
    ```
* **Verification Command**:
  ```bash
  python -c "from app.services.ai.vision_stub import VisionDiseaseDetector; print('Môn 2 Bridge Ready')"
  ```

---

#### [T012] [P1] [5 SP] Xây dựng Test Suite Tự Động Trọn Bộ 31 Scenarios (Sản phẩm S07)
* **Assignee**: AI & Vision Lead
* **Dependencies**: `T005`, `T010`
* **Target Files**:
  * `tests/conftest.py`
  * `tests/test_ai_core.py`
* **Blueprint Kỹ thuật**:
  * `tests/conftest.py`:
    ```python
    import pytest
    from unittest.mock import AsyncMock, patch

    @pytest.fixture
    def mock_gemini():
        with patch("google.genai.Client") as mock_client:
            instance = mock_client.return_value
            instance.aio.models.generate_content = AsyncMock()
            yield instance
    ```
  * `tests/test_ai_core.py`: Viết 31 test cases kiểm tra:
    - 10 ca Bưởi Da Xanh: Verify kết quả có chứa đúng hoạt chất và cảnh báo PHI.
    - 10 ca Sầu Riêng: Verify kết quả chuẩn VietGAP 2026.
    - 5 ca Rau ăn lá: Verify kiểm soát Nitrat và bọ nhảy.
    - 6 ca Kỹ thuật: Guardrail từ chối câu hỏi ngoài ngành, Semantic cache hit <200ms, Throttling 429 khi spam, Key rotation failover.
  * Tỷ lệ Pass bắt buộc: **100% (31/31)**.
* **Verification Command**:
  ```bash
  pytest tests/test_ai_core.py -v --tb=short
  ```

---

## 3. BẢNG TỔNG HỢP NẠP JIRA (JIRA BACKLOG IMPORT TABLE)

| Issue Key | Summary (Tên công việc) | Issue Type | Story Points | Assignee | Sprint | Priority |
|:---:|---|:---:|:---:|:---:|:---:|:---:|
| **AI-01** | Tạo 5 SQLAlchemy Models cho module AI | Task | 2 | AI-Lead | Sprint 1 | P1 |
| **AI-02** | Tạo migration Alembic & nạp Seed data VietGAP 2026 | Task | 2 | AI-Lead | Sprint 1 | P1 |
| **AI-03** | Tạo Pydantic v2 schemas cho AI chat & EXIF | Task | 1 | AI-Lead | Sprint 1 | P1 |
| **AI-04** | Viết ExifService trích xuất GPS bằng Pillow & nén WebP | Story | 3 | AI-Lead | Sprint 1 | P1 |
| **AI-05** | Viết API POST `/api/v1/media/extract-exif` & test ảnh | Task | 2 | AI-Lead | Sprint 1 | P1 |
| **AI-06** | Viết KeyRotationService xoay vòng 4 Gemini API Keys | Story | 3 | AI-Lead | Sprint 1 | P1 |
| **AI-07** | Viết SemanticCacheService tra cứu PostgreSQL (<200ms) | Story | 2 | AI-Lead | Sprint 1 | P1 |
| **AI-08** | Viết VietgapRagService tra cứu tri thức theo 3 cây trồng | Story | 3 | AI-Lead | Sprint 1 | P1 |
| **AI-09** | Viết GeminiClient async & System Prompt Guardrails PHI | Story | 3 | AI-Lead | Sprint 1 | P1 |
| **AI-10** | Viết API POST `/api/v1/ai/chat` & GET history phiên | Story | 3 | AI-Lead | Sprint 1 | P1 |
| **AI-11** | Tạo Stub Interface VisionDiseaseDetector chuẩn bị Môn 2 | Task | 1 | AI-Lead | Sprint 1 | P2 |
| **AI-12** | Viết Pytest automated test trọn bộ 31 Test Cases S07 | Task | 5 | AI-Lead | Sprint 1 | P1 |
