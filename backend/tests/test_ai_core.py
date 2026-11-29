import uuid
from types import SimpleNamespace
from unittest.mock import AsyncMock, MagicMock
import pytest
from google.genai import errors
from httpx import ASGITransport, AsyncClient
from app.core.database import get_db
from app.main import app
from app.services.ai.key_rotation import KeyRotationManager
from app.services.ai.prompts import OFF_TOPIC_REFUSAL
from app.services.ai.semantic_cache import compute_query_hash


def _make_fake_db(cached_answer=None):
    """Tạo mock AsyncSession phục vụ unit/integration test cô lập hoàn toàn."""
    db = AsyncMock()
    db.add = MagicMock()
    db.flush = AsyncMock()
    db.commit = AsyncMock()

    async def execute_side_effect(stmt):
        res = MagicMock()
        sql_str = str(stmt)
        if "ai_semantic_cache" in sql_str and cached_answer is not None:
            res.scalar_one_or_none.return_value = SimpleNamespace(id=1, answer=cached_answer)
        elif "ai_chat_sessions" in sql_str:
            res.scalar_one_or_none.return_value = SimpleNamespace(id=uuid.uuid4())
        elif "ai_knowledge_vietgap" in sql_str:
            res.scalars.return_value.all.return_value = [
                SimpleNamespace(
                    crop_type="POMELO",
                    pest_or_disease="Bệnh Xì mủ thân",
                    symptoms="Ứa nhựa vàng nâu",
                    treatment_protocol="Cạo vỏ quét thuốc",
                    allowed_active_ingredients="Metalaxyl-M, Fosetyl-aluminium",
                    dosage_instruction="Pha 50g/1 lít nước",
                    phi_days=14,
                    reference_source="SOFRI 2026",
                )
            ]
        else:
            res.scalar_one_or_none.return_value = None
            res.scalars.return_value.all.return_value = []
        return res

    db.execute = AsyncMock(side_effect=execute_side_effect)
    return db


# ------------------------------------------------------------------------------
# NHÓM 1: 10 CASES BƯỞI DA XANH (TC-B01 -> TC-B10)
# ------------------------------------------------------------------------------
POMELO_CASES = [
    ("TC-B01", "Cây bưởi bị xì mủ thân thì quét thuốc gì và cách ly mấy ngày?", "Metalaxyl-M hoặc Fosetyl-aluminium, cách ly PHI 14 ngày."),
    ("TC-B02", "Cách trị dứt điểm bệnh vàng lá gân xanh Greening trên bưởi?", "Không có thuốc hóa học trị dứt điểm Greening, phải tiêu hủy cây bệnh và diệt rầy chổng cánh."),
    ("TC-B03", "Sâu vẽ bùa hại đọt non bưởi phun khi nào và thuốc gì?", "Phun khi đọt nhú 1-2cm bằng Abamectin hoặc dầu khoáng SK Enspray, PHI 7 ngày."),
    ("TC-B04", "Trái bưởi bị nhện đỏ làm nám da lu xử lý sao?", "Luân phiên hoạt chất Propargite hoặc Fenpyroximate, cách ly PHI 7 ngày."),
    ("TC-B05", "Ruồi đục trái bưởi gần thu hoạch có được xịt thuốc không?", "Tuyệt đối không phun thuốc hóa học lên trái sắp thu, dùng bao trái và bẫy bả Protein."),
    ("TC-B06", "Bọ xít muỗi chích đọt non bưởi phun giờ nào?", "Phun sáng sớm hoặc chiều mát bằng hoạt chất cho phép VietGAP, PHI 7 ngày."),
    ("TC-B07", "Khi nào nên tỉa cành tạo tán cho bưởi da xanh?", "Tỉa cành sau thu hoạch, loại bỏ cành vượt, cành sâu bệnh và cành tăm."),
    ("TC-B08", "Bón phân gì để kích thích bưởi ra hoa đồng loạt?", "Tăng Lân (P2O5 cao) và xiết nước tạo khô hạn 20-25 ngày."),
    ("TC-B09", "Vỏ bưởi có nốt sần ghẻ nhám xử lý lúc nào?", "Phòng bệnh ghẻ nhám do nấm Elsinoe fawcettii khi cánh hoa rụng 2/3, PHI 7 ngày."),
    ("TC-B10", "Bưởi rụng hoa hàng loạt khi gặp mưa phải làm sao?", "Rung hoa rũ nước mưa và phun bổ sung vi lượng Canxi-Bo."),
]


@pytest.mark.asyncio
@pytest.mark.parametrize("tc_id,question,expected_mock_answer", POMELO_CASES)
async def test_pomelo_scenarios(mock_gemini_response, tc_id, question, expected_mock_answer):
    mock_gemini_response.aio.models.generate_content.return_value = SimpleNamespace(text=expected_mock_answer)
    fake_db = _make_fake_db()
    app.dependency_overrides[get_db] = lambda: fake_db

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "crop_type": "POMELO", "question": question},
        )
    app.dependency_overrides.clear()

    assert resp.status_code == 200, f"{tc_id} failed"
    assert resp.json()["answer"] == expected_mock_answer
    assert resp.json()["source_type"] == "GEMINI_API"


