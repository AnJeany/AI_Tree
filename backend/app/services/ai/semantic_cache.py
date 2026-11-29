import hashlib
import re
from datetime import datetime, timezone
from typing import Optional
from sqlalchemy import select, update
from sqlalchemy.ext.asyncio import AsyncSession
from app.models.ai import AiSemanticCache


def normalize_query(question: str) -> str:
    """Chuẩn hóa câu hỏi: lowercase, bỏ dấu câu thừa, thu gọn khoảng trắng."""
    clean_text = re.sub(r"[^\w\s]", "", question.lower().strip())
    return re.sub(r"\s+", " ", clean_text)


def compute_query_hash(question: str, crop_type: str) -> str:
    """Tạo mã băm SHA-256 duy nhất cho cặp (câu hỏi chuẩn hóa, loại cây)."""
    clean_q = normalize_query(question)
    payload = f"{clean_q}::{crop_type.upper()}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


class SemanticCacheService:
    """Dịch vụ bộ nhớ đệm giúp trả lời nhanh (<200ms) và tiết kiệm 0 token."""

    @staticmethod
    async def get_cached_answer(db: AsyncSession, question: str, crop_type: str) -> Optional[str]:
        q_hash = compute_query_hash(question, crop_type)
        stmt = select(AiSemanticCache).where(AiSemanticCache.query_hash == q_hash)
        result = await db.execute(stmt)
        record = result.scalar_one_or_none()

        if not record:
            return None

        update_stmt = (
            update(AiSemanticCache)
            .where(AiSemanticCache.id == record.id)
            .values(
                hit_count=AiSemanticCache.hit_count + 1,
                last_hit_at=datetime.now(timezone.utc),
            )
        )
        await db.execute(update_stmt)
        await db.commit()
        return record.answer

    @staticmethod
    async def save_to_cache(db: AsyncSession, question: str, crop_type: str, answer: str) -> None:
        q_hash = compute_query_hash(question, crop_type)
        existing = await db.execute(select(AiSemanticCache).where(AiSemanticCache.query_hash == q_hash))
        if existing.scalar_one_or_none():
            return

        cache_entry = AiSemanticCache(
            query_hash=q_hash,
            normalized_query=normalize_query(question),
            crop_context=crop_type.upper(),
            answer=answer,
            hit_count=1,
        )
        db.add(cache_entry)
        await db.commit()
