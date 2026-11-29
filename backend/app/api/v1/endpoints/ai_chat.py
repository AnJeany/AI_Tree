import time
import uuid
from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from app.core.database import get_db
from app.core.security import chat_rate_limiter
from app.models.ai import AiChatMessage, AiChatSession
from app.schemas.ai import (
    AiChatRequest,
    AiChatResponse,
    AiSessionHistoryResponse,
    ChatMessageItem,
)
from app.services.ai.gemini_client import GeminiAiClient
from app.services.ai.semantic_cache import SemanticCacheService
from app.services.ai.vietgap_rag import VietgapRagService

router = APIRouter()
gemini_client = GeminiAiClient()


@router.post("/chat", response_model=AiChatResponse)
async def ai_chat(request: AiChatRequest, db: AsyncSession = Depends(get_db)):
    """Endpoint chính hỏi đáp kỹ thuật nông nghiệp VietGAP 2026."""
    start_time = time.perf_counter()
    rate_key = str(request.user_id or request.session_id)
    chat_rate_limiter.check_rate_limit(rate_key)

    # Đảm bảo session tồn tại
    session_obj = (
        await db.execute(select(AiChatSession).where(AiChatSession.id == request.session_id))
    ).scalar_one_or_none()
    if not session_obj:
        session_obj = AiChatSession(
            id=request.session_id,
            user_id=request.user_id or uuid.uuid4(),
            crop_type=request.crop_type,
        )
        db.add(session_obj)
        await db.flush()

    # Lưu câu hỏi của user
    user_msg = AiChatMessage(
        session_id=request.session_id,
        sender_role="USER",
        content=request.question,
        source_type="USER_INPUT",
    )
    db.add(user_msg)

    # 1. Kiểm tra Semantic Cache
    cached_answer = await SemanticCacheService.get_cached_answer(
        db, request.question, request.crop_type
    )
    if cached_answer:
        latency_ms = int((time.perf_counter() - start_time) * 1000)
        ai_msg = AiChatMessage(
            session_id=request.session_id,
            sender_role="ASSISTANT",
            content=cached_answer,
            source_type="CACHE",
            token_cost=0,
            latency_ms=latency_ms,
        )
        db.add(ai_msg)
        await db.commit()
        return AiChatResponse(
            session_id=request.session_id,
            question=request.question,
            answer=cached_answer,
            source_type="CACHE",
            latency_ms=latency_ms,
            cached=True,
        )

    # 2. RAG tra cứu VietGAP 2026
    vietgap_context, phi_warning = await VietgapRagService.retrieve_vietgap_context(
        db, request.crop_type, request.question
    )

    # 3. Gọi Gemini API với Key Rotation + Fallback FAQ
    answer_text, source_type = await gemini_client.generate_answer(
        question=request.question,
        crop_type=request.crop_type,
        vietgap_context=vietgap_context,
    )
    latency_ms = int((time.perf_counter() - start_time) * 1000)

    # 4. Lưu vào Cache nếu kết quả từ Gemini API hợp lệ
    if source_type == "GEMINI_API":
        await SemanticCacheService.save_to_cache(
            db, request.question, request.crop_type, answer_text
        )

    ai_msg = AiChatMessage(
        session_id=request.session_id,
        sender_role="ASSISTANT",
        content=answer_text,
        source_type=source_type,
        token_cost=0 if source_type != "GEMINI_API" else len(answer_text.split()),
        latency_ms=latency_ms,
    )
    db.add(ai_msg)
    await db.commit()

    return AiChatResponse(
        session_id=request.session_id,
        question=request.question,
        answer=answer_text,
        source_type=source_type,
        latency_ms=latency_ms,
        phi_days_warning=phi_warning,
        cached=False,
    )


@router.get("/history/{session_id}", response_model=AiSessionHistoryResponse)
async def get_chat_history(session_id: uuid.UUID, db: AsyncSession = Depends(get_db)):
    """Lấy lịch sử hội thoại của một phiên chat."""
    session_obj = (
        await db.execute(select(AiChatSession).where(AiChatSession.id == session_id))
    ).scalar_one_or_none()
    if not session_obj:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Không tìm thấy phiên chat.",
        )

    stmt = (
        select(AiChatMessage)
        .where(AiChatMessage.session_id == session_id)
        .order_by(AiChatMessage.created_at.asc())
        .limit(50)
    )
    rows = (await db.execute(stmt)).scalars().all()
    return AiSessionHistoryResponse(
        session_id=session_id,
        messages=[
            ChatMessageItem(
                sender_role=r.sender_role,
                content=r.content,
                source_type=r.source_type,
                created_at=r.created_at,
            )
            for r in rows
        ],
    )
