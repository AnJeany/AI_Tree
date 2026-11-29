import io
from datetime import datetime
from typing import Any, Dict, Optional
from PIL import ExifTags, Image, ImageOps


class ExifService:
    """Dịch vụ xử lý ảnh thực địa thống nhất dùng Pillow (PIL)."""

    @staticmethod
    def _convert_to_degrees(value: Any) -> float:
        """Chuyển đổi tọa độ GPS DMS (Degrees, Minutes, Seconds) sang Decimal."""
        d = float(value[0])
        m = float(value[1])
        s = float(value[2])
        return round(d + (m / 60.0) + (s / 3600.0), 6)

    @classmethod
    def extract_metadata(cls, image_bytes: bytes) -> Dict[str, Any]:
        """Trích xuất GPS, thời gian chụp và thông tin thiết bị từ bytes ảnh."""
        image = Image.open(io.BytesIO(image_bytes))
        exif = image.getexif()

        if not exif:
            return {
                "has_exif": False,
                "latitude": None,
                "longitude": None,
                "captured_at": None,
                "device_make": None,
                "device_model": None,
            }

        named_tags = {ExifTags.TAGS.get(k, k): v for k, v in exif.items()}

        # Pillow 10+ hỗ trợ get_ifd cho GPSInfo (IFD 34853)
        gps_raw = None
        try:
            gps_raw = exif.get_ifd(ExifTags.IFD.GPSInfo)
        except Exception:
            gps_raw = named_tags.get("GPSInfo")

        lat: Optional[float] = None
        lon: Optional[float] = None

        if isinstance(gps_raw, dict) and gps_raw:
            gps_data = {ExifTags.GPSTAGS.get(k, k): v for k, v in gps_raw.items()}
            if "GPSLatitude" in gps_data and "GPSLatitudeRef" in gps_data:
                lat = cls._convert_to_degrees(gps_data["GPSLatitude"])
                if str(gps_data["GPSLatitudeRef"]).upper() == "S":
                    lat = -lat
            if "GPSLongitude" in gps_data and "GPSLongitudeRef" in gps_data:
                lon = cls._convert_to_degrees(gps_data["GPSLongitude"])
                if str(gps_data["GPSLongitudeRef"]).upper() == "W":
                    lon = -lon

        captured_at: Optional[datetime] = None
        dt_str = named_tags.get("DateTimeOriginal") or named_tags.get("DateTime")
        if dt_str:
            try:
                captured_at = datetime.strptime(str(dt_str), "%Y:%m:%d %H:%M:%S")
            except ValueError:
                captured_at = None

        has_gps = lat is not None and lon is not None
        return {
            "has_exif": has_gps or (captured_at is not None),
            "latitude": lat,
            "longitude": lon,
            "captured_at": captured_at,
            "device_make": str(named_tags.get("Make")).strip() if named_tags.get("Make") else None,
            "device_model": str(named_tags.get("Model")).strip() if named_tags.get("Model") else None,
        }

    @staticmethod
    def compress_to_webp(image_bytes: bytes, quality: int = 85, max_size: tuple[int, int] = (1280, 1280)) -> bytes:
        """Tự động xoay đúng chiều EXIF, resize và nén ảnh sang WebP tiết kiệm băng thông."""
        image = Image.open(io.BytesIO(image_bytes))
        image = ImageOps.exif_transpose(image)
        if image.mode in ("RGBA", "P"):
            image = image.convert("RGB")
        image.thumbnail(max_size)
        out_buffer = io.BytesIO()
        image.save(out_buffer, format="WEBP", quality=quality)
        return out_buffer.getvalue()
