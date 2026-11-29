-- ==============================================================================
-- SEED DATA: CƠ SỞ TRI THỨC NÔNG NGHIỆP CHUẨN VIETGAP 2026 CHO 3 CÂY TRỒNG
-- Phục vụ RAG Context Injection & Trợ lý Kỹ sư Nông nghiệp (AgriLog AI)
-- Cập nhật: 2026 (Theo danh mục Cục Trồng trọt & BVTV mới nhất)
-- ==============================================================================

TRUNCATE TABLE ai_knowledge_vietgap RESTART IDENTITY CASCADE;

-- ------------------------------------------------------------------------------
-- 1. BƯỞI DA XANH (CROP_TYPE: 'POMELO')
-- ------------------------------------------------------------------------------

INSERT INTO ai_knowledge_vietgap 
(crop_type, pest_or_disease, symptoms, treatment_protocol, allowed_active_ingredients, dosage_instruction, phi_days, reference_source)
VALUES
(
    'POMELO',
    'Bệnh Xì mủ thân, thối rễ (Phytophthora)',
    'Vỏ thân ở gốc gần mặt đất bị sũng nước, thối nâu, nứt vỏ ứa nhựa mủ vàng hổ phách chuyển sang nâu đỏ. Rễ tơ thối đen, lá vàng úa rụng hàng loạt.',
    'Dọn sạch gốc và rãnh thoát nước. Dùng dao bén cạo sạch toàn bộ lớp vỏ thối nâu đến phần gỗ lành, để ráo rồi quét thuốc đậm đặc vào vết thương. Tưới rễ bằng chế phẩm sinh học.',
    'Metalaxyl-M (Ridomil Gold), Fosetyl-aluminium (Aliette), Trichoderma viride',
    'Quét thân: Pha 50g thuốc trong 1 lít nước quét đẫm vết cạo. Tưới gốc: Pha 20g/10 lít nước tưới quanh tán.',
    14,
    'Viện Cây ăn quả Miền Nam (SOFRI) & Cục BVTV 2026'
),
(
    'POMELO',
    'Bệnh Vàng lá gân xanh (Huanglongbing - Greening)',
    'Phiến lá vàng loang lổ nhưng gân lá vẫn giữ màu xanh đậm, lá dày giòn dựng đứng tai thỏ. Trái nhỏ vẹo vọ, tâm lệch, hạt lép đen.',
    'BỆNH KHÔNG CÓ THUỐC HÓA HỌC CHỮA ĐƯỢC. Phải đào gốc tiêu hủy cây bệnh để bảo vệ vườn. Phòng ngừa triệt để rầy chổng cánh bằng dầu khoáng hoặc thuốc sinh học khi cây nhú đọt non.',
    'Dầu khoáng nông nghiệp SK Enspray 99EC, Abamectin',
    'Pha dầu khoáng 50ml/bình 20 lít nước hoặc Abamectin theo liều nhà sản xuất, phun ướt đều 2 mặt lá khi đọt nhú 1-2cm.',
    7,
    'Viện Cây ăn quả Miền Nam (SOFRI) 2026'
),
(
    'POMELO',
    'Sâu vẽ bùa hại đọt non (Phyllocnistis citrella)',
    'Sâu non đục đường hầm ngoằn ngoèo màu trắng bạc dưới biểu bì lá non làm lá cong queo, biến dạng, tạo vết thương cho vi khuẩn xâm nhập.',
    'Tỉa cành tạo tán đồng loạt để cây ra đọt tập trung. Phun thuốc bảo vệ đọt non ngay khi búp đọt vừa nhú dài từ 1 đến 2 cm (nhú hình mũi giáo).',
    'Abamectin, Emamectin benzoate, Dầu khoáng SK Enspray 99EC',
    'Pha Abamectin 10ml/bình 16 lít nước, phun đẫm đọt non vào sáng sớm hoặc chiều mát.',
    7,
    'Sở NN&PTNT Đồng Nai 2026'
),
(
    'POMELO',
    'Nhện đỏ gây nám trái (Panonychus citri)',
    'Mặt trên lá có các chấm trắng li ti mất màu xanh bóng, trái bị nám da lu, da cám xù xì mất giá trị xuất khẩu.',
    'Tưới nước áp lực cao rửa trôi nhện trong mùa khô. Phun thuốc đặc trị nhện và luân phiên hoạt chất tránh hiện tượng lờn thuốc.',
    'Propargite, Fenpyroximate, Diafenthiuron',
    'Pha 15-20ml/bình 16 lít, phun kỹ mặt dưới lá và toàn bộ bề mặt chùm quả.',
    7,
    'Cục Bảo vệ Thực vật 2026'
),
(
    'POMELO',
    'Ruồi đục trái (Bactrocera dorsalis)',
    'Quả bưởi có vết chích nhỏ bằng đầu kim, xung quanh vết chích mềm ủng nước, quả chín ép và rụng non, bên trong có giòi đục.',
    'CẤM PHUN THUỐC LÊN TRÁI SẮP THU HOẠCH. Tiến hành bao trái bưởi bằng túi chuyên dụng khi trái to bằng quả cam. Treo bẫy bả Protein thủy phân hoặc bẫy bả Methyl Eugenol dẫn dụ ruồi đực.',
    'Bả Protein thủy phân (Ento-Pro), Bẫy Vizubon-D (Methyl Eugenol)',
    'Treo bẫy quanh vườn cách nhau 20m, chiều cao 1.5m nơi râm mát. Phun bả protein thành điểm nhỏ dưới tán lá.',
    0,
    'Tiêu chuẩn xuất khẩu Hoa Kỳ - Cục Trồng trọt 2026'
);

