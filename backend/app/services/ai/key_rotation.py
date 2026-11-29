import asyncio
from typing import List, Optional, Tuple
from google import genai
from app.core.config import get_settings


class KeyRotationManager:
    """Quản lý xoay vòng 4 Gemini API Keys theo Round-Robin an toàn bất đồng bộ."""

    def __init__(self, api_keys: Optional[List[str]] = None):
        settings = get_settings()
        self.keys: List[str] = api_keys if api_keys is not None else settings.gemini_keys
        self.current_idx: int = 0
        self._lock = asyncio.Lock()

    async def get_client(self) -> Tuple[genai.Client, int]:
        """Lấy Gemini client tại vị trí con trỏ hiện tại."""
        if not self.keys:
            raise RuntimeError("Không tìm thấy GEMINI_API_KEY nào trong biến môi trường.")
        async with self._lock:
            idx = self.current_idx
            client = genai.Client(api_key=self.keys[idx])
            return client, idx

    async def rotate_on_error(self, failed_idx: int) -> Tuple[genai.Client, int]:
        """Chuyển sang key kế tiếp nếu key hiện tại bị lỗi 429 hoặc lỗi mạng."""
        if not self.keys:
            raise RuntimeError("Không tìm thấy GEMINI_API_KEY nào trong biến môi trường.")
        async with self._lock:
            if self.current_idx == failed_idx:
                self.current_idx = (self.current_idx + 1) % len(self.keys)
            idx = self.current_idx
            client = genai.Client(api_key=self.keys[idx])
            return client, idx


key_rotation_manager = KeyRotationManager()
