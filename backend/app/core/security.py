import time
from collections import defaultdict, deque
from fastapi import HTTPException, status


class RateLimiter:
    """Chặn spam theo user_id/session_id: tối đa max_requests trong window_seconds."""

    def __init__(self, max_requests: int = 3, window_seconds: int = 60):
        self.max_requests = max_requests
        self.window_seconds = window_seconds
        self._requests: dict[str, deque[float]] = defaultdict(deque)

    def check_rate_limit(self, key: str) -> None:
        now = time.monotonic()
        bucket = self._requests[key]

        while bucket and (now - bucket[0]) > self.window_seconds:
            bucket.popleft()

        if len(bucket) >= self.max_requests:
            raise HTTPException(
                status_code=status.HTTP_429_TOO_MANY_REQUESTS,
                detail="Bạn đã gửi câu hỏi quá nhanh (tối đa 3 câu/phút). Vui lòng đợi ít phút.",
            )
        bucket.append(now)

    def reset(self) -> None:
        self._requests.clear()


chat_rate_limiter = RateLimiter(max_requests=3, window_seconds=60)
