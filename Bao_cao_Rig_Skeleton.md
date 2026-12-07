# AgeEmis — bản cập nhật khung xương Skeleton2D và animation

> **CẬP NHẬT 07/12/2026:** cách cắt sprite phẳng ở bản này đã được thay bằng phương án "bộ phận tháo rời" — xem `Bao_cao_Rig_va_animation.md`. Bản dưới đây giữ nguyên để tham khảo lịch sử.

## Có trong bản mã

- **Rig Skeleton2D cutout cho hero** (`game/rigs/hero_rig.tscn` + `hero_rig.gd`): 7 xương `Hips → Torso → Head/ArmR/ArmL`, `Hips → LegL/LegR`. Sprite cắt thành 6 bộ phận (`game/sprites/parts/`: đầu, thân, tay trước cầm kiếm, tay sau, 2 chân) gắn trực tiếp vào `Bone2D` bằng `z_index` kiểm soát thứ tự vẽ — **Godot 4.7 không còn class `BoneAttachment2D`** nên dùng cách gắn trực tiếp này.
- **Animation `idle` / `walk` / `attack`** sinh bằng code trong `hero_rig.gd` (khóa góc độ từng xương): idle nhún nhẹ; walk vung chân ±18°, tay ±12°, nghiêng thân 3°; attack vung tay kiếm từ -25° đến +50° kèm xoay thân/người. Góc độ, keyframe chỉnh trực tiếp tại file này (có chú thích độ, thuận chiều đồng hồ).
- **Cắt bộ phận bằng script** `tools/sprite_parts.py` (Python/Pillow, chạy lại được): cắt nền flood-fill từ viền, tách 6 vùng theo tọa độ đã soi bằng lưới, xử lý phần chồng lấn (chi giữ pixel, thân bị đục lỗ để hết "bóng ma" khi xoay), làm sạch viền hồng, thu về 0.25. Bản dựng thử 3 tư thế (rest/walk/attack) được soi bằng mắt trước khi dựng rig — khớp với kết quả rig.
- **Tích hợp vào trận:** hero trong trận nay là rig Skeleton2D (có bóng đổ, lật theo hướng, ẩn khi hiện menu chọn thẻ/kết thúc). `main.gd` điều khiển qua `set_moving()` và `trigger_attack()`; camera giữ bằng node `world_root` dịch chuyển ngược. Quái vẫn dùng sprite tĩnh + transform như bản trước (rig dùng lại được cho quái ở bước sau).
- Sửa warning engine: tắt `auto_calculate_length_and_angle` của Bone2D (mặc định bật gây warning khi xương lá không có xương con).

## Kiểm tra

- Headless Godot 4.7.2: import sạch, **27/27 test GUT pass** (thêm `test_hero_rig.gd`: dựng xương, gán sprite, animation chạy/điều khiển, keyframe attack đạt góc chém).
- Chưa chạy trên điện thoại; chưa có video render kiểm tra — cần xem thực tế nét pixel khi xoay, độ mượt walk/attack, cảm giác vung kiếm.

## Giới hạn (theo yêu cầu gốc vẫn còn thiếu)

- Bộ phận cắt từ sprite phẳng: khi xoay góc lớn sẽ hở khe nhỏ ở khớp (đã giảm bằng xử lý chồng lấn; xem ví dụ trong lịch sử thao tác). Muốn đẹp hoàn toàn cần vẽ lại từng bộ phận riêng hoặc dùng mesh skinning.
- Chưa có animation riêng cho: bị thương, chết, lên cấp, skill; chưa có animation 2–3 biến thể ngẫu nhiên; quái/boss chưa có rig.
- Timing/keyframe hiện là ước lượng — cần bạn chơi thử và nói chỗ nào "sai sai" để chỉnh.

## Bước tiếp theo gợi ý

1. Rig cho quái (dùng lại `hero_rig.gd` như khuôn) + animation spawn/chết.
2. Thêm animation bị thương/chết/level-up cho hero, chỉnh timing theo phản hồi.
3. Vung kiếm ăn khớp với hit-frame hơn (đổi `attack_anim` trong `main.gd` theo keyframe của rig).
