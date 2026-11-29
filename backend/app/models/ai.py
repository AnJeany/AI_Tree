import uuid
from datetime import datetime
from sqlalchemy import (
    Boolean,
    Column,
    DateTime,
    ForeignKey,
    Index,
    Integer,
    String,
    Text,
    func,
)
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import relationship
from app.core.database import Base


class AiApiKeyPool(Base):
    __tablename__ = "ai_api_key_pool"

    id = Column(Integer, primary_key=True, autoincrement=True)
    key_alias = Column(String(50), nullable=False, unique=True)
    api_key_encrypted = Column(Text, nullable=False)
    is_active = Column(Boolean, default=True)
    daily_request_count = Column(Integer, default=0)
    minute_request_count = Column(Integer, default=0)
    last_used_at = Column(DateTime(timezone=True), server_default=func.now())
    last_error_at = Column(DateTime(timezone=True), nullable=True)
    error_message = Column(Text, nullable=True)


class AiKnowledgeVietgap(Base):
    __tablename__ = "ai_knowledge_vietgap"

    id = Column(Integer, primary_key=True, autoincrement=True)
    crop_type = Column(String(50), nullable=False)
    pest_or_disease = Column(String(150), nullable=False)
    symptoms = Column(Text, nullable=False)
    treatment_protocol = Column(Text, nullable=False)
    allowed_active_ingredients = Column(Text, nullable=False)
    dosage_instruction = Column(Text, nullable=False)
    phi_days = Column(Integer, nullable=False, default=7)
    reference_source = Column(String(200), default="Cục BVTV & Bộ Nông nghiệp 2026")
    created_at = Column(DateTime(timezone=True), server_default=func.now())

    __table_args__ = (
        Index("idx_vietgap_crop_pest", "crop_type", "pest_or_disease"),
    )


class AiSemanticCache(Base):
    __tablename__ = "ai_semantic_cache"

    id = Column(Integer, primary_key=True, autoincrement=True)
    query_hash = Column(String(64), nullable=False, unique=True)
    normalized_query = Column(Text, nullable=False)
    crop_context = Column(String(50), nullable=True)
    answer = Column(Text, nullable=False)
    hit_count = Column(Integer, default=1)
    last_hit_at = Column(DateTime(timezone=True), server_default=func.now())
    created_at = Column(DateTime(timezone=True), server_default=func.now())

    __table_args__ = (
        Index("idx_cache_hash", "query_hash"),
    )


class AiChatSession(Base):
    __tablename__ = "ai_chat_sessions"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), nullable=False)
    session_title = Column(String(200), nullable=False, default="Hỏi đáp kỹ thuật")
    crop_type = Column(String(50), default="ALL")
    is_active = Column(Boolean, default=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), server_default=func.now(), onupdate=func.now())

    messages = relationship(
        "AiChatMessage",
        back_populates="session",
        cascade="all, delete-orphan",
        order_by="AiChatMessage.created_at",
    )

    __table_args__ = (
        Index("idx_chat_user", "user_id"),
    )


class AiChatMessage(Base):
    __tablename__ = "ai_chat_messages"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    session_id = Column(
        UUID(as_uuid=True),
        ForeignKey("ai_chat_sessions.id", ondelete="CASCADE"),
        nullable=False,
    )
    sender_role = Column(String(20), nullable=False)
    content = Column(Text, nullable=False)
    source_type = Column(String(30), default="GEMINI_API")
    token_cost = Column(Integer, default=0)
    latency_ms = Column(Integer, default=0)
    created_at = Column(DateTime(timezone=True), server_default=func.now())

    session = relationship("AiChatSession", back_populates="messages")

    __table_args__ = (
        Index("idx_msg_session", "session_id", "created_at"),
    )
