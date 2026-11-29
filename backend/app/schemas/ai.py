from datetime import datetime
from typing import List, Literal, Optional
from uuid import UUID
from pydantic import BaseModel, Field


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
    user_id: Optional[UUID] = None
    crop_type: Literal["POMELO", "DURIAN", "LEAFY_VEG", "ALL"] = "ALL"
    question: str = Field(..., min_length=3, max_length=500)


class AiChatResponse(BaseModel):
    session_id: UUID
    question: str
    answer: str
    source_type: Literal["CACHE", "GEMINI_API", "FALLBACK_FAQ"]
    latency_ms: int
    phi_days_warning: Optional[int] = None
    cached: bool = False


class ChatMessageItem(BaseModel):
    sender_role: str
    content: str
    source_type: str
    created_at: datetime


class AiSessionHistoryResponse(BaseModel):
    session_id: UUID
    messages: List[ChatMessageItem]
