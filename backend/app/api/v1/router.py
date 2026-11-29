from fastapi import APIRouter
from app.api.v1.endpoints import ai_chat, media

api_router = APIRouter()
api_router.include_router(media.router, prefix="/media", tags=["Media & EXIF"])
api_router.include_router(ai_chat.router, prefix="/ai", tags=["AI Assistant"])
