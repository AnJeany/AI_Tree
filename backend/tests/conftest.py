import sys
from pathlib import Path
from unittest.mock import AsyncMock, MagicMock, patch
import pytest

BACKEND_DIR = Path(__file__).resolve().parent.parent
if str(BACKEND_DIR) not in sys.path:
    sys.path.insert(0, str(BACKEND_DIR))

from app.core.security import chat_rate_limiter


@pytest.fixture(autouse=True)
def reset_rate_limiter():
    """Đảm bảo rate limiter sạch trước mỗi test."""
    chat_rate_limiter.reset()
    yield
    chat_rate_limiter.reset()


@pytest.fixture
def mock_gemini_response():
    """Mock google.genai.Client để chạy tự động toàn bộ 31 test cases không tốn quota."""
    with patch("app.services.ai.key_rotation.genai.Client") as mock_client_cls:
        instance = MagicMock()
        instance.aio.models.generate_content = AsyncMock()
        mock_client_cls.return_value = instance
        yield instance
