import io
import pytest
from httpx import ASGITransport, AsyncClient
from PIL import Image
from app.main import app
from app.services.ai.exif_service import ExifService
from app.services.ai.vision_stub import VisionDiseaseDetector


def _create_test_image_bytes(with_exif: bool = False) -> bytes:
    img = Image.new("RGB", (400, 300), color="green")
    buf = io.BytesIO()
    if with_exif:
        exif = img.getexif()
        exif[306] = "2026:11:29 08:30:15"  # DateTime
        exif[271] = "Apple"  # Make
        exif[272] = "iPhone 13"  # Model
        # GPS IFD (34853) - Pillow 12 expects floats or IFDRational
        exif[34853] = {
            1: "N",
            2: (10.0, 57.0, 26.64),  # ~10.9574
            3: "E",
            4: (106.0, 50.0, 33.72),  # ~106.8427
        }
        img.save(buf, format="JPEG", exif=exif.tobytes())
    else:
        img.save(buf, format="JPEG")
    return buf.getvalue()


def test_exif_extract_without_metadata():
    raw = _create_test_image_bytes(with_exif=False)
    meta = ExifService.extract_metadata(raw)
    assert meta["has_exif"] is False
    assert meta["latitude"] is None
    assert meta["longitude"] is None


def test_exif_extract_with_gps_and_timestamp():
    raw = _create_test_image_bytes(with_exif=True)
    meta = ExifService.extract_metadata(raw)
    assert meta["has_exif"] is True
    assert meta["device_make"] == "Apple"
    assert meta["device_model"] == "iPhone 13"
    assert meta["captured_at"] is not None
    assert abs(meta["latitude"] - 10.9574) < 0.01
    assert abs(meta["longitude"] - 106.8427) < 0.01


def test_compress_to_webp():
    raw = _create_test_image_bytes(with_exif=False)
    webp_bytes = ExifService.compress_to_webp(raw)
    compressed_img = Image.open(io.BytesIO(webp_bytes))
    assert compressed_img.format == "WEBP"


@pytest.mark.asyncio
async def test_media_extract_exif_endpoint():
    raw = _create_test_image_bytes(with_exif=True)
    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/media/extract-exif",
            files={"file": ("field.jpg", raw, "image/jpeg")},
        )
    assert resp.status_code == 200
    body = resp.json()
    assert body["success"] is True
    assert body["has_exif"] is True
    assert body["data"]["device_model"] == "iPhone 13"


@pytest.mark.asyncio
async def test_mon2_vision_stub_bridge():
    img = Image.new("RGB", (640, 480), color="yellow")
    detector = VisionDiseaseDetector()
    results = await detector.detect_disease(img)
    assert len(results) == 1
    assert "disease_name" in results[0]
    assert len(results[0]["bbox"]) == 4
