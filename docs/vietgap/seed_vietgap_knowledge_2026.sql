-- ==============================================================================
-- SEED DATA: CƠ SỞ TRI THỨC NÔNG NGHIỆP TOÀN DIỆN CHUẨN VIETGAP 2026 (75 BẢN GHI)
-- Phục vụ RAG Context Injection & Trợ lý Kỹ sư Nông nghiệp (AgriLog AI)
-- Nguồn tham chiếu: TCVN 11892-1:2017, SOFRI, WASI, FAVRI, Cục Trồng trọt & Cục BVTV
-- ==============================================================================

TRUNCATE TABLE ai_knowledge_vietgap RESTART IDENTITY CASCADE;

-- ------------------------------------------------------------------------------
-- 1. BƯỞI DA XANH (CROP_TYPE: 'POMELO') - 25 BẢN GHI CHUYÊN SÂU
-- ------------------------------------------------------------------------------

INSERT INTO ai_knowledge_vietgap 
(crop_type, pest_or_disease, symptoms, treatment_protocol, allowed_active_ingredients, dosage_instruction, phi_days, reference_source)
VALUES
(
    'POMELO',
    'Bệnh Xì mủ thân, thối rễ (Phytophthora nicotianae)',
    'Vỏ thân ở gốc sũng nước, thối nâu đen, nứt dọc chảy nhựa vàng hổ phách đặc quánh. Rễ tơ thối nhũn tróc vỏ lòi lõi gỗ, lá vàng rụng trơ cành.',
    'Dọn sạch gốc, khơi rãnh thoát nước chống ngập. Dùng dao bén cạo sạch phần vỏ thối đến phần gỗ lành, quét thuốc đậm đặc lên vết cạo. Tưới gốc thuốc lưu dẫn.',
    'Metalaxyl-M (Ridomil Gold 68WG), Fosetyl-aluminium (Aliette 800WG), Trichoderma viride',
    'Quét thân: Pha 50g/1 lít nước quét 2-3 lần cách nhau 7 ngày. Tưới gốc: Pha 20g/10 lít nước tưới 5-10 lít/gốc.',
    14,
    'Viện Cây ăn quả Miền Nam (SOFRI) & Cục BVTV 2026'
),
(
    'POMELO',
    'Bệnh Vàng lá gân xanh (Huanglongbing - Greening)',
    'Lá non bị vàng loang lổ nhưng gân chính và gân phụ vẫn xanh đậm, lá nhỏ hẹp dựng đứng tai thỏ. Trái nhỏ, vẹo vọ lệch tâm, hạt lép đen, tép chai chua.',
    'BỆNH KHÔNG CÓ THUỐC HÓA HỌC CHỮA TRỊ. Bắt buộc đào gốc tiêu hủy cây bệnh để bảo vệ vườn. Trồng xen ổi xua đuổi rầy chổng cánh. Phun trừ rầy triệt để khi nhú đọt non.',
    'Dầu khoáng nông nghiệp SK Enspray 99EC, Abamectin, Buprofezin',
    'Pha dầu khoáng 50ml/bình 20 lít nước hoặc Abamectin theo liều nhà sản xuất, phun ướt đều 2 mặt lá khi đọt nhú 1-2cm.',
    7,
    'Quy chuẩn IPM Cây có múi - Viện SOFRI 2026'
),
(
    'POMELO',
    'Bệnh Tàn lụi (Tristeza virus)',
    'Cây còi cọc, vàng lá, gân trong suốt, rụng lá hàng loạt. Vỏ thân bị rỗ lõm hình mắt lưới hoặc gân lồi, phần gỗ dưới vỏ bị kim châm li ti.',
    'Không dùng hom giống từ cây bệnh. Sử dụng cây giống sạch bệnh vi ghép đỉnh sinh trưởng trên gốc ghép kháng bệnh (như bưởi chua hoặc cam Volkameriana). Diệt rệp muội truyền virus.',
    'Dầu khoáng nông nghiệp, Thiamethoxam, Spinetoram',
    'Phun phòng trừ rệp muội khi mật độ chớm xuất hiện 10-15 con/chồi non bằng dầu khoáng 0.5% hoặc Spinetoram.',
    7,
    'Viện Cây ăn quả Miền Nam (SOFRI) 2026'
),
(
    'POMELO',
    'Sâu vẽ bùa hại đọt non (Phyllocnistis citrella)',
    'Sâu non đục đường hầm ngoằn ngoèo màu bạc dưới biểu bì lá non làm lá cong queo, dúm dó, tạo vết thương hở cho vi khuẩn loét xâm nhập.',
    'Tỉa cành tạo tán tập trung để cây ra đọt đồng loạt. Phun thuốc bảo vệ đọt non ngay khi búp đọt vừa nhú dài từ 1 đến 2 cm (nhú hình mũi giáo).',
    'Abamectin, Emamectin benzoate, Dầu khoáng SK Enspray 99EC',
    'Pha Abamectin 10ml/bình 16 lít nước, phun đẫm đọt non vào sáng sớm hoặc chiều mát.',
    7,
    'Cục Bảo vệ Thực vật & Sở NN&PTNT Bến Tre 2026'
),
(
    'POMELO',
    'Nhện đỏ gây nám quả và cháy lá (Panonychus citri)',
    'Mặt trên lá có các chấm trắng li ti mất màu diệp lục bóng, lá ngả màu xám bạc. Vỏ trái bị nám da lu, da cám xù xì mất giá trị thương phẩm xuất khẩu.',
    'Tưới nước áp lực cao phun rửa tán lá trong mùa khô. Phun thuốc đặc trị nhện luân phiên hoạt chất tránh hiện tượng kháng thuốc. Bảo tồn bọ rùa và nhện bắt mồi.',
    'Propargite, Fenpyroximate, Diafenthiuron, Dầu khoáng sinh học',
    'Pha 15-20ml/bình 16 lít, phun kỹ mặt dưới lá và bề mặt chùm quả khi thấy mật độ 3-5 con/lá.',
    7,
    'Quy chuẩn VietGAP Cây ăn trái - Cục Trồng trọt 2026'
),
(
    'POMELO',
    'Ruồi đục trái (Bactrocera dorsalis)',
    'Quả bưởi có vết chích nhỏ bằng đầu kim, xung quanh ủng nước chuyển màu vàng úa, quả thối nhũn và rụng non, bên trong dòi đục phá nát tép bưởi.',
    'CẤM PHUN THUỐC LÊN TRÁI SẮP THU HOẠCH. Tiến hành bao trái bưởi bằng túi chuyên dụng khi trái to bằng quả cam (đường kính 7-9cm). Treo bẫy bả dẫn dụ ruồi đực Methyl Eugenol hoặc bả Protein thủy phân.',
    'Bả Protein thủy phân Ento-Pro, Methyl Eugenol (bẫy bả sinh học), Túi bao quả 2 lớp',
    'Treo bẫy dẫn dụ 20 bẫy/ha xung quanh vườn hoặc phun bả Protein thành từng điểm 1-2m2 dưới tán cây.',
    3,
    'Cục Bảo vệ Thực vật 2026'
),
(
    'POMELO',
    'Bệnh Loét vi khuẩn (Xanthomonas citri subsp. citri)',
    'Vết bệnh ban đầu là chấm nhỏ sũng nước, sau gồ lên như mụn ghẻ màu nâu sáng, xung quanh có quầng vàng rực rỡ đặc trưng. Quả bị loét xù xì, nứt nẻ rụng non.',
    'Cắt tỉa và đốt tiêu hủy cành lá quả bệnh. Tránh tưới phun mưa lên tán khi cây bị bệnh. Phun thuốc gốc đồng hoặc kháng sinh thực vật bảo vệ cơi đọt non.',
    'Đồng Hydroxide (Champion 77WP), Kasugamycin, Oxytetracycline',
    'Pha Đồng Hydroxide 25g/bình 16 lít nước, phun định kỳ 7-10 ngày/lần trong mùa mưa.',
    7,
    'Viện Cây ăn quả Miền Nam (SOFRI) 2026'
),
(
    'POMELO',
    'Bệnh Ghẻ sẹo / Ghẻ nhám (Elsinoe fawcettii)',
    'Vết bệnh nổi gồ hình nón nhọn màu nâu xám sần sùi, không có quầng vàng bao quanh (khác với bệnh loét). Lá bị biến dạng vặn vẹo còi cọc, vỏ trái sần sùi chai cứng.',
    'Tỉa thông thoáng tán cây. Phun thuốc phòng ngừa nấm ghẻ vào giai đoạn cây nhú đọt non và giai đoạn rụng cánh hoa đậu trái non.',
    'Azoxystrobin + Difenoconazole (Amistar Top), Mancozeb, Dầu khoáng',
    'Pha Amistar Top 10-15ml/bình 16 lít nước, phun đẫm ướt đều tán lá và chùm hoa non.',
    14,
    'Chi cục Trồng trọt & BVTV Bến Tre 2026'
),
(
    'POMELO',
    'Sâu đục thân, đục cành xén tóc (Chelidonium argentatum)',
    'Cành bưởi bị héo khô đột ngột, lá úa vàng. Thân cành có lỗ đục đùn mùn cưa và phân sâu ướt màu nâu ra ngoài gốc, cành dễ gãy ngang khi có gió.',
    'Bắt xén tóc trưởng thành vào đầu mùa mưa. Dùng dây kẽm soi bắt sâu non trong đường đục, hoặc bơm dung dịch thuốc sinh học vào lỗ đục rồi bịt kín miệng lỗ bằng đất sét.',
    'Emamectin benzoate, Nấm ký sinh Beauveria bassiana, Dây kẽm cơ học',
    'Bơm 10ml dung dịch Emamectin (pha 2ml/lít) trực tiếp vào lỗ sâu đục, dùng đất sét bịt kín.',
    7,
    'Cẩm nang IPM Nông nghiệp Bền vững 2026'
),
(
    'POMELO',
    'Rệp sáp hại cuống hoa và chùm trái non (Planococcus citri)',
    'Lớp phấn sáp trắng bao phủ dày đặc quanh cuống hoa, nách lá và kẽ quả bưởi non. Tiết mật ngọt thu hút kiến đen và nấm bồ hóng đen bám kín vỏ trái.',
    'Tỉa cành thông thoáng sát gốc. Tiêu diệt tổ kiến bằng bả sinh học. Phun thuốc trừ rệp kết hợp dầu khoáng để phá vỡ lớp phấn sáp bảo vệ bên ngoài.',
    'Dầu khoáng SK Enspray 99EC + Buprofezin, Spirotetramat (Movento 150OD)',
    'Pha Movento 15ml + 25ml dầu khoáng cho bình 16 lít nước, phun đẫm cuống quả và kẽ lá.',
    14,
    'Viện Cây ăn quả Miền Nam (SOFRI) 2026'
),
(
    'POMELO',
    'Tuyến trùng nốt sưng rễ (Meloidogyne spp.)',
    'Rễ tơ có nhiều nốt sưng u sần sùi hình hạt chuỗi, rễ đầu cùn thối đen. Cây hấp thu dinh dưỡng kém, vàng lá úa rụng, chồi non không phát triển dù bón đủ phân.',
    'Bón nhiều phân chuồng hoai mục kết hợp nấm bẫy tuyến trùng Paecilomyces lilacinus và Trichoderma. Tuyệt đối không dùng thuốc hóa học gốc lân hữu cơ độc hại.',
    'Chế phẩm vi sinh Paecilomyces lilacinus, Nấm đối kháng Trichoderma, Chitosan',
    'Pha chế phẩm vi sinh 50g/10 lít nước tưới đẫm vùng rễ quanh tán cây, lặp lại sau 30 ngày.',
    0,
    'Quy chuẩn Quản lý đất VietGAP - TCVN 11892-1:2017'
),
(
    'POMELO',
    'Kỹ thuật siết nước tạo hạn kích thích phân hóa mầm hoa',
    'Cây sinh trưởng dinh dưỡng quá mạnh, ra đọt liên tục không chịu ra hoa hoặc hoa ra rải rác không tập trung.',
    'Sau khi cơi đọt cuối chuyển sang lá già xanh đậm dày cứng, tiến hành rút cạn nước trong mương vườn và ngưng tưới từ 20-30 ngày cho cây xào lá héo nhẹ. Sau đó tưới đẫm trở lại kết hợp kích hoa.',
    'Phân bón lá MKP (0-52-34), Lân 86%, Bo-Kẽm hữu cơ',
    'Phun MKP nồng độ 0.5-1% (50-100g/bình 10 lít) lên tán lá 2 lần cách nhau 7 ngày trong thời gian siết nước.',
    0,
    'Kỹ thuật thâm canh Bưởi Da Xanh - Sở NN&PTNT Bến Tre'
),
(
    'POMELO',
    'Kỹ thuật tỉa cành tạo tán và phục hồi sau thu hoạch',
    'Sau vụ thu hoạch cây bị suy kiệt, cành già sâu bệnh, cành tăm che khuất ánh sáng tạo ổ dịch bệnh cho vụ sau.',
    'Dùng kéo chuyên dụng cắt bỏ cành khô, cành sâu bệnh, cành vượt trong tán, cành sát mặt đất (<50cm). Quét vôi hoặc dung dịch Booc-đô 1% lên thân gốc cao 0.8m. Bón phân hữu cơ hoai mục phục hồi bộ rễ.',
    'Vôi bột nông nghiệp, Đồng Sunfat (Booc-đô), Phân hữu cơ vi sinh',
    'Quét vôi gốc 1kg vôi + 0.1kg Đồng Sunfat pha 5 lít nước. Bón 20-30kg phân hữu cơ hoai/gốc.',
    0,
    'Tiêu chuẩn canh tác VietGAP Bưởi - SOFRI 2026'
),
(
    'POMELO',
    'Kỹ thuật ứng phó hạn mặn mùa khô vùng ĐBSCL',
    'Nước mương vườn bị nhiễm mặn > 1 phần ngàn làm cháy chóp lá bưởi, rụng lá hàng loạt, rễ tơ cháy thối do ngộ độc Clo và Natri.',
    'Đóng kín cống bọng ngăn mặn triệt để. Tích trữ nước ngọt trong mương vườn trước mùa khô. Phủ gốc bằng rơm rạ hoặc cỏ khô dày 10-15cm giữ ẩm. Tuyệt đối không bón phân đạm, kali clorua khi mặn xâm nhập.',
    'Phân bón lá Silic-Kali, Canxi Nitrate, Chất giữ ẩm sinh học',
    'Phun phân bón lá giàu Canxi và Silic giúp tăng sức chống chịu áp suất thẩm thấu khi độ mặn ngoài sông tăng cao.',
    0,
    'Chi cục Trồng trọt & BVTV Bến Tre 2026'
),
(
    'POMELO',
    'Vàng lá do thiếu hụt vi lượng (Kẽm Zn, Magie Mg, Bo B)',
    'Thiếu Kẽm: lá non nhỏ hẹp, gân xanh nổi rõ phiến lá vàng lốm đốm. Thiếu Magie: lá già có vệt vàng chữ V ngược ở chóp lá. Thiếu Bo: đọt non chết rụt, trái bưởi bị chảy mủ nâu trong ruột tép.',
    'Đo độ pH đất (nếu pH < 5.5 rắc vôi nâng pH để giải phóng dinh dưỡng). Phun bổ sung phân bón lá vi lượng chelate hữu cơ hấp thu nhanh qua khí khổng.',
    'Chelate Bo-Kẽm-Magie (Combi Micro), Vôi dolomite nâng pH',
    'Pha phân vi lượng Chelate 20g/bình 16 lít nước phun ướt đều tán lá lúc sáng sớm, lặp lại sau 10 ngày.',
    0,
    'Sổ tay Dinh dưỡng cây ăn trái VietGAP 2026'
),
(
    'POMELO',
    'Hiện tượng nứt quả và chai tép bưởi',
    'Vỏ quả bưởi bị nứt dọc nứt ngang ở phần đáy hoặc hông quả vào mùa mưa sau đợt nắng gắt. Tép bưởi khô nước, chai cứng mất vị ngọt thanh.',
    'Bón phân cân đối N-P-K, tuyệt đối không bón thừa đạm kích thích vỏ lớn nhanh quá mức. Duy trì độ ẩm đất ổn định bằng thảm cỏ sinh học. Bổ sung Canxi và Bo định kỳ giúp tăng độ dai bền vỏ tế bào.',
    'Canxi Chelate (Ca-EDTA), Canxi Clorua hữu cơ, Axit Humic tưới gốc',
    'Phun Canxi Bo 20ml/bình 16 lít định kỳ 15 ngày/lần trong suốt giai đoạn nuôi quả lớn.',
    0,
    'Viện Nghiên cứu Rau quả & Cây ăn trái 2026'
),
(
    'POMELO',
    'Bọ xít xanh hại hoa và quả non (Rhynchocoris humeralis)',
    'Bọ xít chích hút dịch ở cuống hoa, cánh hoa và quả non tạo thành đốm nâu đen. Quả non bị chích nhiều sẽ vàng cuống và rụng hàng loạt.',
    'Bảo tồn kiến vàng trong vườn bưởi (kiến vàng tấn công trứng và tiêu diệt bọ xít non). Dùng vợt bắt bọ xít vào sáng sớm khi chúng ít hoạt động. Phun chế phẩm sinh học khi mật độ vượt ngưỡng.',
    'Nấm ký sinh Metarhizium anisopliae, Tinh dầu thảo mộc neem Azadirachtin',
    'Pha chế phẩm nấm ký sinh 30g/bình 16 lít nước, phun kỹ các chùm hoa và quả non.',
    3,
    'Quy chuẩn IPM Cục Bảo vệ Thực vật 2026'
),
(
    'POMELO',
    'Bệnh Nấm hồng cành (Corticium salmonicolor)',
    'Trên vỏ cành có lớp sợi nấm màu trắng phát triển bao quanh, sau chuyển sang màu hồng phấn mịn. Vỏ cành dưới lớp nấm bị khô chết nứt nẻ, cành phía trên héo khô gãy rụng.',
    'Cắt bỏ cành bệnh nặng đem chôn tiêu hủy. Cắt tỉa cành thông thoáng đầu mùa mưa. Quét thuốc đặc trị nấm hoặc hợp chất đồng lên vết nấm hồng xuất hiện.',
    'Validamycin, Hexaconazole, Hợp chất Đồng Hydroxide',
    'Quét trực tiếp Validamycin pha đậm đặc lên vết nấm hồng hoặc phun Hexaconazole 20ml/bình 16 lít ướt đều cành.',
    7,
    'Chi cục Trồng trọt & BVTV Đồng Nai 2026'
),
(
    'POMELO',
    'Bệnh Mồ hóng đen bám mặt lá và vỏ quả (Capnodium citri)',
    'Một lớp màng muội than màu đen như mồ hóng phủ kín mặt trên phiến lá và vỏ quả bưởi, làm giảm khả năng quang hợp và làm mẫu mã quả xấu xí.',
    'Nấm bồ hóng phát triển do ăn chất bài tiết ngọt của rầy mềm, rệp sáp và rầy chổng cánh. Trừ triệt để côn trùng chích hút là bệnh tự hết. Phun nước áp lực cao hoặc thuốc gốc đồng rửa trôi mảng bám.',
    'Thuốc gốc Đồng (Đồng Oxyclorua), Dầu khoáng SK Enspray',
    'Pha dầu khoáng 40ml/bình 16 lít nước kết hợp Đồng Oxyclorua 20g phun rửa sạch mảng bám.',
    7,
    'Viện Cây ăn quả Miền Nam (SOFRI) 2026'
),
(
    'POMELO',
    'Sâu đục vỏ trái (Prays endocarpa)',
    'Sâu non đục vào lớp vỏ quả tạo thành các u sần sùi có lỗ nhỏ đùn phân li ti như hạt cát đen. Quả bưởi bị dị hình méo mó, chảy mủ vỏ ngoài.',
    'Thu gom toàn bộ quả rụng bị sâu đục đem chôn vôi tiêu hủy tránh lây lan. Dùng túi bao chuyên dụng bao trái sớm. Phun thuốc sinh học khi bướm xuất hiện rộ đẻ trứng trên quả non.',
    'Bacillus thuringiensis (Bt), Emamectin benzoate sinh học',
    'Pha Bt 30g/bình 16 lít phun ướt đều bề mặt quả khi quả bằng quả chanh đến quả cam.',
    3,
    'Cục Bảo vệ Thực vật 2026'
),
(
    'POMELO',
    'Kỹ thuật nuôi thả kiến vàng (Oecophylla smaragdina) bảo vệ vườn',
    'Côn trùng gây hại (rầy chổng cánh, bọ xít xanh, sâu vẽ bùa) phát triển mạnh đe dọa vườn bưởi, giảm việc sử dụng thuốc hóa học.',
    'Căng dây kẽm liên kết các hàng cây trong vườn để kiến vàng di chuyển tự do. Cung cấp thức ăn bổ sung (ruột cá, mỡ heo) trong mùa mưa. Tuyệt đối không phun thuốc trừ sâu phổ rộng gốc lân hữu cơ diệt kiến.',
    'Biện pháp sinh học tự nhiên hoàn toàn không hóa chất',
    'Thả 2-3 tổ kiến vàng/1000m2 vườn bưởi, duy trì thảm cỏ tự nhiên cho kiến trú ẩn.',
    0,
    'Sổ tay Sinh thái Nông nghiệp VietGAP - SOFRI 2026'
),
(
    'POMELO',
    'Quy chuẩn bao trái bưởi Da Xanh xuất khẩu',
    'Trái bưởi bị ruồi vàng chích, sâu đục vỏ, nhện cắn nám da và trầy xước cơ học trong quá trình nuôi quả.',
    'Tiến hành bao trái khi đường kính quả đạt 7-9cm (khoảng 2.5-3 tháng sau khi hoa đậu). Trước khi bao phải phun thuốc phòng trừ nấm bệnh và nhện đỏ 1 lần, chờ khô ráo rồi trùm túi bao chuyên dụng 2 lớp.',
    'Túi bao bưởi chuyên dụng 2 lớp có dây rút (chống tia cực tím UV)',
    'Lồng túi bao từ đáy lên cuống quả, kéo dây rút thắt chặt vừa phải quanh cuống quả.',
    0,
    'Quy trình đóng gói xuất khẩu Bưởi Da Xanh - Cục Trồng trọt'
),
(
    'POMELO',
    'Quản lý thảm cỏ sinh học giữ ẩm và bảo vệ đất vườn',
    'Đất vườn bị xói mòn, rửa trôi dinh dưỡng trong mùa mưa và khô nứt nẻ bốc hơi nước trong mùa khô nắng gắt, vi sinh vật có ích bị tiêu diệt.',
    'Giữ lại thảm cỏ tự nhiên (cỏ xuyến chi, cỏ lá tre) hoặc trồng cỏ Vetiver, lạc dại che phủ đất. Chỉ cắt cỏ định kỳ khi cỏ cao > 30cm, phủ xác cỏ quanh tán cây làm phân hữu cơ. CẤM TUYỆT ĐỐI DÙNG THUỐC DIỆT CỎ HÓA HỌC (Glyphosate, Paraquat).',
    'Máy cắt cỏ cơ học cầm tay, Phân vi sinh phân giải cellulose',
    'Cắt tỉa duy trì độ cao thảm cỏ 10-15cm, rải vôi bột sát trùng bề mặt rãnh mương.',
    0,
    'Tiêu chuẩn Quốc gia TCVN 11892-1:2017 Trồng trọt'
),
(
    'POMELO',
    'Chế độ bón phân nuôi trái lớn và tăng độ ngọt (Brix)',
    'Quả bưởi phát triển chậm, múi nhạt vị, tép khô xơ do thiếu dinh dưỡng Kali và Trung vi lượng ở giai đoạn 5-7 tháng tuổi.',
    'Bón phân N-P-K theo tỷ lệ đạm giảm dần và kali tăng dần (ví dụ công thức 12-7-17 hoặc 15-5-20). Sử dụng Kali Sunfat (K2SO4), tuyệt đối không dùng Kali Clorua (KCl) gây mặn đất và sượng múi.',
    'Kali Sunfat trắng (K2SO4), Phân hữu cơ khoáng Amino Acid',
    'Bón 0.3-0.5kg K2SO4/gốc kết hợp tưới gốc Amino Acid định kỳ 20 ngày/lần trong 2 tháng trước thu hoạch.',
    14,
    'Cẩm nang Phân bón Cây ăn quả - Viện Thổ nhưỡng Nông hóa'
),
(
    'POMELO',
    'Tiêu chuẩn thu hoạch và xử lý sau thu hoạch Bưởi Da Xanh',
    'Thu hoạch quả non chưa đủ độ ngọt hoặc quả quá già bị chai tép xơ xác, nhiễm nấm mốc thối hỏng trong quá trình lưu kho vận chuyển.',
    'Thu hoạch quả sau 210-220 ngày kể từ ngày đậu quả (vỏ chuyển từ xanh bóng sang màu vàng nhạt ở đáy trái, túi tinh dầu nở phẳng, gõ nhẹ phát ra tiếng chắc nịch). Dùng kéo cắt sát cuống, lau sạch bụi bẩn, sát trùng bằng nước Anolyte hoặc sáp phủ sinh học.',
    'Dung dịch sát trùng sinh học Anolyte, Nước sạch đạt chuẩn vi sinh',
    'Rửa quả bằng nước Anolyte pha loãng 5%, để ráo nơi thoáng mát trong kho bảo quản 12-15 độ C.',
    0,
    'Tiêu chuẩn xuất khẩu Bưởi tươi sang Hoa Kỳ và EU 2026'
);

