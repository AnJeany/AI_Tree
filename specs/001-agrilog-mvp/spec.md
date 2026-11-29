# Feature Specification: AgriLog AI Core MVP System

**Feature Branch**: `001-agrilog-mvp`  
**Created**: 2026-11-22  
**Status**: Draft  
**Input**: Hệ thống Quản lý Nhật ký Canh tác Thông minh Tích hợp Trợ lý AI Kỹ sư Nông nghiệp (AgriLog AI) - 100% thuần phần mềm  

---

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Ghi Nhật ký Canh tác 1-Chạm Kèm Chụp Ảnh Thực Địa (Priority: P1)

Là một nông dân bận rộn trên đồng ruộng, tôi muốn ghi nhận nhanh hoạt động chăm sóc cây trồng (bón phân, phun thuốc, làm cỏ) bằng cách chụp ảnh và chọn danh mục sẵn có, để hoàn thành nhật ký trong vòng dưới 1 phút mà không cần gõ bàn phím phức tạp.

**Why this priority**: Đây là giá trị cốt lõi giải quyết "nỗi đau" lớn nhất của người nông dân (ngại gõ chữ, lười ghi sổ sách dẫn đến mất chứng nhận VietGAP).

**Independent Test**: Nông dân mở app, bấm "Ghi nhật ký", chụp ảnh cành cây, chọn loại phân bón và khối lượng từ danh mục $\rightarrow$ Lưu thành công và hiển thị ngay trên timeline mùa vụ.

**Acceptance Scenarios**:
1. **Given** Nông dân đang ở màn hình mùa vụ hiện tại, **When** bấm "Thêm nhật ký" và chụp ảnh qua camera điện thoại, **Then** hệ thống tự động lưu ảnh, tự động trích xuất thời gian và tọa độ thực địa gắn kèm bản ghi.
2. **Given** Nông dân thực hiện bón phân, **When** chọn loại phân từ danh sách gợi ý và nhập số lượng, **Then** hệ thống tự động cộng dồn chi phí vào bảng tổng kết mùa vụ.
3. **Given** Nông dân chọn hoạt động phun thuốc bảo vệ thực vật, **When** chọn loại thuốc BVTV có trong danh mục, **Then** hệ thống hiển thị thời gian cách ly (PHI) tương ứng và kích hoạt cảnh báo an toàn thu hoạch.

---

### User Story 2 - Lập Kế hoạch Mùa vụ & Tự Động Khóa Thu Hoạch Cách Ly PHI (Priority: P1)

Là một cán bộ kỹ thuật HTX hoặc nông dân, tôi muốn hệ thống tự động tạo lịch chăm sóc mẫu theo từng giai đoạn phát triển của cây trồng và tự động khóa an toàn không cho thu hoạch sớm khi đang trong thời gian cách ly thuốc BVTV, nhằm đảm bảo nông sản không bị tồn dư hóa chất khi xuất bán.

**Why this priority**: Bảo vệ uy tín mã số vùng trồng của HTX và tính mạng/sức khỏe người tiêu dùng, ngăn chặn việc thu hoạch nông sản trước thời hạn an toàn.

**Independent Test**: Khi có nhật ký phun thuốc BVTV (thời gian cách ly 7 ngày), hệ thống hiển thị biểu tượng cảnh báo màu đỏ trên lịch và khóa nút "Xác nhận thu hoạch" trong đúng 7 ngày.

**Acceptance Scenarios**:
1. **Given** Nông dân tạo mùa vụ mới với giống cây và ngày xuống giống cụ thể, **When** xác nhận tạo vụ, **Then** hệ thống tự động sinh ra danh sách các mốc chăm sóc dự kiến (bón lót, tỉa cành, bón thúc đợt 1-2).
2. **Given** Nông dân vừa lưu nhật ký phun thuốc BVTV có PHI = 7 ngày, **When** xem màn hình mùa vụ, **Then** hệ thống hiển thị đồng hồ đếm ngược ngày an toàn và khóa tính năng kết thúc vụ/thu hoạch cho đến khi hết 7 ngày.
3. **Given** Đến ngày có lịch chăm sóc theo kế hoạch, **When** đến khung giờ nhắc việc định kỳ (ví dụ: 06h30 sáng), **Then** điện thoại nông dân nhận được thông báo đẩy (Push Notification) nhắc nhở việc cần làm trong ngày.
4. **Given** Đến ngày bón phân nhưng thời tiết mưa to hoặc đất chưa ráo, **When** Nông dân chọn "Hoãn lịch" và chọn lý do (Mưa to / Đất ướt / Cây chưa ra đọt), **Then** hệ thống tự động lùi mốc chăm sóc này (và các mốc phụ thuộc) thêm 3–5 ngày theo nhu cầu thực tế.

