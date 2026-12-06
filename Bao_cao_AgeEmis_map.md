# AgeEmis — bản cập nhật map và vũ khí khởi đầu

## Có trong bản mã

- Đổi tên hiển thị trong project, preset Android và màn hình đầu thành **AgeEmis**. Package Android được giữ như bản thử trước để tránh tự ý thay định danh.
- Map chủ đề nền đường phố đơn giản, vẽ theo tọa độ tile và khu vực 8×8; chỉ vẽ vùng gần màn hình, không giữ danh sách vô hạn các khu vực từng đi qua. Camera theo nhân vật, nút điều khiển cố định trên màn hình, quái xuất hiện quanh camera. Các tile khi quay lại cùng tọa độ dùng cùng seed.
- Đây là map 2D sinh theo tọa độ, không phải địa hình 3D; không có biên gameplay cố định trong bản thử. Tọa độ máy có giới hạn và độ chính xác giảm khi đi cực xa; chưa có floating origin, nên chưa khẳng định vô hạn tuyệt đối. Chưa có vật thể tương tác, phá hủy, nhiệm vụ, nhiều chủ đề hoặc lưu thay đổi map.
- Chuyển động chân người chơi, dao động quái và vệt tấn công bằng hình vẽ code; dùng SFX/VFX sẵn có. Đây là đồ họa và chuyển động thử, không phải pixel asset/rig/animation sản xuất hoàn chỉnh. Mục tiêu SFX/VFX riêng cho mọi thứ còn chưa đạt.
- Nạp danh sách dữ liệu **176 vũ khí** từ `game/data/weapons.json`. Bản này chỉ dùng một vũ khí khởi đầu `K01-V01` (kiếm đơn F+): sát thương 20,4; tốc độ 1,42 hit/giây; tầm 119; đẩy lùi 27 px trong 0,15 giây; bị động P01 tăng 30% sát thương mỗi hit thứ 4. Skill diện rộng màu tím là skill thử của nhân vật, **không phải A01** của vũ khí.
- Chưa có chọn/trang bị 176 vũ khí, các skill/chủ động còn lại, chế tạo, độ bền, Rune, talent hay Block. Dữ liệu `block_pct_proposed` chưa được thực thi; cửa sổ block và cách kết hợp chống chịu vẫn cần chốt.

## Kiểm tra

- Đã kiểm tra bằng Python: dữ liệu có 176 mã không trùng và file cần thiết tồn tại.
- Đã thêm test GUT cho tọa độ âm, đường biên chunk, tính xác định và dữ liệu kiếm đầu. **Chưa chạy Godot/GUT hoặc xuất APK** trong môi trường này; cần GitHub Actions chạy thật.
- Chưa đo FPS, thời gian khung hình, RAM hoặc thời gian đi dài trên điện thoại Android yếu/32-bit; điều kiện map và hiệu năng cần thử.
- SFX/VFX: giữ các file và giới hạn kênh của bản trước, nhạc nền/ambient và sự kiện map còn thiếu. Chưa đánh dấu giai đoạn hoàn thành.

## Kiểm tra trên điện thoại sau build

1. Đi thẳng qua nhiều màn hình theo cả bốn hướng, rồi quay lại: vùng cũ có tái tạo giống trước không.
2. Vừa chạy vừa kéo skill, bấm đánh; vùng ngắm đi theo camera và quái có đẩy lùi không.
3. Nhìn HUD kiếm F+; đánh trúng liên tục và xem hit thứ tư có tăng sát thương.
4. Lên cấp chọn thẻ, thua và bắt đầu lại; theo dõi giật, âm và nhiệt.
5. Nếu GitHub Actions đỏ hoặc game lỗi, chụp log/ảnh để sửa; không suy đoán đã đạt.