-- ------------------------------------------------------------------------------
-- 2. SẦU RIÊNG RI6 & MONTHONG (CROP_TYPE: 'DURIAN') - 25 BẢN GHI CHUYÊN SÂU
-- ------------------------------------------------------------------------------

INSERT INTO ai_knowledge_vietgap 
(crop_type, pest_or_disease, symptoms, treatment_protocol, allowed_active_ingredients, dosage_instruction, phi_days, reference_source)
VALUES
(
    'DURIAN',
    'Bệnh Xì mủ thân, thối cổ rễ và thối trái (Phytophthora palmivora)',
    'Vỏ thân ứa giọt mủ nâu đen ướt sũng, rễ cám bị thối nhũn đen thui, lá vàng rụng hàng loạt từ đọt xuống. Trên trái có vết thối ướt màu nâu xám lan nhanh từ đít trái lên rãnh gai.',
    'Dọn sạch cỏ rác quanh cổ rễ, để lộ phần cổ rễ thoáng gió. Cạo sạch vết thối trên thân đến phần gỗ trắng, quét thuốc đậm đặc. Tưới gốc thuốc lưu dẫn 2 chiều vào đầu và giữa mùa mưa.',
    'Fosetyl-Aluminium (Aliette 800WG), Metalaxyl-M (Ridomil Gold), Dimethomorph, Phosphonate',
    'Quét thân: Pha 50g Aliette/1 lít nước quét đẫm vết cạo. Tưới gốc: Pha 250g/100 lít nước tưới 15-20 lít/gốc.',
    14,
    'Quyết định 2062/QĐ-BVTV-KH Cục Bảo vệ Thực vật 2026'
),
(
    'DURIAN',
    'Rầy phấn trắng / Rầy nhảy (Allocaridara malayensis)',
    'Rầy non và rầy trưởng thành bu dày đặc chích hút búp đọt non và lá non. Tiết ra mật ngọt dính nhớt làm lá cháy khô rụng trơ cành chổi đóa, không mở lá được cơi đọt.',
    'Bắt buộc phun phòng ngay khi cây vừa nhú mũi giáo (đọt non dài 1-2cm). Phun 2-3 lần cách nhau 5-7 ngày cho đến khi lá non nở xòe chuyển màu lụa.',
    'Thiamethoxam, Dinotefuran, Buprofezin, Dầu khoáng sinh học',
    'Pha Thiamethoxam 10g/bình 20 lít nước kết hợp 20ml dầu khoáng, phun ướt đẫm búp đọt lúc sáng sớm.',
    7,
    'Viện Khoa học Kỹ thuật Nông Lâm nghiệp Tây Nguyên (WASI) 2026'
),
(
    'DURIAN',
    'Bệnh Cháy lá chết ngọn (Rhizoctonia solani)',
    'Vết bệnh ban đầu như vết nước sôi tràn trên lá non, sau lan rộng thành mảng cháy khô màu nâu rơm, các lá bị dính chặt vào nhau bởi mạng sợi tơ nấm trắng bạc.',
    'Tỉa cành thông thoáng, hạ thấp mực nước mương vườn mùa mưa. Phun thuốc trừ nấm đặc trị khi phát hiện vết bệnh chớm xuất hiện trên chùm lá non.',
    'Validamycin, Hexaconazole, Azoxystrobin + Difenoconazole',
    'Pha Hexaconazole 25ml/bình 16 lít nước, phun đẫm tán lá nơi có ổ tơ nấm xuất hiện.',
    7,
    'Sổ tay BVTV Sầu riêng - SOFRI 2026'
),
(
    'DURIAN',
    'Bệnh Nấm hồng cành (Corticium salmonicolor)',
    'Một lớp màng phấn màu hồng cam mịn bao phủ xung quanh vỏ cành cấp 1, cấp 2 (thường ở các chảng ba cành). Vỏ cành bị mục nứt, cành khô lá rụng và chết khô từ ngoài vào.',
    'Cắt bỏ tiêu hủy cành chết khô. Quét vôi hoặc thuốc trừ nấm gốc đồng vào các chảng ba cành trước mùa mưa. Phun phòng trừ vào các đợt mưa dầm kéo dài.',
    'Đồng Hydroxide, Hợp chất Validamycin + Booc-đô, Chaetomium sinh học',
    'Quét đậm đặc dung dịch Booc-đô 1% hoặc phun Đồng Hydroxide 30g/bình 16 lít nước ướt thân cành.',
    7,
    'Chi cục Trồng trọt & BVTV Đắk Lắk 2026'
),
(
    'DURIAN',
    'Mọt đục thân, đục cành (Xyleborus spp.)',
    'Trên thân cành có các lỗ kim nhỏ li ti chảy nhựa ứa mủ vàng. Mọt đùn mùn cưa mịn màu trắng ra ngoài vỏ cành, truyền nấm Ceratocystis và Phytophthora làm chết cành nhanh chóng.',
    'Cắt tỉa tiêu hủy cành bị mọt nặng. Phun thuốc lưu dẫn kết hợp xông hơi vào các lỗ đục trên thân cành. Quét vôi pha thuốc bảo vệ gốc thân.',
    'Emamectin benzoate, Abamectin sinh học, Quét vôi pha bột lưu huỳnh',
    'Pha Emamectin 20ml/bình 16 lít phun đẫm thân cành, kết hợp quét vôi gốc cao 1m.',
    7,
    'Nghị định thư Xuất khẩu Sầu riêng sang Trung Quốc 2026'
),
(
    'DURIAN',
    'Sâu đục trái non và trái lớn (Conogethes punctiferalis)',
    'Sâu non đục phá vào trong hộc trái sầu riêng từ các rãnh hông hoặc chùm tiếp giáp giữa 2 quả, đùn phân và bã thức ăn màu nâu đen dính đầy kẽ gai, làm trái thối rụng.',
    'Tỉa quả sớm, không để chùm quả quá dày sát nhau (tối đa 1-2 quả/chùm). Dùng que xốp chêm ngăn cách giữa các quả trong cùng chùm. Phun thuốc sinh học khi bướm đẻ trứng ở rãnh gai.',
    'Bacillus thuringiensis (Bt), Spinetoram (Radiant 60SC), Emamectin benzoate',
    'Pha Spinetoram 15ml/bình 16 lít nước, phun kỹ vào các rãnh kẽ gai khi trái đạt 30-40 ngày tuổi.',
    7,
    'Cục Bảo vệ Thực vật 2026'
),
(
    'DURIAN',
    'Bọ xít muỗi chích hút đọt và nụ hoa (Helopeltis spp.)',
    'Bọ xít chích hút chồi non, cuống hoa và chùm quả non tạo thành các vết chấm tròn đen lõm sũng nước, làm ngọn non cháy cong queo như lưỡi câu, rụng hoa hàng loạt.',
    'Dọn sạch cỏ dại cây ký chủ quanh bờ vườn. Phun thuốc sinh học vào sáng sớm hoặc chiều mát khi bọ xít muỗi ra ngoài chích hút.',
    'Spinosad, Tinh dầu thảo mộc Azadirachtin, Permethrin sinh học',
    'Pha Spinosad 15ml/bình 16 lít nước, phun tập trung vào các cơi đọt non và chùm nụ hoa.',
    3,
    'Viện Khoa học Kỹ thuật Nông Lâm nghiệp Tây Nguyên (WASI) 2026'
),
(
    'DURIAN',
    'Bệnh Thán thư thối nụ hoa và cuống trái (Colletotrichum gloeosporioides)',
    'Nụ hoa bị đốm nâu đen khô cháy, cuống hoa teo tóp rụng lác đác hoặc rụng hàng loạt sau mưa đêm sương mù. Trên lá có các vòng đồng tâm màu nâu xám viền nâu đỏ.',
    'Tỉa bông thưa thoáng, cắt bỏ các chùm hoa đầu cành hoặc sát thân gầm. Phun phòng nấm thán thư trước khi hoa nở 10 ngày và ngay sau khi dứt đợt mưa lớn.',
    'Azoxystrobin, Difenoconazole, Propineb (Antracol 70WP)',
    'Pha Antracol 50g/bình 16 lít nước hoặc Amistar Top 15ml/bình 16 lít phun phủ đều chùm bông.',
    14,
    'Viện Cây ăn quả Miền Nam (SOFRI) 2026'
),
(
    'DURIAN',
    'Rệp sáp hại cuống hoa và hốc gai trái (Pseudococcus & Dysmicoccus)',
    'Các mảng phấn trắng bám chặt vào cuống hoa, mắt cua và kẽ gai trái non, tiết mật dịch thu hút nấm bồ hóng đen bám đen vỏ trái. Đối tượng kiểm dịch thực vật nghiêm ngặt khi xuất khẩu.',
    'Tưới nước áp lực cao rửa trôi rệp sáp ở cuống trái. Phun thuốc đặc trị rệp sáp kết hợp chất bám dính hữu cơ để làm tan lớp sáp bảo vệ.',
    'Spirotetramat (Movento 150OD), Buprofezin, Dầu khoáng sinh học',
    'Pha Movento 15ml + 20ml dầu khoáng/bình 16 lít nước, phun đẫm kẽ gai trái non.',
    14,
    'Yêu cầu Kiểm dịch Thực vật Xuất khẩu - Cục BVTV 2026'
),
(
    'DURIAN',
    'Bệnh Đốm rong lá và cành (Cephaleuros virescens)',
    'Trên mặt lá và vỏ cành có các đốm tròn nhung mịn màu xanh rêu chuyển sang cam gỉ sắt, cành cây bị suy giảm quang hợp, vỏ nứt nẻ chậm lớn.',
    'Tỉa cành tạo tán mở rộng đón ánh sáng mặt trời. Phun hợp chất đồng tẩy sạch rong rêu nấm mốc trên thân cành sau vụ thu hoạch.',
    'Đồng Oxyclorua, Booc-đô 1%, Đồng Hydroxide',
    'Pha Đồng Oxyclorua 40g/bình 16 lít nước phun đều lên tán lá và các cành già bị đốm rong.',
    7,
    'Cẩm nang Sầu riêng VietGAP - Sở NN&PTNT Tiền Giang'
),
(
    'DURIAN',
    'Kỹ thuật kéo cơi đọt đồng loạt phục hồi vườn sau thu hoạch',
    'Sau thu hoạch cây bị kiệt sức, bộ lá rách nát già cỗi, cây không chịu ra đọt mới làm chậm tiến độ làm bông vụ sau.',
    'Rửa vườn bằng thuốc gốc đồng, tỉa sạch cành khô. Bón phân hữu cơ vi sinh (20-30kg/gốc) kết hợp tưới Humic kích rễ. Bón NPK hàm lượng đạm cao (NPK 30-10-10 hoặc 20-10-10) để thúc cơi đọt 1 và cơi đọt 2.',
    'Phân NPK 30-10-10 + TE, Axit Humic kích rễ, Phân hữu cơ hoai mục',
    'Bón 0.5-1kg NPK 30-10-10/gốc kết hợp tưới 20 lít nước pha Humic 50g quanh tán lá.',
    0,
    'Quy trình thâm canh Sầu riêng VietGAP - WASI 2026'
),
(
    'DURIAN',
    'Kỹ thuật siết nước đậy bạt nylon làm bông mùa nghịch (Tạo mắt cua)',
    'Cây sầu riêng không chịu ra hoa tự nhiên do mưa rào kéo dài hoặc độ ẩm đất cao, chồi lá tiếp tục sinh trưởng áp đảo mầm hoa.',
    'Khi cơi đọt thứ 2 đã già chuyển màu lụa đậm, bón lân gốc (Lân nung chảy 3-5kg/gốc), xới nhẹ quanh tán rồi tưới đẫm cho tan phân. Sau đó tiến hành rút cạn nước mương vườn, dùng bạt nylon phủ kín gốc ngăn nước mưa hoàn toàn trong 20-30 ngày cho mắt cua sáng nhú đều.',
    'Bạt phủ nylon nông nghiệp màu đen, Phân bón lá tạo mầm Lân 86%',
    'Phun tạo mầm lá Lân 86% pha 200g/phuy 200 lít nước ướt mặt dưới cành mang hoa.',
    0,
    'Cẩm nang Xử lý ra hoa Sầu riêng nghịch vụ - SOFRI 2026'
),
(
    'DURIAN',
    'Kỹ thuật CHẶN ĐỌT BẰNG MKP (0-52-34) khi cây xổ nhụy và nuôi trái non',
    'Cây đi đọt non (nhú búp lá non) cùng lúc với giai đoạn xổ nhụy hoặc giai đoạn trái non 20-60 ngày tuổi, gây hiện tượng cạnh tranh dinh dưỡng làm rụng 80-100% trái non hoặc giật méo hộc trái.',
    'BẮT BUỘC PHẢI CHẶN ĐỌT HOẶC ĐỐT ĐỌT KỊP THỜI. Sử dụng phân bón lá có hàm lượng Lân và Kali cực cao (MKP 0-52-34) kết hợp Kali Humate phun phủ đọt non từ ngoài tán lá để hãm ngọn, ép đọt non đứng bánh tẻ nhanh mà không làm rụng trái non bên trong thân.',
    'Phân bón lá MKP (0-52-34), Kali Clorua nồng độ thấp hoặc Paclobutrazol nồng độ an toàn',
    'Pha MKP 1-1.5kg/phuy 200 lít nước phun lướt ngoài rìa ngọn đọt non. Lặp lại sau 5-7 ngày nếu đọt non vẫn còn dấu hiệu phát triển.',
    0,
    'Kỹ thuật Chặn đọt Nuôi trái Sầu riêng - Viện Cây ăn quả Miền Nam'
),
(
    'DURIAN',
    'Kỹ thuật tỉa hoa và tỉa định lượng trái sầu riêng Ri6 & Monthong',
    'Cây ra hoa quá dày đặc và đậu quá nhiều trái làm cây kiệt sức, rụng hàng loạt, trái nhỏ méo mó dị hình không đạt tiêu chuẩn xuất khẩu loại 1.',
    'Tỉa hoa qua 3 đợt (bỏ hoa sát thân, hoa đầu ngọn cành, chỉ giữ chùm hoa giữa cành cấp 1). Tỉa trái qua 3 đợt: Đợt 1 (3-4 tuần sau xổ nhụy, tỉa trái méo vặn vẹo); Đợt 2 (6-8 tuần, giữ quả đều hộc); Đợt 3 (10 tuần, định lượng chính xác: cây 5 năm giữ 40-50 quả, cây 7-8 năm giữ 70-100 quả).',
    'Kéo cắt cành tỉa chuyên dụng, Kẹp định vị quả chống cọ xát',
    'Tỉa dứt khoát từng quả méo lép hộc, giữ lại quả có 4-5 hộc múi cân đối ở vị trí cành to khỏe nằm ngang.',
    0,
    'Quy chuẩn Kỹ thuật canh tác Sầu riêng - Cục Trồng trọt 2026'
),
(
    'DURIAN',
    'Khắc phục hiện tượng SƯỢNG CƠM, CHÁY MÚI, CƠM NHÃO ở sầu riêng',
    'Cơm múi bị cứng sượng trắng (cháy múi), nhão ướt nước, hoặc cơm nhạt màu không có mùi thơm đặc trưng, mất hoàn toàn giá trị thương phẩm xuất khẩu.',
    'Nguyên nhân: Thừa đạm, thừa clo hoặc tưới nước quá nhiều trước thu hoạch. KHÔNG DÙNG PHÂN KALI CLORUA (KCl). Bắt buộc bón phân Kali Sunfat trắng (K2SO4). Giảm lượng nước tưới từ từ trước thu hoạch 20 ngày và xiết nước hoàn toàn trước thu hoạch 7-10 ngày.',
    'Kali Sunfat nguyên chất (K2SO4), Canxi Bo Chelate chống nứt gai',
    'Bón 0.5-0.8kg K2SO4/gốc ở giai đoạn 75-90 ngày sau đậu quả (Monthong) hoặc 60-75 ngày (Ri6).',
    0,
    'Nghiên cứu nguyên nhân sượng cơm Sầu riêng - WASI 2026'
),
(
    'DURIAN',
    'Quản lý chế độ nước tưới chống sốc nhiệt gây rụng trái non sinh lý',
    'Trời đang nắng gắt gặp mưa dào đột ngột hoặc tưới nước ồ ạt sau đợt hạn làm cây bị sốc nước sốc nhiệt, tầng rời cuống hình thành đẩy rụng sạch trái non trong 24 giờ.',
    'Giữ ẩm đều đặn cho đất bằng thảm cỏ tự nhiên. Khi trời nắng hạn phải tưới nhấp nhẹ mỗi ngày 15-20 phút vào sáng sớm giữ ẩm đất. Sau cơn mưa rào lớn bất chợt, phải lập tức bật hệ thống tưới xả nước mưa rửa sạch axit bám trên lá và cuống quả.',
    'Hệ thống tưới phun sương tự động, Axit Amin chống sốc thực vật',
    'Phun Amino Acid + Canxi Bo nồng độ 1ml/lít nước lên cuống quả để gia cố tầng rời cuống ngay khi thời tiết chuyển biến bất thường.',
    0,
    'Cẩm nang Quản trị ẩm độ sầu riêng - SOFRI 2026'
),
(
    'DURIAN',
    'Chế độ bón phân nuôi trái lớn giai đoạn 60 đến 100 ngày tuổi',
    'Trái lớn chậm, rãnh gai bị nứt, hộc múi lép hạt không đầy đặn do cung cấp thiếu hụt dinh dưỡng đa trung vi lượng.',
    'Chia lượng phân bón thành 3-4 lần bón rải rác. Dùng công thức NPK cân đối NPK 15-15-15 hoặc 16-16-16 ở giai đoạn đầu, sau đó chuyển sang NPK hàm lượng Kali cao (12-12-17 hoặc 12-11-18) ở giai đoạn cuối nuôi cơm.',
    'Phân NPK 15-15-15, NPK 12-11-18 + TE, Phân vi lượng Chelate Magie',
    'Bón 0.5kg/gốc mỗi đợt cách nhau 15 ngày, rải đều phân quanh hình chiếu của tán lá.',
    14,
    'Quy chuẩn dinh dưỡng VietGAP cho Sầu riêng - WASI 2026'
),
(
    'DURIAN',
    'Kỹ thuật thụ phấn nhân tạo bổ sung vào ban đêm cho hoa sầu riêng',
    'Hoa sầu riêng hạt phấn thường chín sau khi nhụy tiếp nhận, thụ phấn tự nhiên nhờ gió hoặc côn trùng đạt tỷ lệ đậu thấp, quả hay bị méo mó 1-2 hộc múi do thụ phấn không đều.',
    'Thu gom hạt phấn từ các chùm hoa khỏe vào chiều mát (16h-17h). Ủ hạt phấn trong hộp kín đến 18h-20h tối khi hạt phấn bung nở mịn. Dùng chổi cọ lông thỏ mềm quét đều hạt phấn lên đầu nhụy hoa đang nở rộ.',
    'Chổi lông thỏ chuyên dụng quét phấn, Bột talc pha loãng hạt phấn',
    'Quét nhẹ nhàng đầu nhụy hoa từ 19h00 đến 21h30 đêm trong các ngày hoa nở rộ nhất.',
    0,
    'Kỹ thuật Thụ phấn Sầu riêng - SOFRI 2026'
),
(
    'DURIAN',
    'Hiện tượng rụng trái sinh lý đợt 1 và đợt 2',
    'Trái non tự rụng hàng loạt ở giai đoạn 10-15 ngày sau xổ nhụy (đợt 1) và giai đoạn 30-45 ngày (đợt 2), đáy cuống quả xuất hiện vòng viền vàng tầng rời.',
    'Nguyên nhân: Cây tự đào thải bớt trái thừa do thiếu hụt dinh dưỡng Bo, Canxi hoặc mất cân bằng ẩm độ. Phun tăng cường Canxi Bo hữu cơ và Auxin chống hình thành tầng rời ở cuống.',
    'Canxi-Boron chelate hữu cơ, Chế phẩm điều hòa sinh trưởng GA3 nồng độ thấp (5ppm)',
    'Phun Canxi Bo 20ml/bình 16 lít ướt đẫm chùm hoa và chùm quả non định kỳ 7 ngày/lần.',
    0,
    'Viện Khoa học Kỹ thuật Nông Lâm nghiệp Tây Nguyên (WASI) 2026'
),
(
    'DURIAN',
    'Tuyến trùng hại rễ và phức hợp nấm vàng lá thối rễ',
    'Đầu rễ cám bị sưng phồng hạt đậu rồi thối nâu, nấm Fusarium và Pythium thừa cơ xâm nhập phá hủy hệ mạch dẫn, lá vàng úa rũ rượi vào buổi trưa nắng.',
    'Xới nhẹ đất quanh tán, tưới chế phẩm sinh học tuyến trùng kết hợp nấm đối kháng Trichoderma. Tuyệt đối không xới xáo mạnh làm đứt rễ tơ vào mùa mưa.',
    'Nấm săn tuyến trùng Arthrobotrys oligospora, Trichoderma harzianum, Chitosan',
    'Pha 1kg chế phẩm Trichoderma + tuyến trùng vi sinh trong 200 lít nước tưới 10-15 lít/gốc.',
    0,
    'Sổ tay Sinh học Đất VietGAP - TCVN 11892-1:2017'
),
(
    'DURIAN',
    'Kỹ thuật cột dây neo giữ cành và chống rụng quả khi giông gió',
    'Trái sầu riêng to nặng (2.5-4kg) trên cành ngang dễ làm gãy xé cành hoặc lắc mạnh làm đứt cuống quả khi có giông lốc mùa mưa.',
    'Dùng dây cước dù hoặc dây nilon nông nghiệp cột giằng các cành chính liên kết vào thân chính trung tâm hình tháp. Cột trực tiếp từng quả vào cành mẹ để trợ lực cuống khi quả đạt trọng lượng > 1.5kg.',
    'Dây neo cước dù nông nghiệp chuyên dụng chịu lực UV',
    'Buộc dây treo đai giữ quả từ vị trí cuống lên cành to, giữ cho quả treo thẳng đứng tự nhiên.',
    0,
    'Quy trình an toàn cơ học vườn Sầu riêng - Cục Trồng trọt'
),
(
    'DURIAN',
    'Phục hồi hệ vi sinh vùng rễ bằng phân chuồng hoai mục ủ nấm Trichoderma',
    'Đất bị chai cứng, chua hóa (pH < 4.5), nghèo mùn hữu cơ do lạm dụng phân bón hóa học nhiều năm làm suy kiệt bộ rễ sầu riêng.',
    'Ủ phân chuồng (phân bò, phân gà) với vỏ trấu, xơ dừa và nấm Trichoderma ít nhất 45-60 ngày cho hoai mục hoàn toàn (nhiệt độ đống ủ đạt 55-60 độ C diệt sạch mầm bệnh). Bón rãnh quanh hình chiếu tán lá sau vụ thu hoạch.',
    'Phân chuồng hoai mục đạt chuẩn vi sinh, Nấm Trichoderma viride',
    'Bón 20-30kg phân chuồng hoai mục/gốc kết hợp 1-2kg vôi nông nghiệp nâng pH đất lên 5.5-6.5.',
    0,
    'Tiêu chuẩn Phân bón Hữu cơ Quốc gia QCVN 01-189:2019/BNNPTNT'
),
(
    'DURIAN',
    'Bệnh Nứt thân xì mủ do thiếu Canxi và mất cân bằng sinh lý',
    'Vỏ thân bị nứt dọc nứt chân chim nhưng không có mùi hôi chua của nấm Phytophthora, dịch rỉ trong suốt hoặc vàng nhạt rồi khô thành mảng chai.',
    'Do cây hấp thu quá nhiều nước sau đợt hạn hoặc thân gỗ phát triển quá nhanh so với lớp vỏ ngoài thiếu vi lượng Canxi và Bo. Bổ sung vôi bột khử chua đất và phun phân bón lá Canxi nano tăng độ đàn hồi vỏ cây.',
    'Canxi Nitrate nano, Vôi dolomite nông nghiệp',
    'Bón 2kg vôi dolomite/gốc quanh tán lá vào đầu mùa mưa.',
    0,
    'Cẩm nang Sầu riêng Tây Nguyên - WASI 2026'
),
(
    'DURIAN',
    'Tiêu chuẩn xác định độ chín thu hoạch sầu riêng Ri6 & Monthong xuất khẩu',
    'Thu hoạch trái non bị nhạt cơm, sượng múi hoặc thu hoạch trái quá chín bị nứt đít, thối chua hỏng trong quá trình vận chuyển container lạnh xuất khẩu.',
    'Xác định độ chín dựa trên 4 yếu tố: Số ngày sau xổ nhụy (Ri6 từ 85-95 ngày, Monthong từ 110-120 ngày); Màu sắc gai chuyển từ xanh tươi sang vàng đồng, đầu gai nở to tròn; Cuống quả nở to, khớp cuống phình to dẻo dai; Gõ quả bằng cán dao phát ra tiếng kêu bồm bộp (cơm đã tách khỏi vỏ hộc).',
    'Dụng cụ gõ độ chín chuyên dụng, Kéo cắt cuống có cán giữ',
    'Cắt cuống để lại đoạn cuống dài 5-7cm, không để quả chạm đất bẩn, lau sạch mủ cuống bằng khăn sạch.',
    0,
    'Tiêu chuẩn Xuất khẩu Sầu riêng tươi sang Trung Quốc (GACC) 2026'
),
(
    'DURIAN',
    'Xử lý bảo quản và đóng gói sầu riêng tươi đạt chuẩn VietGAP xuất khẩu',
    'Trái sau thu hoạch bị nhiễm khuẩn thối cuống, nấm mốc gai hoặc dính bụi bẩn rệp sáp sót lại làm hàng bị trả về tại cửa khẩu.',
    'Chuyển quả về nhà đóng gói có mái che sạch sẽ, kê cao trên pallet cách mặt đất 20cm. Dùng vòi xịt khí nén áp lực cao thổi sạch toàn bộ bụi bẩn và rệp sáp trong các kẽ gai. Nhúng cuống quả vào dung dịch sát trùng sinh học thảo mộc chống thối cuống, dán tem mã số vùng trồng (PUC) truy xuất nguồn gốc.',
    'Khí nén áp lực cao, Chế phẩm sinh học thảo mộc bảo quản quả, Tem QR Code PUC',
    'Xịt khí nén làm sạch 100% kẽ gai từng quả trước khi xếp vào thùng carton thông gió.',
    0,
    'Nghị định thư Kiểm dịch thực vật Việt Nam - Trung Quốc 2026'
);