---

### User Story 3 - Hỏi Đáp Kỹ Thuật Canh Tác Với Trợ Lý AI Kỹ Sư Nông Nghiệp (Priority: P2)

Là một người làm vườn gặp vấn đề sâu bệnh bất thường trên cây trồng, tôi muốn đặt câu hỏi bằng văn bản cho Trợ lý AI và nhận lại phác đồ điều trị, liều lượng pha thuốc chuẩn theo tài liệu khuyến nông VietGAP ngay tức thì, để xử lý sâu bệnh kịp thời mà không phải chờ kỹ sư đến tận nơi.

**Why this priority**: Cung cấp tri thức nông nghiệp chính xác 24/7, loại bỏ tình trạng nông dân bị các đại lý bán thuốc tư vấn thuốc đắt tiền hoặc sai bệnh.

**Independent Test**: Gửi câu hỏi *"Cây bưởi 3 năm tuổi bị xì mủ thân thì dùng thuốc gì và cách ly mấy ngày?"* $\rightarrow$ AI trả lời phác đồ trị bệnh chuẩn, hướng dẫn cạo vỏ quét thuốc và nhắc nhở thời gian cách ly, từ chối trả lời các câu hỏi không liên quan đến nông nghiệp.

**Acceptance Scenarios**:
1. **Given** Nông dân đang ở màn hình Chatbot AI, **When** nhập câu hỏi về triệu chứng vàng lá rụng hoa, **Then** AI trả lời trong vòng dưới 3 giây với thông tin bệnh hại và tên các hoạt chất điều trị được phép dùng.
2. **Given** Người dùng hỏi một câu không thuộc lĩnh vực nông nghiệp (ví dụ: viết code, làm thơ, chính trị), **When** bấm gửi, **Then** AI lịch sự từ chối và nhắc nhở vai trò chuyên môn kỹ sư nông nghiệp.
3. **Given** Người dùng hỏi lại một câu hỏi phổ biến đã có trong bộ nhớ đệm (cache), **When** gửi câu hỏi, **Then** hệ thống trả về câu trả lời chuẩn ngay lập tức mà không cần gọi API bên ngoài.

---

### User Story 4 - Cán Bộ HTX Giám Sát Tập Trung & Thẩm Định Quy Trình Trên Web Admin (Priority: P2)

Là một cán bộ kỹ thuật của Hợp tác xã, tôi muốn theo dõi tập trung toàn bộ các thửa ruộng của các hộ xã viên trên giao diện Web, duyệt quy trình chăm sóc và phát lệnh cảnh báo dịch bệnh diện rộng khi phát hiện ổ dịch, để quản lý chất lượng vùng trồng đồng bộ.

**Why this priority**: Tạo cầu nối quản trị giữa HTX và nông dân, đảm bảo tính tuân thủ quy trình đồng loạt trên quy mô hàng chục hộ.

**Independent Test**: Cán bộ kỹ thuật đăng nhập Web Admin, xem danh sách 30 hộ xã viên, phát hiện 1 hộ báo ổ rệp sáp $\rightarrow$ Bấm nút "Phát cảnh báo dịch hại" $\rightarrow$ Toàn bộ xã viên trồng cùng loại cây nhận được thông báo khẩn cấp trên app di động.

