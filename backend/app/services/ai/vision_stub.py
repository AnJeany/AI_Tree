from typing import Any, Dict, List
from PIL import Image


class VisionDiseaseDetector:
    """
    Môn 2 Extension Bridge: Nhận diện sâu bệnh qua ảnh bằng YOLOv8.
    Sử dụng trực tiếp PIL.Image (Pillow) làm input, không cần OpenCV.
    """

    def __init__(self, weights_path: str = "models/yolov8_agrilog.pt"):
        self.weights_path = weights_path

    async def detect_disease(self, image: Image.Image) -> List[Dict[str, Any]]:
        """
        Môn 1: Chế độ Stub trả về cấu trúc chuẩn.
        Môn 2: Thay bằng `results = self.model(image)`.
        """
        width, height = image.size
        return [
            {
                "disease_name": "Phytophthora sp. (Xì mủ)",
                "confidence": 0.94,
                "bbox": [0, 0, min(width, 320), min(height, 320)],
                "crop_type": "POMELO",
            }
        ]
