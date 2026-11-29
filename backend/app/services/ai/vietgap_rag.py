from typing import List, Optional, Tuple
from sqlalchemy import or_, select
from sqlalchemy.ext.asyncio import AsyncSession
from app.models.ai import AiKnowledgeVietgap

STOP_WORDS = {
    "cây", "bị", "làm", "sao", "gì", "thuốc", "trị", "cách", "ly", "mấy", "ngày",
    "cho", "tôi", "hỏi", "về", "ở", "nhà", "thì", "dùng", "phun", "xịt", "bón",
    "bưởi", "da", "xanh", "sầu", "riêng", "rau", "ăn", "lá", "cải", "khi", "nào",
}


def _extract_keywords(question: str) -> List[str]:
    words = [w.strip("?.,!").lower() for w in question.split()]
    keywords = [w for w in words if len(w) >= 2 and w not in STOP_WORDS]
    return keywords[:6]


class VietgapRagService:
    """Tra cứu tài liệu VietGAP 2026 từ PostgreSQL làm ngữ cảnh chống AI bịa kiến thức."""

    @staticmethod
    async def retrieve_vietgap_context(
        db: AsyncSession, crop_type: str, user_question: str
    ) -> Tuple[str, Optional[int]]:
        keywords = _extract_keywords(user_question)
        stmt = select(AiKnowledgeVietgap)

        if crop_type and crop_type.upper() != "ALL":
            stmt = stmt.where(AiKnowledgeVietgap.crop_type == crop_type.upper())

        if keywords:
            conditions = []
            for kw in keywords:
                conditions.append(AiKnowledgeVietgap.pest_or_disease.ilike(f"%{kw}%"))
                conditions.append(AiKnowledgeVietgap.symptoms.ilike(f"%{kw}%"))
            stmt = stmt.where(or_(*conditions))

        result = await db.execute(stmt.limit(2))
        records = result.scalars().all()

        if not records and crop_type and crop_type.upper() != "ALL":
            fallback_stmt = (
                select(AiKnowledgeVietgap)
                .where(AiKnowledgeVietgap.crop_type == crop_type.upper())
                .limit(2)
            )
            records = (await db.execute(fallback_stmt)).scalars().all()

        if not records:
            return "Tuân thủ nguyên tắc chung VietGAP 2026: Ưu tiên thuốc sinh học, cấm các hoạt chất Chlorpyrifos, Fipronil, Carbosulfan, Benfuracarb, Glyphosate.", None

        blocks = []
        max_phi: Optional[int] = None
        for r in records:
            if max_phi is None or r.phi_days > max_phi:
                max_phi = r.phi_days
            blocks.append(
                f"- Đối tượng/Bệnh: {r.pest_or_disease} ({r.crop_type})\n"
                f"  Triệu chứng: {r.symptoms}\n"
                f"  Phác đồ xử lý: {r.treatment_protocol}\n"
                f"  Hoạt chất VietGAP 2026 cho phép: {r.allowed_active_ingredients}\n"
                f"  Liều lượng: {r.dosage_instruction}\n"
                f"  Thời gian cách ly bắt buộc (PHI): {r.phi_days} ngày.\n"
                f"  Nguồn: {r.reference_source}"
            )

        return "\n\n".join(blocks), max_phi