**Acceptance Scenarios**:
1. **Given** Cán bộ HTX mở trang Dashboard, **When** truy cập màn hình giám sát, **Then** hệ thống hiển thị bản đồ trực quan các thửa ruộng với mã màu tương ứng (Xanh: Bình thường, Đỏ: Đang cách ly thuốc, Vàng: Có cảnh báo dịch bệnh).
2. **Given** Nông dân gửi kế hoạch mùa vụ mới, **When** Cán bộ kỹ thuật xem xét và phát hiện sai quy chuẩn, **Then** Cán bộ bấm "Yêu cầu chỉnh sửa" kèm lý do phản hồi về điện thoại của nông dân.
3. **Given** Cán bộ kích hoạt cảnh báo dịch bọ xít muỗi trên diện rộng, **When** bấm xác nhận gửi, **Then** toàn bộ nông dân trong khu vực nhận được thông báo đẩy kèm hướng dẫn phòng ngừa.

---

### User Story 5 - Hạch Toán Chi Phí & Xuất Báo Cáo Nhật Ký Chuẩn VietGAP (Priority: P3)

Là một nông dân và cán bộ HTX chuẩn bị đón đoàn kiểm tra chứng nhận, tôi muốn xuất toàn bộ dữ liệu nhật ký của mùa vụ thành file biểu mẫu chuẩn hóa (PDF/Excel) có đầy đủ ảnh minh chứng và bảng kê chi phí đầu vào, để nộp cho cơ quan chứng nhận mà không phải chép tay lại.

**Why this priority**: Giải quyết khâu nghiệm thu giấy tờ thủ tục hành chính cuối vụ, số hóa minh bạch nguồn gốc nông sản.

**Independent Test**: Chọn một mùa vụ đã hoàn thành $\rightarrow$ Bấm "Xuất sổ nhật ký VietGAP" $\rightarrow$ Tải về file PDF chuẩn biểu mẫu của Cục Trồng trọt với đầy đủ bảng phân bón, bảo vệ thực vật, thu hoạch và ảnh chụp thực địa.

**Acceptance Scenarios**:
1. **Given** Mùa vụ đã ghi chép đầy đủ các lần bón phân/phun thuốc, **When** người dùng chọn "Xuất báo cáo PDF", **Then** hệ thống xuất file chuẩn format có logo HTX, tên hộ, diện tích, chi tiết từng ngày thực hiện và hình ảnh đính kèm.
2. **Given** Cán bộ kỹ thuật muốn đánh giá hiệu quả kinh tế, **When** mở báo cáo thống kê, **Then** hệ thống hiển thị biểu đồ so sánh chi phí giống, phân, thuốc và doanh thu dự kiến.

---

## Edge Cases

- **Nông dân chụp ảnh trong điều kiện trời tối hoặc ảnh mờ:** Hệ thống hiển thị cảnh báo ảnh chất lượng thấp và cho phép chụp lại hoặc lưu kèm ghi chú.
- **Không có tín hiệu định vị GPS:** Hệ thống lấy vị trí mặc định của thửa ruộng đã đăng ký trong hồ sơ và đánh dấu cờ "Tọa độ ước tính".
- **Nông dân vô tình xóa nhầm nhật ký đã ghi:** Hệ thống áp dụng cơ chế xóa mềm (Soft Delete) và lưu vết vào Audit Trail; chỉ Cán bộ kỹ thuật HTX mới có quyền khôi phục hoặc xóa vĩnh viễn.
- **Tài khoản nông dân nhập sai tên phân/thuốc ngoài danh mục:** Hệ thống cho phép nhập tay nhưng gắn nhãn "Vật tư tự khai báo - Chờ cán bộ HTX duyệt".
- **Hết hạn ngạch gọi API AI:** Hệ thống tự động chuyển sang cơ chế trả lời bằng bộ câu hỏi thường gặp (FAQ) lưu sẵn trong CSDL và thông báo người dùng thử lại sau.

