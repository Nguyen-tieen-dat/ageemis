# AgeEmis — bản cập nhật hình nhân vật và quái vật

## Có trong bản mã

- Thay "cục tròn" vẽ bằng code bằng **sprite pixel art** cho nhân vật người chơi và quái: `game/sprites/hero.png`, `game/sprites/enemy.png`. Bạn đã chọn mẫu (hero phương án 2, quái phương án 1) từ 2 phương án sinh bằng AI cho mỗi loại. Đây là **hình mẫu thử**, chưa phải thiết kế nhân vật/quái chính thức theo thiết kế gốc (rig Skeleton2D, animation riêng từng skill/vũ khí... vẫn chờ làm sau).
- Xử lý ảnh bằng Python/Pillow: cắt nền màu hồng bằng flood-fill từ viền (giữ nguyên màu hồng của kiếm bên trong sprite), thu về **256×256**, dung lượng 25 KB/22 KB. Bản gốc 1024/2048px giữ tại `game/sprites/source/` để tái xử lý khi cần.
- Chuyển động dùng **biến đổi transform** (chưa có animation frame): nhân vật nhún nhịp khi đi, húc tới khi đánh, lật theo hướng; quái nhún theo bước, lật về phía người chơi, bẹp xuống khi bị đẩy lùi. Vẽ bằng filter nearest cho nét pixel.
- Nếu sprite thiếu, game tự vẽ khối màu dự phòng (không crash). Bóng đổ giữ dưới chân như cũ.

## Chốt theo xác nhận 07/12/2026

- Luật bảo vệ: mục tiêu **1000 HP** (đã tăng từ 300); quái đánh mục tiêu và vẫn đánh người chơi khi chạm.
- Mốc thời gian **5/10/15/30 phút** cho sinh tồn và bảo vệ; diệt quái giữ **300/600/1000**.
- Godot-Game-Template: giữ cách dùng tham khảo hiện tại.

## Kiểm tra

- Headless Godot 4.7.2: import sạch, **24/24 test GUT pass** (thêm test nạp sprite). Chưa chạy trên điện thoại.
- Cần kiểm trên máy thật: nét pixel khi thu nhỏ, độ mượt khi nhiều quái, hiệu ứng trúng/đánh có rõ trên sprite.

## Việc còn thiếu theo yêu cầu gốc (chưa hoàn thành)

- Animation riêng cho từng hành động (đi, đánh, trúng, chết...) và rig Skeleton2D.
- Nhiều loại quái/boss với thiết kế riêng; mutation nguyên tố; skin.
- SFX/VFX riêng cho từng hành động (bảng `Bang_SFX_VFX_ban_thu.md` vẫn ghi các mục tạm).