-- ------------------------------------------------------------------------------
-- 2. SẦU RIÊNG RI6 / MONTHONG (CROP_TYPE: 'DURIAN')
-- ------------------------------------------------------------------------------

INSERT INTO ai_knowledge_vietgap 
(crop_type, pest_or_disease, symptoms, treatment_protocol, allowed_active_ingredients, dosage_instruction, phi_days, reference_source)
VALUES
(
    'DURIAN',
    'Bệnh Xì mủ, thối trái sầu riêng (Phytophthora palmivora)',
    'Vỏ thân ứa nhựa mủ đỏ sẫm nâu đen; trái bị thối nâu ủng nước từ đít trái hoặc điểm tiếp xúc giữa các trái, có tơ nấm trắng bao phủ khi trời ẩm.',
    'Tỉa chùm trái thông thoáng để tối đa 1-2 trái/chùm. Cạo sạch vết nứt thân rồi quét thuốc đậm đặc. Sục thuốc vào vùng rễ tơ chống thối rễ.',
    'Phosphonate (Agri-Fos 400), Metalaxyl-M, Dimethomorph',
    'Quét thân: Agri-Fos 400 pha tỷ lệ 1:1 với nước. Phun trái: Dimethomorph 20g/bình 16 lít nước.',
    14,
    'Sổ tay quản lý dịch hại vùng trồng sầu riêng xuất khẩu 2026'
),
(
    'DURIAN',
    'Bệnh Cháy lá chết ngọn (Rhizoctonia solani)',
    'Các đốm ủng nước loang lổ trên phiến lá, tơ nấm trắng liên kết các lá lại với nhau như tổ sâu róm, sau đó lá khô rụi và rụng trơ cành.',
    'Thu gom lá bệnh đem tiêu hủy. Phun thuốc diệt nấm ướt đều 2 mặt lá và tán cây khi bệnh mới chớm.',
    'Validamycin, Hexaconazole, Azoxystrobin',
    'Pha Hexaconazole 25-30ml/bình 25 lít nước, phun lặp lại sau 7 ngày nếu áp lực bệnh cao.',
    14,
    'Cục Bảo vệ Thực vật 2026'
),
(
    'DURIAN',
    'Rầy phấn trắng hại đọt (Allocaridara malayensis)',
    'Lá non mới nhú bị chích hút làm khô cháy, rụng lá trơ cành chổi sà, tiết dịch mật ngọt kích thích nấm bồ hóng phát triển đen tán lá.',
    'Phun thuốc 2 đợt: Đợt 1 khi đọt vừa nhú hình mũi giáo (1-2cm), đợt 2 sau đó 5 ngày khi đọt mở lá lụa.',
    'Spinetoram, Abamectin, Thiamethoxam, Pymetrozine',
    'Pha Spinetoram hoặc Thiamethoxam theo nồng độ khuyến cáo nhà sản xuất, kết hợp chất bám dính.',
    14,
    'Cục Trồng trọt & BVTV 2026'
),
(
    'DURIAN',
    'Bọ trĩ hại hoa và trái non (Thrips spp.)',
    'Cuống hoa và cánh hoa bị chích hút thối đen rụng hàng loạt, trái non bị sần sùi "da cám" quanh cuống.',
    'Phun phòng ngừa trước khi hoa xả nhụy 3 ngày. CẤM PHUN KHI HOA ĐANG XẢ NHỤY THỤ PHẤN (từ 17h00 đến 21h00 đêm).',
    'Emamectin benzoate, Spinosad',
    'Pha Emamectin 10g/bình 20 lít nước, phun lúc chiều mát trước giai đoạn nở hoa rộ.',
    7,
    'Sở NN&PTNT Đồng Nai 2026'
),
(
    'DURIAN',
    'Sâu đục trái sầu riêng (Conogethes punctiferalis)',
    'Lỗ đục trên vỏ trái có phân sâu đùn ra ngoài màu nâu đen, làm thối múi bên trong.',
    'Tỉa định trái sớm không để các quả cọ sát nhau. Phun chế phẩm sinh học vi khuẩn Bt từ tuần thứ 4 sau khi đậu trái.',
    'Bacillus thuringiensis (Bt), Emamectin benzoate',
    'Pha chế phẩm vi sinh Bt 30g/bình 16 lít nước, phun định kỳ 10 ngày/lần.',
    7,
    'Quy chuẩn VietGAP sầu riêng 2026'
);