---

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Hệ thống PHẢI hỗ trợ 3 vai trò người dùng riêng biệt: Quản trị viên hệ thống (Admin), Cán bộ kỹ thuật HTX, Hộ Nông dân với chính sách phân quyền dữ liệu độc lập.
- **FR-002**: Hệ thống PHẢI cho phép Nông dân tạo và quản lý hồ sơ thửa ruộng (tên ruộng, diện tích $\text{m}^2$, loại đất, vị trí địa lý).
- **FR-003**: Hệ thống PHẢI cài đặt sẵn quy trình canh tác chuẩn VietGAP cho **3 loại cây trồng chủ lực vùng Đông Nam Bộ**: Bưởi Da Xanh, Sầu Riêng (Ri6/Monthong) và Rau ăn lá ngắn ngày (Cải xanh/Xà lách - chu kỳ 30 ngày phục vụ demo kiểm thử nhanh).
- **FR-004**: Hệ thống PHẢI tích hợp camera trên thiết bị di động để chụp ảnh trực tiếp hoạt động canh tác và tự động gắn thông tin thời gian thực.
- **FR-005**: Hệ thống PHẢI cung cấp danh mục chuẩn hóa về phân bón và thuốc bảo vệ thực vật được phép sử dụng theo tiêu chuẩn VietGAP.
- **FR-006**: Khi ghi nhận phun thuốc BVTV, hệ thống PHẢI tự động tính toán ngày kết thúc cách ly và khóa chức năng ghi nhận thu hoạch cho đến hết thời hạn an toàn (PHI).
- **FR-007**: Hệ thống PHẢI tự động gửi thông báo đẩy (Push Notification) đến điện thoại nông dân vào khung giờ quy định để nhắc việc chăm sóc theo lịch.
- **FR-008**: Hệ thống PHẢI tích hợp trợ lý AI xử lý ngôn ngữ tự nhiên để trả lời các câu hỏi kỹ thuật canh tác bằng tiếng Việt.
- **FR-009**: Trợ lý AI PHẢI có cơ chế kiểm duyệt câu hỏi, từ chối trả lời các chủ đề ngoài phạm vi nông nghiệp và lưu trữ toàn bộ lịch sử hỏi đáp.
- **FR-010**: Hệ thống PHẢI có Web Portal dành riêng cho Cán bộ HTX để xem xét, phê duyệt hoặc từ chối kế hoạch canh tác của nông hộ.
- **FR-011**: Web Portal PHẢI cung cấp tính năng phát cảnh báo dịch bệnh diện rộng từ Cán bộ kỹ thuật đến toàn bộ hộ nông dân trong cùng khu vực.
- **FR-012**: Hệ thống PHẢI có khả năng tổng hợp toàn bộ nhật ký của một mùa vụ và xuất ra file tài liệu định dạng PDF/Excel chuẩn biểu mẫu lưu trữ VietGAP.
- **FR-013**: Hệ thống PHẢI ghi vết lịch sử chỉnh sửa (Audit Trail) cho mọi thao tác sửa đổi hoặc xóa dữ liệu nhật ký đồng ruộng.
- **FR-014**: Hệ thống PHẢI hỗ trợ cơ chế dời/hoãn lịch linh hoạt (Dynamic Rescheduling): Cho phép Nông dân lùi ngày chăm sóc kèm lý do khách quan (thời tiết mưa, đất ướt, đọt chưa ra) và tự động cập nhật lại các mốc lịch kế tiếp.

---

### Key Entities

