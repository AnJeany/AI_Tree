# Project QLDACNTT - Agent Rules

@[Global Agent Rules](~/.agents/AGENTS.md)

## Project-Specific Rules

- Ngôn ngữ chính: **Tiếng Việt** — luôn trả lời bằng tiếng Việt trừ khi code/technical terms.
- Project này là quản lý dự án CNTT (Scrum 8 tuần).
- Khi code, ưu tiên đơn giản và dễ maintain.
- **Xác nhận thao tác file & cài đặt (Bắt buộc tuyệt đối)**: LUÔN LUÔN hỏi và chờ người dùng xác nhận rõ ràng ("ok", "đồng ý", "làm đi") trước khi thực hiện bất kỳ thao tác tạo mới, chỉnh sửa, ghi đè hoặc xóa bất kỳ file/thư mục nào, hoặc chạy lệnh cài đặt gói/công cụ. Khi hỏi, phải nêu rõ **cho từng file/gói riêng biệt**:
  1. Loại thao tác (Tạo mới / Sửa / Xóa / Cài đặt).
  2. Đường dẫn file hoặc tên gói/công cụ.
  3. Chi tiết nội dung thay đổi trên từng file (thêm/sửa/xóa gì cụ thể, không gộp chung) và lý do cần thực hiện để người dùng duyệt ngay không cần hỏi lại.
- **Cập nhật tiến trình & quyết định (Bắt buộc)**: Mỗi khi có quyết định kỹ thuật/nghiệp vụ mới hoặc hoàn thành/thay đổi tiến trình công việc, BẮT BUỘC phải cập nhật kịp thời vào `docs/decisions.md` và `docs/process.md` để đảm bảo bất kỳ thành viên nào tiếp nhận dự án đều nắm bắt được toàn bộ tiến độ.
- **Tự động áp dụng các skill tiết kiệm token (.agents/skills)**:
  - **rtk-optimizer**: Tự động áp dụng cho các lệnh shell/terminal có đầu ra dài (pytest, git log, git status, v.v.) bằng cách thêm các cờ rút gọn tối đa (như `-q`, `--tb=short`, `--oneline -n 5`) để loại bỏ 70-90% token rác.
  - **headroom**: Tự động nén và phân khúc ngữ cảnh khi đọc file lớn (>200 dòng) hoặc log; chỉ đọc đúng phạm vi dòng cần thiết (`StartLine`/`EndLine`), tóm tắt JSON/dữ liệu trước khi đưa vào ngữ cảnh.
  - **ponytail**: Chế độ dev tinh gọn, YAGNI, ưu tiên thư viện chuẩn, tránh code thừa, tránh vẽ thêm abstraction gây lãng phí token.
  - **Súc tích**: Ưu tiên câu trả lời trực tiếp, rõ ràng, tập trung vào kỹ thuật, loại bỏ phần mào đầu và kết luận rườm rà.
