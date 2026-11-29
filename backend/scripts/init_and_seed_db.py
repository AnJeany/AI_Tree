import asyncio
import os
import sys
from pathlib import Path
from sqlalchemy import text

# Thêm thư mục backend vào PYTHONPATH
BACKEND_DIR = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(BACKEND_DIR))

from app.core.database import Base, engine, AsyncSessionLocal
import app.models.ai  # noqa: F401 - Đăng ký models với Base.metadata


async def init_and_seed() -> None:
    """Tạo 5 bảng AI trên PostgreSQL và nạp dữ liệu VietGAP 2026."""
    print("Đang kết nối Neon PostgreSQL để tạo bảng...")
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.create_all)
    print("Tạo 5 bảng AI thành công!")

    seed_file = BACKEND_DIR.parent / "docs" / "vietgap" / "seed_vietgap_knowledge_2026.sql"
    if not seed_file.exists():
        raise FileNotFoundError(f"Không tìm thấy file seed SQL: {seed_file}")

    raw_sql = seed_file.read_text(encoding="utf-8")

    # Sử dụng driver connection của asyncpg để chạy toàn bộ script SQL nhiều lệnh
    async with engine.begin() as conn:
        raw_conn = await conn.get_raw_connection()
        await raw_conn.driver_connection.execute(raw_sql)

    async with AsyncSessionLocal() as session:
        count = (await session.execute(text("SELECT COUNT(*) FROM ai_knowledge_vietgap"))).scalar()
        print(f"Đã nạp dữ liệu VietGAP 2026 thành công! Tổng số bản ghi: {count}")

    await engine.dispose()


if __name__ == "__main__":
    os.chdir(BACKEND_DIR)
    asyncio.run(init_and_seed())