- **User (Người dùng):** Đại diện cho người sử dụng hệ thống (Họ tên, số điện thoại, mật khẩu mã hóa, vai trò: Nông dân / Cán bộ HTX / Admin).
- **Farm / Field (Thửa ruộng / Lô đất):** Đại diện cho diện tích đất canh tác thuộc sở hữu của hộ nông dân (Tên thửa, diện tích, vị trí địa lý, trạng thái đất).
- **Crop Season (Mùa vụ):** Đại diện cho chu kỳ sản xuất (Tên vụ mùa, loại cây trồng/giống, ngày bắt đầu xuống giống, ngày dự kiến thu hoạch, trạng thái vụ mùa).
- **Care Schedule (Lịch chăm sóc mẫu):** Quy trình kỹ thuật tiêu chuẩn cho từng loại cây (Giai đoạn sinh trưởng, ngày tương đối sau gieo trồng, hành động cần làm, loại vật tư khuyến nghị).
- **Farming Activity Log (Nhật ký canh tác):** Nhật ký thực tế từng ngày (Mã mùa vụ, loại hoạt động: bón phân/phun thuốc/làm cỏ/thu hoạch, thời gian thực hiện, ảnh chụp minh chứng, số lượng vật tư, chi phí phát sinh, cờ cách ly PHI).
- **Agricultural Supply (Danh mục Vật tư Nông nghiệp):** Cơ sở dữ liệu phân bón, thuốc BVTV (Tên thương mại, hoạt chất, công dụng, liều lượng chuẩn, thời gian cách ly PHI bắt buộc tính bằng ngày).
- **AI Chat Session & Message (Phiên hội thoại AI):** Lưu trữ lịch sử hỏi đáp kỹ thuật giữa nông dân và trợ lý ảo (Mã người dùng, câu hỏi, câu trả lời, thời gian phản hồi, đánh giá hữu ích).
- **Pest Warning (Cảnh báo Dịch hại):** Thông báo khẩn cấp từ HTX (Tiêu đề, loại sâu bệnh, vùng ảnh hưởng, mức độ nguy cơ, biện pháp xử lý tạm thời).

---

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Nông dân hoàn thành việc tạo 1 bản ghi nhật ký canh tác (chụp ảnh + chọn vật tư) trong thời gian **dưới 60 giây**.
- **SC-002**: 100% các lần phun thuốc bảo vệ thực vật đều được hệ thống tự động gán nhãn thời gian cách ly (PHI) và khóa an toàn thu hoạch chính xác tuyệt đối.
- **SC-003**: Trợ lý AI phản hồi câu hỏi kỹ thuật canh tác với thời gian chờ trung bình **dưới 3 giây** cho mỗi lượt hỏi đáp.
- **SC-004**: Độ chính xác thông tin kỹ thuật nông nghiệp của Chatbot AI đạt $\ge 85\%$ khi đối chiếu với tài liệu khuyến nông chính thống.
- **SC-005**: 100% dữ liệu nhật ký mùa vụ có thể xuất ra file PDF đạt chuẩn format kiểm tra của VietGAP chỉ sau 1 lần bấm nút.
- **SC-006**: Hệ thống phục vụ mượt mà tối thiểu 30 người dùng hoạt động đồng thời (kịch bản mô phỏng 1 HTX) mà không xảy ra tình trạng sập hoặc nghẽn dịch vụ.

---

## Assumptions & Boundaries

- **100% Thuần Phần Mềm:** Dự án không sử dụng bất kỳ thiết bị phần cứng IoT cắm đất (cảm biến pH, độ ẩm đất, NPK) hay trạm thời tiết vật lý nào. Mọi dữ liệu môi trường và tình trạng đồng ruộng được thu thập thông qua tương tác người dùng và camera điện thoại thông thường.
- **Thiết bị Người dùng:** Hộ nông dân sở hữu điện thoại thông minh chạy Android hoặc iOS có kết nối Internet (4G hoặc Wifi) khi gửi dữ liệu lên máy chủ.
- **Khoanh vùng Địa bàn & Cây trồng (Đông Nam Bộ):** Phiên bản tập trung chuyên sâu dữ liệu quy trình canh tác và bệnh hại cho 3 loại cây đặc trưng vùng Đông Nam Bộ (Bưởi Da Xanh, Sầu Riêng, Rau ăn lá VietGAP) dựa trên tài liệu khuyến nông của Viện Cây ăn quả Miền Nam (SOFRI) và Sở NN&PTNT địa phương.
- **Cơ sở Tri thức AI:** Dữ liệu hỏi đáp sâu bệnh được tổng hợp từ nguồn tài liệu khuyến nông mở và quy trình kỹ thuật chuẩn của Bộ Nông nghiệp & PTNT Việt Nam.
- **Phạm vi Ngoài dự án (Out-of-Scope):** Dự án không bao gồm sàn thương mại điện tử mua bán nông sản, không tự phát triển thiết bị phần cứng IoT cắm đất, không tích hợp cổng thanh toán trực tuyến phức tạp và không tự huấn luyện mô hình ngôn ngữ lớn từ đầu.
