from typing import Tuple
from google.genai import errors, types
from app.core.config import get_settings
from app.services.ai.key_rotation import KeyRotationManager, key_rotation_manager
from app.services.ai.prompts import STATIC_FAQ_FALLBACK, SYSTEM_PROMPT_TEMPLATE


class GeminiAiClient:
    """Async wrapper gọi Google Gemini API kèm cơ chế Key Rotation & Fallback FAQ."""

    def __init__(self, key_manager: KeyRotationManager = key_rotation_manager):
        self.key_manager = key_manager
        self.settings = get_settings()

    async def generate_answer(
        self, question: str, crop_type: str, vietgap_context: str
    ) -> Tuple[str, str]:
        """
        Trả về tuple (answer_text, source_type).
        source_type là 'GEMINI_API' hoặc 'FALLBACK_FAQ'.
        """
        system_instruction = SYSTEM_PROMPT_TEMPLATE.format(vietgap_context=vietgap_context)
        max_attempts = max(len(self.key_manager.keys), 1)
        client, current_idx = await self.key_manager.get_client()

        for attempt in range(max_attempts):
            try:
                response = await client.aio.models.generate_content(
                    model=self.settings.GEMINI_MODEL,
                    contents=question,
                    config=types.GenerateContentConfig(
                        system_instruction=system_instruction,
                        temperature=0.2,
                        max_output_tokens=800,
                    ),
                )
                text = (response.text or "").strip()
                if text:
                    return text, "GEMINI_API"
            except errors.APIError as exc:
                # Nếu gặp Rate limit (429) hoặc lỗi server (503) -> xoay sang key tiếp theo
                if exc.code in (429, 503) or attempt < max_attempts - 1:
                    client, current_idx = await self.key_manager.rotate_on_error(current_idx)
                    continue
                break
            except Exception:
                if attempt < max_attempts - 1:
                    client, current_idx = await self.key_manager.rotate_on_error(current_idx)
                    continue
                break

        fallback_text = STATIC_FAQ_FALLBACK.get(crop_type.upper(), STATIC_FAQ_FALLBACK["ALL"])
        return fallback_text, "FALLBACK_FAQ"