-- ------------------------------------------------------------------------------
-- 3. RAU ĂN LÁ NGẮN NGÀY (CROP_TYPE: 'LEAFY_VEG')
-- ------------------------------------------------------------------------------

INSERT INTO ai_knowledge_vietgap 
(crop_type, pest_or_disease, symptoms, treatment_protocol, allowed_active_ingredients, dosage_instruction, phi_days, reference_source)
VALUES
(
    'LEAFY_VEG',
    'Bọ nhảy sọc cong (Phyllotreta striolata)',
    'Lá cải bị cắn lổ chỗ thủng li ti như kim châm, ấu trùng cắn rễ làm cây héo vàng còi cọc.',
    'Cày phơi ải đất 5-7 ngày hoặc ngâm ngập nước ruộng rau 2 ngày diệt nhộng. Đặt bẫy dính màu vàng trên luống. Phun hoạt chất sinh học.',
    'Spinosad (Success 25SC), Azadirachtin (tinh dầu neem), Dinotefuran',
    'Pha Spinosad 15ml/bình 16 lít nước, phun vào sáng sớm hoặc chiều mát.',
    3,
    'Viện Nghiên cứu Rau quả & Cục BVTV 2026'
),
(
    'LEAFY_VEG',
    'Sâu tơ hại rau cải (Plutella xylostella)',
    'Sâu ăn mặt dưới lá để lại lớp biểu bì mỏng trong suốt như cửa sổ màng lụa, mật độ cao ăn trụi lá chỉ còn gân.',
    'Ưu tiên chế phẩm vi sinh Bt hoặc nấm ký sinh Metarhizium để tránh sâu kháng thuốc. Luân phiên rau họ cải với hành tỏi đậu đỗ.',
    'Bacillus thuringiensis (Bt), Nấm xanh Metarhizium anisopliae',
    'Pha Bt 20g/bình 16 lít nước, phun ướt đều cả 2 mặt lá.',
    3,
    'Quy chuẩn VietGAP Rau an toàn 2026'
),
(
    'LEAFY_VEG',
    'Bệnh Thối nhũn vi khuẩn (Erwinia carotovora)',
    'Bẹ lá sát gốc ủng nước thối rữa mềm nhũn nhanh chóng, có mùi hôi khắm nồng nặc đặc trưng vi khuẩn, cây đổ sụp.',
    'Lên luống cao thoát nước tốt. Nhổ bỏ tiêu hủy ngay cây bệnh, rắc vôi bột vào gốc để khử trùng ổ dịch. Phun kháng sinh thực vật Kasugamycin phòng ngừa lây lan.',
    'Kasugamycin, Hợp chất đồng sinh học',
    'Pha Kasugamycin 20ml/bình 16 lít nước, phun lướt toàn luống khi xuất hiện ổ bệnh.',
    5,
    'Bộ Nông nghiệp - TCVN 11892-1:2026'
),
(
    'LEAFY_VEG',
    'Quy tắc cách ly phân Đạm và hóa chất trước thu hoạch',
    'Tích tụ Nitrat (NO3-) vượt ngưỡng tối đa cho phép gây nguy cơ ngộ độc cho người tiêu dùng.',
    'BẮT BUỘC NGỪNG BÓN TOÀN BỘ PHÂN ĐẠM VÀ HÓA CHẤT TRƯỚC KHI THU HOẠCH ÍT NHẤT 7-10 NGÀY. Chỉ tưới nước sạch.',
    'Không dùng hóa chất, chỉ tưới nước sạch',
    'Cách ly triệt để 7 - 10 ngày trước khi cắt bán.',
    10,
    'Tiêu chuẩn quốc gia TCVN 11892-1:2026'
);