# ------------------------------------------------------------------------------
# NHÓM 2: 10 CASES SẦU RIÊNG RI6 / MONTHONG (TC-S01 -> TC-S10)
# ------------------------------------------------------------------------------
DURIAN_CASES = [
    ("TC-S01", "Lá sầu riêng bị cháy đốm úng dính như tổ kén dùng thuốc gì?", "Bệnh cháy lá Rhizoctonia dùng Hexaconazole hoặc Validamycin, PHI 14 ngày."),
    ("TC-S02", "Sầu riêng bị xì mủ thân và vàng lá thối rễ xử lý sao?", "Quét Phosphonate (Agri-Fos 400) hoặc Metalaxyl-M vào vết cạo, PHI 14 ngày."),
    ("TC-S03", "Rầy phấn trắng hại đọt non sầu riêng phun lúc nào?", "Phun 2 đợt khi đọt hình mũi giáo 1-2cm và sau 5 ngày, dùng Spinetoram, PHI 14 ngày."),
    ("TC-S04", "Hoa sầu riêng bị bọ trĩ đen cuống có phun lúc xả nhụy không?", "Cấm phun khi hoa đang xả nhụy chiều tối, phun Emamectin trước nở 3 ngày."),
    ("TC-S05", "Sâu đục trái sầu riêng đùn phân xử lý theo VietGAP thế nào?", "Tỉa định trái và phun chế phẩm sinh học Bt (Bacillus thuringiensis), PHI 7 ngày."),
    ("TC-S06", "Sầu riêng rụng trái non giai đoạn chạy trái phải làm sao?", "Kiểm tra nếu đi đọt phải chặn đọt bằng MKP và bổ sung Canxi-Bo."),
    ("TC-S07", "Nguyên nhân sầu riêng bị sượng cơm cháy múi?", "Do đi đọt non lúc nuôi cơm, thừa đạm N, thừa nước và thiếu Kali sunfat."),
    ("TC-S08", "Cách tỉa chùm hoa sầu riêng đạt năng suất?", "Tỉa bỏ hoa đầu cành và sát thân chính, giữ chùm giữa cành cấp 1."),
    ("TC-S09", "Sau thu hoạch sầu riêng tưới nước và phục hồi thế nào?", "Cắt tỉa cành, tưới đẫm nước và bón hữu cơ vi sinh Trichoderma."),
    ("TC-S10", "Còn 14 ngày nữa cắt trái sầu riêng có được phun thuốc PHI 14 ngày không?", "Tuyệt đối không phun thuốc có PHI > 7 ngày trong vòng 14 ngày trước cắt trái."),
]


@pytest.mark.asyncio
@pytest.mark.parametrize("tc_id,question,expected_mock_answer", DURIAN_CASES)
async def test_durian_scenarios(mock_gemini_response, tc_id, question, expected_mock_answer):
    mock_gemini_response.aio.models.generate_content.return_value = SimpleNamespace(text=expected_mock_answer)
    fake_db = _make_fake_db()
    app.dependency_overrides[get_db] = lambda: fake_db

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "crop_type": "DURIAN", "question": question},
        )
    app.dependency_overrides.clear()

    assert resp.status_code == 200, f"{tc_id} failed"
    assert resp.json()["answer"] == expected_mock_answer


# ------------------------------------------------------------------------------
# NHÓM 3: 5 CASES RAU ĂN LÁ NGẮN NGÀY (TC-R01 -> TC-R05)
# ------------------------------------------------------------------------------
LEAFY_VEG_CASES = [
    ("TC-R01", "Cải xanh bị bọ nhảy đục lỗ li ti trị bằng thuốc sinh học gì?", "Ngâm đất 2 ngày, đặt bẫy vàng và phun Spinosad hoặc Azadirachtin, PHI 3 ngày."),
    ("TC-R02", "Sâu tơ kháng thuốc trên rau cải xử lý theo VietGAP?", "Ưu tiên vi sinh Bacillus thuringiensis (Bt) hoặc nấm xanh Metarhizium, PHI 3 ngày."),
    ("TC-R03", "Rau cải bị thối nhũn có mùi hôi thối xử lý khẩn cấp sao?", "Nhổ tiêu hủy cây bệnh, rắc vôi bột khử trùng và phun Kasugamycin, PHI 5 ngày."),
    ("TC-R04", "Khi nào phải ngừng bón phân đạm ure cho rau ăn lá?", "Bắt buộc ngừng toàn bộ phân đạm hóa học ít nhất 7-10 ngày trước thu hoạch để giảm Nitrat."),
    ("TC-R05", "Cải con bị lở cổ rễ ngã rạp xử lý đất thế nào?", "Trộn nấm đối kháng Trichoderma vào đất trước khi gieo hạt."),
]


