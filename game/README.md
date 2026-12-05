# Bản thử giai đoạn 1 — chưa kiểm thử thực thi

Mã GDScript cho một đấu trường đơn giản: di chuyển joystick hoặc phím, đánh thường chạm tự ngắm/kéo hướng, một skill diện rộng, quái tiến đến nhân vật, nhặt XP, lên cấp chọn 1 trong 3 thẻ, thua và chơi lại. Project có GUT 9.6.1 (xem license trong addons/gut), test combat cơ bản và preset Android hai ABI.

## Trạng thái

Đây là bản phác chạy thử, KHÔNG phải giai đoạn 1 hoàn thành. Chưa chạy Godot, GUT, workflow, export APK hoặc kiểm tra thiết bị. Có thể có lỗi cú pháp/tích hợp/chạm đa điểm. Hình khối, âm WAV do code sinh và vòng sáng là tài nguyên thử; chưa có rig, sprite pixel hoàn chỉnh, map isometric, âm/vfx riêng đầy đủ, menu và cài đặt. Không đạt tiêu chuẩn SFX/VFX hoàn thiện cho mọi sự kiện của bạn.

## Điều khiển dự kiến

- Điện thoại: kéo vùng joystick phía trái; chạm nút DANH hoặc SKILL để tự ngắm; giữ và kéo để chọn hướng; chọn thẻ bằng chạm.
- Máy tính: WASD/mũi tên, Space đánh, Q skill, phím 1–3 chọn thẻ, R chơi lại.
- Giữ nút rồi nhả sẽ thực hiện đòn; không đánh liên tục khi chỉ giữ.

## SFX/VFX và thiếu sót

| Sự kiện | Âm bản thử | Hình bản thử | Còn thiếu |
|---|---|---|---|
| Đánh thường | attack.wav | vòng sáng | sprite/animation, âm bay và kết thúc riêng |
| Skill diện rộng | skill.wav | vòng tím | animation, âm/vfx từng giai đoạn riêng |
| Trúng đòn | hit.wav | vòng cam | phân loại nhân vật/quái/skill |
| Nhặt XP | pickup.wav | vòng xanh | pixel sprite và animation nhặt |
| Lên cấp | level.wav | vòng vàng và bảng thẻ | chuyển cảnh, SFX/VFX thẻ hiếm |
| Chọn thẻ | select.wav | vòng vàng | hiệu ứng riêng từng thẻ |
| Người chơi bị thương/chết | hurt.wav, death.wav | vòng đỏ/cam | hoạt hình nhân vật và VFX riêng |
| Quái spawn/chết | chưa có âm riêng | vòng hiện/rã | âm riêng, animation và VFX hoàn chỉnh |
| Di chuyển/joystick/UI khác | chưa có | hình khối điều khiển | SFX/VFX bắt buộc |
| Nhạc/ambient | chưa có | không áp dụng | nhạc và âm môi trường |

Asset âm ở đây là WAV để thử, chưa phải pipeline OGG tối ưu. Các trạng thái/thẻ, quái và kết quả cần SFX/VFX riêng trước khi coi là hoàn thành.