-- ------------------------------------------------------------------------------
-- 3. RAU ĂN LÁ NGẮN NGÀY (CROP_TYPE: 'LEAFY_VEG') - 25 BẢN GHI CHUYÊN SÂU
-- ------------------------------------------------------------------------------

INSERT INTO ai_knowledge_vietgap 
(crop_type, pest_or_disease, symptoms, treatment_protocol, allowed_active_ingredients, dosage_instruction, phi_days, reference_source)
VALUES
(
    'LEAFY_VEG',
    'Bọ nhảy sọc cong (Phyllotreta striolata)',
    'Lá rau cải bị cắn lổ chỗ thủng li ti như kim châm, ấu trùng dưới đất cắn phá rễ làm cây con héo vàng còi cọc chết héo.',
    'Cày xới đất phơi ải 5-7 ngày hoặc ngâm ngập nước ruộng rau 2 ngày để diệt sạch trứng và nhộng bọ nhảy dưới đất. Đặt bẫy dính màu vàng trên luống rau. Luân canh với rau khác họ (dền, mồng tơi, ngót).',
    'Spinosad (Success 25SC), Azadirachtin (tinh dầu neem), Dinotefuran sinh học',
    'Pha Spinosad 15ml/bình 16 lít nước, phun vào sáng sớm hoặc chiều mát lúc bọ nhảy ít hoạt động.',
    3,
    'Viện Nghiên cứu Rau quả (FAVRI) & Cục BVTV 2026'
),
(
    'LEAFY_VEG',
    'Sâu tơ hại rau họ cải (Plutella xylostella)',
    'Sâu non ăn mặt dưới lá chỉ để lại lớp biểu bì mỏng trong suốt như cửa sổ màng lụa, mật độ cao cắn phá trụi phiến lá chỉ còn trơ trọi gân lá.',
    'Sâu tơ rất nhanh kháng thuốc hóa học. BẮT BUỘC ưu tiên chế phẩm vi sinh Bacillus thuringiensis (Bt) hoặc nấm ký sinh Metarhizium để phòng trừ. Trồng rau trong nhà lưới chắn côn trùng.',
    'Bacillus thuringiensis (Bt), Nấm xanh Metarhizium anisopliae, Spinetoram',
    'Pha chế phẩm Bt vi sinh 30g/bình 16 lít nước, phun ướt đều cả 2 mặt lá vào chiều mát.',
    3,
    'Quy chuẩn VietGAP Rau an toàn - Cục Trồng trọt 2026'
),
(
    'LEAFY_VEG',
    'Sâu khoang ăn tạp (Spodoptera litura)',
    'Ổ sâu non mới nở cắn phá chụm lại làm thủng lá xơ xác, sâu tuổi lớn phân tán ăn khuyết mép lá đùn phân đen đầy bẹ lá, cắn đứt cả cuống đọt non.',
    'Ngắt bỏ các ổ trứng sâu mặt dưới lá. Sử dụng bẫy bả Pheromone giới tính dẫn dụ bướm đực. Phun thuốc trừ sâu nguồn gốc sinh học khi sâu non còn ở tuổi 1-2.',
    'Virus nhân đa diện NPV sinh học, Bacillus thuringiensis, Emamectin benzoate',
    'Pha chế phẩm virus NPV 20ml/bình 16 lít nước, phun khi thấy sâu non mới nở.',
    3,
    'Sổ tay Quản lý dịch hại Rau - FAVRI 2026'
),
(
    'LEAFY_VEG',
    'Sâu xanh da láng (Spodoptera exigua)',
    'Sâu non cắn thủng màng lá non, nhả tơ kéo gập mép lá lại làm tổ ẩn nấp bên trong ăn rỗng búp đọt rau, cắn phá mạnh nhất vào ban đêm.',
    'Phun chế phẩm sinh học lúc chiều tối muộn khi sâu bò ra khỏi tổ ăn lá. Luân phiên các nhóm hoạt chất sinh học để chống sâu quen thuốc.',
    'Spinosad, Indoxacarb, Vi sinh Bt',
    'Pha Spinosad 15ml/bình 16 lít nước phun đều tán rau lúc 17h30 chiều.',
    3,
    'Cục Bảo vệ Thực vật 2026'
),
(
    'LEAFY_VEG',
    'Dòi đục lá / Sâu vẽ bùa hại rau (Liriomyza sativae)',
    'Dòi non đục các đường hầm ngoằn ngoèo màu trắng bạc bên trong mô lá rau, làm lá mất diệp lục, khô héo úa vàng và rụng sớm.',
    'Đặt bẫy dính màu vàng xung quanh luống rau (dòi trưởng thành rất thích màu vàng). Ngắt bỏ và tiêu hủy các lá bị dòi đục nặng khi mật độ thấp.',
    'Abamectin sinh học, Dầu khoáng nông nghiệp, Azadirachtin',
    'Pha Abamectin 10ml + 15ml dầu khoáng/bình 16 lít nước, phun khi phát hiện vết đục mới.',
    5,
    'Cẩm nang IPM Rau an toàn - FAVRI 2026'
),
(
    'LEAFY_VEG',
    'Bọ trĩ và rầy mềm chích hút (Thrips & Aphis gossypii)',
    'Bọ trĩ và rầy chích hút nhựa ở ngọn non làm lá non xoăn tít, co rúm, mép lá cong queo, truyền bệnh virus khảm vàng xoăn lá không thể phục hồi.',
    'Tưới nước phun sương áp lực cao rửa trôi rầy rệp. Sử dụng màng phủ nông nghiệp màu bạc mặt trên phản chiếu ánh sáng xua đuổi côn trùng chích hút.',
    'Dầu khoáng SK Enspray 99EC, Thiamethoxam sinh học, Chế phẩm thảo mộc Neem',
    'Pha tinh dầu neem Azadirachtin 25ml/bình 16 lít nước phun định kỳ 5-7 ngày/lần.',
    3,
    'Viện Bảo vệ Thực vật 2026'
),
(
    'LEAFY_VEG',
    'Bệnh Thối nhũn vi khuẩn (Erwinia carotovora)',
    'Vết bệnh ban đầu như vết ủng nước ở gốc bẹ lá sát mặt đất, sau lan rất nhanh làm toàn bộ bẹ và thân cây thối rữa mềm nhũn, có mùi hôi khắm đặc trưng của vi khuẩn.',
    'Lên luống cao 20-30cm thoát nước tốt mùa mưa. Nhổ bỏ tiêu hủy ngay cây bệnh, rắc vôi bột vào ổ dịch khử trùng đất. Phun kháng sinh thực vật bảo vệ các luống xung quanh.',
    'Kasugamycin, Hợp chất Đồng sinh học, Oxolinic acid (Starner 20WP)',
    'Pha Kasugamycin 20ml/bình 16 lít nước phun lướt toàn bộ luống rau khi chớm thấy ổ bệnh.',
    5,
    'Tiêu chuẩn Quốc gia TCVN 11892-1:2017'
),
(
    'LEAFY_VEG',
    'Bệnh Lở cổ rễ cây con (Rhizoctonia solani)',
    'Cổ rễ sát mặt đất của cây rau con bị teo thắt lại màu nâu đen như bị thắt cổ chai, cây con gục ngã héo xanh rạp cả luống trong khi phần lá bên trên vẫn còn tươi.',
    'Xử lý đất kỹ bằng vôi bột trước khi gieo hạt. Không gieo mật độ quá dày làm cây con bị còi và ẩm ướt râm mát tạo điều kiện cho nấm phát triển.',
    'Validamycin, Trichoderma viride, Hợp chất Chitosan kích kháng',
    'Tưới gốc Validamycin pha 30ml/bình 16 lít nước hoặc tưới nấm Trichoderma 50g/10 lít nước.',
    5,
    'Sổ tay Bệnh hại Cây con Rau màu - FAVRI 2026'
),
(
    'LEAFY_VEG',
    'Bệnh Sương mai / Giả sương mai (Peronospora parasitica)',
    'Mặt trên lá xuất hiện các vết đốm màu vàng nhạt góc cạnh theo gân lá, mặt dưới lá phủ một lớp mốc sương màu trắng xám mịn màng, làm lá vàng rụi nhanh chóng.',
    'Giữ luống rau thông thoáng, tránh đọng nước trên lá qua đêm. Phun thuốc trừ nấm sinh học hoặc thuốc nội hấp bảo vệ khi thời tiết âm u sương mù ẩm ướt.',
    'Mancozeb (Dithane M-45), Metalaxyl, Fosetyl-Aluminium',
    'Pha Mancozeb 40g/bình 16 lít nước phun ướt đều mặt dưới của lá rau.',
    7,
    'Viện Bảo vệ Thực vật 2026'
),
(
    'LEAFY_VEG',
    'Bệnh Đốm lá thán thư (Cercospora & Colletotrichum)',
    'Trên phiến lá xuất hiện các đốm tròn nhỏ màu nâu sẫm tâm xám trắng có quầng nâu vàng xung quanh, làm thủng rách phiến lá rau, mẫu mã xấu xí.',
    'Tưới nước vào gốc rãnh, tránh tưới phun mưa mạnh làm giọt nước bắn mầm nấm từ đất lên lá rau. Thu gom lá già bên dưới đem chôn.',
    'Azoxystrobin (Amistar 250SC), Hợp chất Đồng Hydroxide',
    'Pha Amistar 10ml/bình 16 lít nước phun phủ bề mặt luống khi chớm xuất hiện đốm.',
    5,
    'Chi cục Trồng trọt & BVTV Lâm Đồng 2026'
),
(
    'LEAFY_VEG',
    'Bệnh Thối hạch trắng (Sclerotinia sclerotiorum)',
    'Thân và cuống lá rau bị ủng thối màu nâu, trên vết bệnh phát triển một lớp sợi nấm màu trắng muốt như bông gòn, sau đó vón cục lại thành các hạch nấm màu đen cứng như phân chuột.',
    'Cày sâu lật đất vùi lấp hạch nấm. Luân canh với cây trồng nước (lúa hoặc rau muống nước) để tiêu diệt hạch nấm trong đất.',
    'Iprodione, Nấm đối kháng Trichoderma harzianum',
    'Tưới đẫm chế phẩm nấm Trichoderma 500g/luống 100m2 để ký sinh tiêu diệt hạch nấm trong đất.',
    7,
    'Cẩm nang Bệnh học Nông nghiệp - ĐH Nông Lâm'
),
(
    'LEAFY_VEG',
    'QUY TẮC BẮT BUỘC KIỂM SOÁT DƯ LƯỢNG NITRAT (NO3-) TRƯỚC THU HOẠCH',
    'Rau tích tụ hàm lượng đạm Nitrat (NO3-) vượt ngưỡng giới hạn tối đa cho phép của Bộ Y tế, có thể chuyển hóa thành Nitrit gây ngộ độc methemoglobin và nguy cơ ung thư cho người tiêu dùng.',
    'BẮT BUỘC NGỪNG TOÀN BỘ PHÂN BÓN ĐẠM HÓA HỌC (Ure, DAP, NPK cao đạm) TRƯỚC THU HOẠCH ÍT NHẤT 10 ĐẾN 14 NGÀY. Chỉ tưới nước sạch trong giai đoạn này. Thu hoạch vào chiều mát lúc hàm lượng Nitrat trong mô lá giảm thấp nhất.',
    'Chỉ tưới nước sạch, tuyệt đối không dùng bất kỳ loại phân đạm hóa học nào',
    'Ngừng bón đạm 10-14 ngày trước khi cắt thu hoạch. Dùng test kit nhanh kiểm tra nồng độ NO3- dưới 500mg/kg (đối với rau ăn lá thông thường).',
    14,
    'Tiêu chuẩn Quốc gia TCVN 11892-1:2017 & QCVN 8-2:2011/BYT'
),
(
    'LEAFY_VEG',
    'Tiêu chuẩn kiểm soát nguồn nước tưới chống vi sinh vật (E.coli, Salmonella)',
    'Rau ăn sống bị nhiễm khuẩn đường ruột (Escherichia coli, Salmonella) do sử dụng nguồn nước thải sinh hoạt hoặc ao tù ô nhiễm để tưới rau, gây ngộ độc tiêu chảy cấp cho người ăn.',
    'Nguồn nước tưới phải là nước giếng khoan hoặc nước mặt từ kênh rạch đã qua kiểm nghiệm đạt chuẩn QCVN 08-MT. Tuyệt đối không lấy nước từ cống rãnh khu dân cư, bệnh viện hoặc trang trại chăn nuôi gia súc.',
    'Nước sạch đạt chuẩn sinh học, Hệ thống lọc lắng khử trùng Clo nhẹ hoặc Ozone',
    'Kiểm nghiệm định kỳ nguồn nước tưới 6 tháng/lần: Chỉ tiêu Salmonella phải âm tính, E.coli < 100 CFU/100ml.',
    0,
    'Tiêu chuẩn VietGAP Trồng trọt TCVN 11892-1:2017'
),
(
    'LEAFY_VEG',
    'Kiểm soát nguy cơ ô nhiễm kim loại nặng trong đất trồng (Chì Pb, Cadmi Cd, Asen As)',
    'Rau ăn lá hấp thu và tích tụ kim loại nặng độc hại từ đất bị ô nhiễm nước thải công nghiệp hoặc dùng phân bón giả kém chất lượng chứa tạp chất quặng độc.',
    'Vùng đất trồng rau phải cách xa khu công nghiệp, bệnh viện tối thiểu 2km, cách bãi rác tối thiểu 200m. Kiểm nghiệm đất trước khi canh tác. Bón nhiều phân hữu cơ hoai mục và vôi bột để cố định kim loại nặng, giảm khả năng cây trồng hấp thu.',
    'Vôi bột nông nghiệp khử chua, Phân hữu cơ hoai mục, Than sinh học (Biochar)',
    'Rải vôi bột 50-100kg/1000m2 kết hợp 2-3 tấn phân hữu cơ hoai mục nhằm đệm đất.',
    0,
    'Quy chuẩn kỹ thuật Quốc gia về Đất QCVN 01-188:2018/BNNPTNT'
),
(
    'LEAFY_VEG',
    'Quy trình ủ hoai mục phân chuồng bằng nấm đối kháng Trichoderma',
    'Bón phân tươi, phân bắc hoặc phân chuồng chưa ủ hoai làm lây lan mầm bệnh giun sán, vi khuẩn E.coli và hạt cỏ dại vào luống rau, làm xót rễ thối cổ rễ.',
    'CẤM TUYỆT ĐỐI BÓN PHÂN TƯƠI. Trộn phân chuồng (phân bò, heo, gà) với rơm rạ băm nhỏ theo tỷ lệ 7:3, bổ sung chế phẩm nấm Trichoderma và nước duy trì độ ẩm 55-60%. Đánh đống ủ cao 1.2-1.5m, phủ bạt kín. Đảo đống ủ 2 lần vào ngày thứ 15 và ngày thứ 30. Sau 45-60 ngày phân hoai mục tơi xốp không còn mùi hôi mới được sử dụng.',
    'Chế phẩm nấm đối kháng Trichoderma viride / harzianum, Rỉ mật đường',
    'Pha 1kg Trichoderma + 1 lít rỉ mật đường với nước tưới đều cho 1 tấn phân chuồng ủ.',
    0,
    'Quy chuẩn Phân bón Hữu cơ Quốc gia QCVN 01-189:2019/BNNPTNT'
),
(
    'LEAFY_VEG',
    'Quy tắc luân phiên thuốc sinh học và quản lý thời gian cách ly PHI',
    'Lạm dụng một loại thuốc làm sâu tơ và bọ nhảy bùng phát dịch do kháng thuốc, nguy cơ tồn dư hoạt chất BVTV trên rau thương phẩm khi đem bán.',
    'Tuân thủ nguyên tắc 4 đúng (Đúng thuốc, Đúng liều, Đúng lúc, Đúng cách). Luân phiên giữa 3 nhóm: Vi sinh (Bt, NPV) -> Thảo mộc (Neem Azadirachtin) -> Sinh học (Spinosad, Abamectin). BẮT BUỘC tuân thủ thời gian cách ly (PHI) ghi trên nhãn thuốc trước khi thu hoạch.',
    'Chế phẩm vi sinh Bt, Spinosad, Tinh dầu Neem, Emamectin benzoate',
    'Tuân thủ PHI tối thiểu: Bt (3 ngày), Spinosad (3 ngày), Neem (3 ngày), Abamectin (5-7 ngày).',
    5,
    'Cục Bảo vệ Thực vật & TCVN 11892-1:2017'
),
(
    'LEAFY_VEG',
    'Kỹ thuật gieo ươm cây con trên khay xốp giá thể sạch bệnh',
    'Gieo hạt trực tiếp ngoài ruộng đất gồ ghề dễ bị kiến cắn hạt, mưa xói mòn trôi dạt và mầm bệnh lở cổ rễ tấn công cây con non nớt.',
    'Sử dụng khay xốp (84 hoặc 112 lỗ), phối trộn giá thể gồm 50% xơ dừa đã xử lý chất chát tanin + 30% phân trùn quế + 20% trấu hun. Ngâm ủ hạt giống nứt nanh rồi tra vào từng lỗ khay, đặt khay trong nhà ươm có lưới ngăn côn trùng và mái che mưa.',
    'Khay xốp gieo hạt chuyên dụng, Mụn dừa xử lý, Phân trùn quế sạch bệnh',
    'Gieo 1-2 hạt/lỗ khay, tưới phun sương giữ ẩm mỗi ngày 2 lần, đưa ra ruộng trồng sau 12-15 ngày.',
    0,
    'Cẩm nang Khuyến nông Canh tác Rau công nghệ cao 2026'
),
(
    'LEAFY_VEG',
    'Kỹ thuật sử dụng bẫy dính màu vàng và màng phủ nông nghiệp xua đuổi côn trùng',
    'Bọ nhảy, bọ phấn trắng và ruồi đục lá bay từ ngoài đồng vào cắn phá rau liên tục, buộc người trồng phải phun xịt thuốc hóa học nhiều lần.',
    'Cắm các tấm bẫy dính màu vàng (kích thước 20x30cm) trên luống rau với khoảng cách 5-7m/tấm, độ cao mép dưới bẫy ngang mặt ngọn rau. Sử dụng màng phủ nông nghiệp chuyên dụng có 2 mặt (mặt đen úp xuống diệt cỏ, mặt bạc ngửa lên phản xạ ánh sáng mặt trời làm chói mắt xua đuổi rầy mềm và bọ trĩ).',
    'Tấm bẫy dính màu vàng keo chuyên dụng chịu nắng mưa, Màng phủ nông nghiệp mặt bạc',
    'Đặt 40-50 bẫy dính vàng/1000m2 luống rau, thay mới khi keo dính kín côn trùng.',
    0,
    'Sổ tay Nông nghiệp Sinh thái IPM - FAO & FAVRI 2026'
),
(
    'LEAFY_VEG',
    'Chế độ bón lót và bón thúc cân đối dinh dưỡng cho rau ăn lá ngắn ngày',
    'Bón thừa phân hóa học làm cây non mềm yếu dễ đổ ngã và nhiễm bệnh thối nhũn, bón thiếu dinh dưỡng làm rau còi cọc đắng chát.',
    'Bón lót: 100% phân chuồng hoai mục + 100% lân super + 30% vôi bột trước khi lên luống. Bón thúc: Chia làm 3 lần (lần 1: 7 ngày sau trồng; lần 2: 14 ngày sau trồng; lần 3: 20 ngày sau trồng). Ưu tiên sử dụng phân hữu cơ khoáng lỏng hoặc đạm cá ủ vi sinh pha loãng tưới gốc.',
    'Phân hữu cơ vi sinh, Phân trùn quế, Đạm cá sinh học thủy phân',
    'Pha loãng đạm cá hữu cơ 20ml/10 lít nước tưới quanh gốc rau, ngừng tưới 10 ngày trước thu hoạch.',
    10,
    'Quy chuẩn Kỹ thuật Sản xuất Rau an toàn - FAVRI'
),
(
    'LEAFY_VEG',
    'Bệnh Thối đen rễ và héo vàng cây (Fusarium oxysporum)',
    'Rau bị vàng lá từ dưới gốc lên, các lá dưới héo rũ ban ngày ban đêm hồi phục nhẹ rồi sau đó vàng rụi toàn cây, rễ cây bị thối đen nghẹt mạch dẫn dinh dưỡng.',
    'Trồng rau luân canh với các cây họ hành hoa, tỏi hoặc ngô để cắt đứt mầm nấm Fusarium trong đất. Cải tạo độ chua đất bằng vôi bột nâng pH > 6.0.',
    'Nấm đối kháng Trichoderma harzianum, Hoạt chất sinh học Chitosan',
    'Tưới gốc dung dịch Trichoderma 100g/20 lít nước tưới đều khắp mặt luống trước khi cấy rau.',
    0,
    'Viện Nghiên cứu Rau quả 2026'
),
(
    'LEAFY_VEG',
    'Kỹ thuật xử lý đất bằng phương pháp che phủ nylon năng lượng mặt trời (Solarization)',
    'Đất ruộng canh tác nhiều vụ liên tục bị tích tụ ổ nấm bệnh thối nhũn, tuyến trùng và nhộng bọ nhảy dưới lòng đất không thể xử lý triệt để bằng thuốc.',
    'Sau khi thu hoạch vụ trước, cày xới sâu đất 20-25cm, rải vôi bột (50kg/1000m2) và tưới nước đẫm bão hòa độ ẩm. Dùng màng nylon trắng trong suốt phủ kín mặt ruộng, chèn chặt mép bạt để ánh nắng mặt trời đốt nóng nhiệt độ đất lên 50-60 độ C trong 15-20 ngày để hấp chín diệt sạch mầm bệnh.',
    'Màng nylon PE trong suốt độ dày 0.03-0.05mm, Vôi bột nông nghiệp',
    'Phủ kín đất phơi nắng liên tục 2-3 tuần vào mùa hè nắng gắt trước khi gieo trồng vụ mới.',
    0,
    'Sổ tay Khử trùng đất Sinh học - FAO 2026'
),
(
    'LEAFY_VEG',
    'Bệnh Đốm vòng lá cải (Alternaria brassicae)',
    'Trên lá già xuất hiện các đốm bệnh hình tròn màu nâu sẫm đến đen với nhiều vòng tròn đồng tâm đặc trưng, vết bệnh già bị giòn thủng lỗ chỗ.',
    'Vệ sinh đồng ruộng thu dọn tàn dư vụ trước. Không tưới nước phun vào chiều tối làm đọng nước qua đêm. Phun thuốc trừ nấm sinh học bảo vệ lá.',
    'Difenoconazole, Chlorothalonil sinh học, Chiết xuất nấm men đối kháng',
    'Pha Difenoconazole 10ml/bình 16 lít nước phun lướt khi thấy các đốm bệnh đầu tiên.',
    7,
    'Viện Bảo vệ Thực vật 2026'
),
(
    'LEAFY_VEG',
    'Kỹ thuật canh tác trong nhà lưới chắn côn trùng công nghệ cao',
    'Sâu bướm, bọ nhảy và côn trùng chích hút xâm nhập ồ ạt từ các ruộng lân cận gây hại liên tục, khó kiểm soát dư lượng thuốc BVTV.',
    'Dựng nhà lưới kín bằng lưới mùng chống côn trùng khẩu độ 25-32 mesh. Thiết kế cửa ra vào 2 lớp có phòng đệm ngăn côn trùng lọt vào khi đóng mở. Trồng rau trong nhà lưới giúp ngăn chặn trên 95% côn trùng gây hại, giảm 80% nhu cầu sử dụng thuốc BVTV.',
    'Lưới mùng chống côn trùng PE 25-32 mesh, Khung vòm thép mạ kẽm',
    'Kiểm tra định kỳ vá kín các vết rách trên lưới mùng, vệ sinh bề mặt lưới hàng năm.',
    0,
    'Cẩm nang Nông nghiệp Công nghệ cao - FAVRI 2026'
),
(
    'LEAFY_VEG',
    'Quy trình ghi chép nhật ký đồng ruộng điện tử chuẩn VietGAP',
    'Nông hộ canh tác nhưng không ghi chép nhật ký, hoặc ghi sai lệch ngày bón phân, ngày phun thuốc và thời gian cách ly, dẫn tới bị tước chứng nhận VietGAP hoặc không xuất bán được vào siêu thị.',
    'Bắt buộc ghi chép chi tiết vào phần mềm nhật ký điện tử (AgriLog AI) trong vòng 24 giờ sau khi thực hiện bất kỳ công việc nào: Tên vật tư nông nghiệp, nguồn gốc xuất xứ, liều lượng sử dụng, ngày thực hiện, tên người thao tác và ngày dự kiến thu hoạch đảm bảo đúng PHI.',
    'Phần mềm Nhật ký điện tử AgriLog AI, Sổ nhật ký đồng ruộng đóng dấu HTX',
    'Chụp ảnh bao bì vật tư và hình ảnh hiện trường lưu trữ đám mây kèm tọa độ GPS.',
    0,
    'Tiêu chuẩn Quốc gia TCVN 11892-1:2017 Trồng trọt'
),
(
    'LEAFY_VEG',
    'Tiêu chuẩn thu hoạch, sơ chế và đóng gói rau an toàn VietGAP',
    'Rau thu hoạch bị dập nát, nhiễm bẩn vi sinh vật do để tiếp xúc với đất cát, dụng cụ thu hoạch rỉ sét bẩn thỉu, làm rau nhanh thối hỏng và không đạt tiêu chuẩn kiểm nghiệm an toàn thực phẩm.',
    'Thu hoạch vào sáng sớm (trước 8h) hoặc chiều mát khi ráo sương. Dùng dao kéo bằng inox sắc bén cắt cách gốc 1-2cm, xếp nhẹ nhàng vào sọt nhựa có lót vải sạch. Không để rau chạm trực tiếp nền đất. Chuyển ngay về nhà sơ chế có mái che, cắt tỉa lá già úa, rửa bằng nước sạch sục ozone khử trùng, để ráo nước rồi đóng gói vào túi nilon có đục lỗ thông khí dán nhãn truy xuất nguồn gốc.',
    'Dao kéo Inox chuyên dụng, Thùng sọt nhựa có lỗ thoáng khí, Nước sạch sục khí Ozone',
    'Rửa bằng nước sạch đạt chuẩn nước sinh học QCVN 01-1:2018/BYT, đóng gói bảo quản mát 10-15 độ C.',
    0,
    'Quy chuẩn Kỹ thuật Thu hoạch và Sơ chế Rau VietGAP - Cục Trồng trọt 2026'
);