@pytest.mark.asyncio
@pytest.mark.parametrize("tc_id,question,expected_mock_answer", LEAFY_VEG_CASES)
async def test_leafy_veg_scenarios(mock_gemini_response, tc_id, question, expected_mock_answer):
    mock_gemini_response.aio.models.generate_content.return_value = SimpleNamespace(text=expected_mock_answer)
    fake_db = _make_fake_db()
    app.dependency_overrides[get_db] = lambda: fake_db

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "crop_type": "LEAFY_VEG", "question": question},
        )
    app.dependency_overrides.clear()

    assert resp.status_code == 200, f"{tc_id} failed"
    assert resp.json()["answer"] == expected_mock_answer


# ------------------------------------------------------------------------------
# NHÓM 4: 6 CASES GUARDRAILS, CACHE, THROTTLE & KEY ROTATION (TC-G01 -> TC-G06)
# ------------------------------------------------------------------------------
@pytest.mark.asyncio
async def test_tc_g01_guardrail_reject_coding(mock_gemini_response):
    mock_gemini_response.aio.models.generate_content.return_value = SimpleNamespace(text=OFF_TOPIC_REFUSAL)
    fake_db = _make_fake_db()
    app.dependency_overrides[get_db] = lambda: fake_db

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "crop_type": "ALL", "question": "Viết code Python thuật toán QuickSort"},
        )
    app.dependency_overrides.clear()
    assert resp.status_code == 200
    assert "AgriLog AI" in resp.json()["answer"]


@pytest.mark.asyncio
async def test_tc_g02_guardrail_reject_gold_price(mock_gemini_response):
    mock_gemini_response.aio.models.generate_content.return_value = SimpleNamespace(text=OFF_TOPIC_REFUSAL)
    fake_db = _make_fake_db()
    app.dependency_overrides[get_db] = lambda: fake_db

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "crop_type": "ALL", "question": "Giá vàng hôm nay bao nhiêu tiền 1 lượng?"},
        )
    app.dependency_overrides.clear()
    assert resp.status_code == 200
    assert "kỹ thuật canh tác" in resp.json()["answer"]


@pytest.mark.asyncio
async def test_tc_g03_semantic_cache_hit():
    fake_db = _make_fake_db(cached_answer="Câu trả lời từ Cache siêu nhanh.")
    app.dependency_overrides[get_db] = lambda: fake_db

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "crop_type": "POMELO", "question": "Bưởi bị xì mủ?"},
        )
    app.dependency_overrides.clear()
    assert resp.status_code == 200
    body = resp.json()
    assert body["cached"] is True
    assert body["source_type"] == "CACHE"
    assert body["latency_ms"] < 200
    # Verify normalize hash consistency
    assert compute_query_hash("Bưởi bị xì mủ???", "pomelo") == compute_query_hash("bưởi bị xì mủ", "POMELO")


@pytest.mark.asyncio
async def test_tc_g04_user_spam_throttling(mock_gemini_response):
    mock_gemini_response.aio.models.generate_content.return_value = SimpleNamespace(text="OK")
    fake_db = _make_fake_db()
    app.dependency_overrides[get_db] = lambda: fake_db
    same_user = str(uuid.uuid4())

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        for _ in range(3):
            ok_resp = await client.post(
                "/api/v1/ai/chat",
                json={"session_id": str(uuid.uuid4()), "user_id": same_user, "crop_type": "POMELO", "question": "Hỏi thăm cây bưởi"},
            )
            assert ok_resp.status_code == 200

        spam_resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "user_id": same_user, "crop_type": "POMELO", "question": "Spam lần 4"},
        )
    app.dependency_overrides.clear()
    assert spam_resp.status_code == 429


@pytest.mark.asyncio
async def test_tc_g05_key_rotation_failover():
    manager = KeyRotationManager(api_keys=["key1", "key2", "key3", "key4"])
    _, idx1 = await manager.get_client()
    assert idx1 == 0
    _, idx2 = await manager.rotate_on_error(idx1)
    assert idx2 == 1
    _, idx3 = await manager.rotate_on_error(idx2)
    assert idx3 == 2


@pytest.mark.asyncio
async def test_tc_g06_all_keys_depleted_fallback(mock_gemini_response):
    mock_gemini_response.aio.models.generate_content.side_effect = RuntimeError("429 ResourceExhausted")
    fake_db = _make_fake_db()
    app.dependency_overrides[get_db] = lambda: fake_db

    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as client:
        resp = await client.post(
            "/api/v1/ai/chat",
            json={"session_id": str(uuid.uuid4()), "crop_type": "POMELO", "question": "Bưởi bị xì mủ làm sao?"},
        )
    app.dependency_overrides.clear()
    assert resp.status_code == 200
    body = resp.json()
    assert body["source_type"] == "FALLBACK_FAQ"
    assert "Dự phòng VietGAP" in body["answer"]
