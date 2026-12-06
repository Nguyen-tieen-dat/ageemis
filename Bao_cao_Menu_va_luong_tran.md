# AgeEmis — bản cập nhật Menu và luồng trận

## Có trong bản mã

- **Menu chính → Chuẩn bị trận → Trận → Màn hình kết quả → Quay lại menu**, tham khảo cấu trúc luồng của `Maaack/Godot-Game-Template` (bản MIT). Template được dùng **tham khảo cấu trúc**, chưa tích hợp addon của nó (scene loader/music controller) — dự kiến tích hợp ở bước có màn hình loading/nhạc.
- **Chọn vũ khí từ toàn bộ 176 món** trong `game/data/weapons.json`: danh sách phân trang, hiển thị mã, tên, độ hiếm và chỉ số; vũ khí chọn được nối vào trận (sát thương, tốc độ, tầm, đẩy lùi). Bị động **P01** (mỗi hit thứ 4 +30% sát thương) chạy theo mã `passive_id`; các mã P02–P16/A01–A16 **chưa có hiệu ứng thiết kế** nên chỉ hiển thị mã, không tự bịa hiệu ứng.
- **Chọn chế độ:** sinh tồn / diệt quái / bảo vệ mục tiêu, kèm mốc mục tiêu. **Mọi mốc là đề xuất thử theo GDD** (5/10/15 phút; 300/600/1000 quái; bảo vệ 5/10 phút), ghi rõ "(MOC THU)" trong giao diện và tập trung tại `game/game_rules.gd` để dễ thay khi bạn chốt số.
- **Luật chế độ bảo vệ là LUẬT THỬ, CHƯA CHỐT** (GDD ghi "cần làm rõ"): mục tiêu đứng yên có 300 HP, quái di chuyển tới mục tiêu và đánh nó (đồng thời vẫn đánh người chơi khi chạm); mục tiêu mất HP về 0 thì thua, sống hết mốc thời gian thì thắng. Toàn bộ nằm trong `GameRules.evaluate()` — sửa một chỗ.
- **Cài đặt:** âm lượng nhạc/SFX/giao diện riêng (bus `Music`/`SFX`/`UI` trong `default_bus_layout.tres`), bật/tắt rung, chọn 30/60 FPS; tự lưu vào `user://ageemis_settings.cfg`. Rung được dùng khi nhân vật bị đánh. Nhạc nền chưa có — slider lưu trước cho sau.
- **Màn hình kết quả:** thắng/thua, thời gian, số quái hạ, cấp đạt được; nút chơi lại (giữ nguyên lựa chọn) và về menu. Phần thưởng/mở khóa/codex **chưa thiết kế nên chưa làm**.
- Nhân vật: chỉ có nhân vật khởi đầu (đúng phạm vi hiện có); ô nhân vật/skin/map khác hiển thị "CHUA MO" — không tự tạo nội dung chưa duyệt.
- Phím tắt máy tính: Enter/Space/Esc/R như ghi chú dưới các màn hình; cảm ứng vẫn là điều khiển chính.

## Kiểm tra

- Chạy headless bằng **Godot 4.7.2**: import sạch lỗi script, **23/23 test GUT pass** (7 script), gồm test luật chế độ, run config và smoke-load toàn bộ scene. GUT thêm mới: `test_game_rules.gd`, `test_run_config.gd`, `test_scenes.gd`.
- Sửa 2 lỗi có sẵn phát hiện khi kiểm: `virtual_joystick_scene.tscn` trỏ UID texture không hợp lệ (đã bỏ UID hỏng, nạp bằng đường dẫn); chưa có gì khác của bản trước bị đổi hành vi ngoài các mục dưới đây.
- **Chưa build APK, chưa chạy trên điện thoại.** Cần kiểm: cảm ứng bấm nút menu/chọn vũ khí, vuốt danh sách dài, đổi FPS 30/60, âm lượng có áp dụng ngay, trận chạy đúng luật từng chế độ.

## Điểm cần bạn xác nhận/chốt

1. **Luật thắng/thua chế độ bảo vệ** ở trên đã ổn chưa, hay đổi (ví dụ mục tiêu có máu khác, quái chỉ đánh mục tiêu, cho phép sửa mục tiêu...).
2. **Mốc thử** từng chế độ (số phút/số quái) — giữ nguyên hay đổi con số khác.
3. Có muốn tích hợp luôn addon của Godot-Game-Template (scene loader, music controller) ở bước tới, hay tiếp tục tự viết theo style hiện tại.

## Bước tiếp theo gợi ý (chưa làm)

- Đồng bộ bảng SFX/VFX cho các sự kiện menu (đang dùng tạm `select.wav`/`death.wav`).
- Tích hợp beehave cho AI quái/boss khi tới tính năng quái mới + boss.
- Nối tiếp hệ vũ khí: nhặt/đổi vũ khí trong trận, độ bền, block — chờ thiết kế vòng đời đồ.
