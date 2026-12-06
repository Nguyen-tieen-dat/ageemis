# SFX/VFX — bản thử hiện tại

Bản cập nhật chưa được build/test trên điện thoại. Đây không phải bảng hoàn thiện cho toàn bộ game: những hệ thống chưa có như boss, trang bị, mutation, âm nhạc, môi trường, skin và 13+ skill vẫn cần thiết kế và sản xuất riêng.

| Sự kiện đang có | SFX | VFX bản thử | Trạng thái |
|---|---|---|---|
| Di chuyển | `step.ogg` | vòng/spark dưới chân | Mới; cần kiểm tra tần suất và chất lượng trên máy |
| Quái xuất hiện | `enemy_spawn.ogg` | vòng/spark cam | Mới; chưa có animation spawn riêng |
| Quái bị hạ | `enemy_die.ogg` | vòng/spark đỏ | Mới; chưa có animation chết riêng |
| Đánh thường | `attack.wav` | vòng sáng | Giữ bản thử; chưa có âm/VFX riêng đủ từng giai đoạn |
| Đánh không có mục tiêu | `no_target.ogg` | vòng nhạt | Mới |
| Skill diện rộng | `skill.wav` | vùng ngắm tím, vòng/spark khi tung | Giữ bản thử; chưa đủ âm/VFX riêng cho từng giai đoạn |
| Skill hồi xong | `skill_ready.ogg` | vòng tím | Mới |
| Trúng đòn | `hit.wav` | vòng/spark và số damage | Dùng chung giữa các loại đòn; chưa hoàn thiện |
| Nhặt XP | `pickup.wav` | vòng/spark xanh | Bản thử |
| Lên cấp | `level.wav` | bảng chọn và vòng vàng | Bản thử |
| Chọn thẻ | `select.wav` | vòng vàng | Bản thử, chưa riêng từng thẻ |
| Nhân vật bị thương/chết | `hurt.wav`, `death.wav` | vòng đỏ/cam | Bản thử |

5 âm OGG mới sinh bằng jsfxr (repo `chr15m/jsfxr`, Unlicense được lưu trong `game/audio/jsfxr_UNLICENSE.txt`) và chuyển sang OGG Vorbis. 8 file WAV cũ do mã tổng hợp của bản thử trước tạo; không phải file âm hoàn thiện. Các sự kiện dùng chung renderer vòng/spark, không được coi là VFX riêng hoàn thiện theo yêu cầu gốc.

Giới hạn thử nghiệm: tối đa 6 kênh âm, tối đa 2 âm cùng tên đồng thời, 40 hiệu ứng hiển thị. Các giới hạn và bước chân mỗi 0,32 giây chưa được đo trên máy Android yếu; cần thực nghiệm và điều chỉnh.

## Bổ sung sự kiện UI — bản cập nhật Menu và luồng trận

Các sự kiện dưới đây **dùng tạm âm có sẵn**, chưa phải SFX/VFX riêng; không được coi là hoàn thành theo yêu cầu gốc. Âm lượng đã tách bus `Music`/`SFX`/`UI` trong `default_bus_layout.tres`.

| Sự kiện đang có | SFX | VFX bản thử | Trạng thái |
|---|---|---|---|
| Bấm nút menu/nút cài đặt | `select.wav` (tạm) | không có | Tạm dùng chung; cần âm bấm nút riêng |
| Chọn vũ khí / đổi trang danh sách | `select.wav` (tạm) | viền sáng ô chọn | Tạm; chưa có âm riêng từng loại |
| Bắt đầu trận từ menu | `select.wav` (tạm) | chuyển cảnh cắt thẳng | Cần hiệu ứng chuyển cảnh riêng |
| Thắng trận | `select.wav` (tạm) | overlay chữ THANG! | Tạm; cần âm/VFX thắng riêng |
| Thua trận | `death.wav` | overlay chữ THUA + vòng cam | Dùng lại âm chết; cần riêng |
| Mục tiêu bảo vệ bị đánh | `hurt.wav` (tạm) | vòng đỏ tại mục tiêu | Tạm; luật bảo vệ còn là bản thử |
