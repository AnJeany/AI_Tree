from fastapi import APIRouter, File, HTTPException, UploadFile, status
from app.schemas.ai import ExifData, ExifExtractResponse
from app.services.ai.exif_service import ExifService

router = APIRouter()

ALLOWED_IMAGE_TYPES = {"image/jpeg", "image/jpg", "image/png", "image/webp", "image/heic"}


@router.post("/extract-exif", response_model=ExifExtractResponse)
async def extract_exif(file: UploadFile = File(...)):
    """Trích xuất tọa độ GPS, thời gian chụp và thiết bị từ ảnh thực địa."""
    if file.content_type and file.content_type.lower() not in ALLOWED_IMAGE_TYPES:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"Định dạng ảnh không hỗ trợ: {file.content_type}",
        )

    image_bytes = await file.read()
    if not image_bytes:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="File ảnh trống.",
        )

    try:
        metadata = ExifService.extract_metadata(image_bytes)
    except Exception as exc:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"Không thể đọc file ảnh hợp lệ: {exc}",
        ) from exc

    return ExifExtractResponse(
        success=True,
        has_exif=metadata["has_exif"],
        data=ExifData(
            latitude=metadata["latitude"],
            longitude=metadata["longitude"],
            captured_at=metadata["captured_at"],
            device_make=metadata["device_make"],
            device_model=metadata["device_model"],
        ),
        message="Trích xuất metadata thành công" if metadata["has_exif"] else "Ảnh không có dữ liệu EXIF",
    )
