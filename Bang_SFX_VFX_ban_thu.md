# SFX/VFX — bản cập nhật âm thanh CC0

## Thay đổi (07/12/2026)

- **Toàn bộ âm thanh 8-bit cũ (jsfxr/WAV tổng hợp) đã bị xóa và thay bằng thư viện CC0 hiện đại** (Kenney + OpenGameArt), chuẩn hóa loudness **-16 LUFS** bằng ffmpeg — nghe đồng đều, hết kiểu chip thập niên 80–90.
- **Có nhạc nền:** `music_menu.ogg` (Cyberpunk Menu Music — menu) và `music_battle.ogg` (Level & Battle Theme Loops — trong trận), tự chuyển khi vào/ra trận, chạy trên bus `Music` (âm lượng chỉnh trong Cài đặt).
- Danh sách sự kiện → file → nguồn/license: xem `game/audio/LICENSES.md`. **Tất cả CC0** — không cần ghi nguồn; các gói CC-BY (monster-scream, the-battle-begins, 8-magic-attacks) đã bị loại đúng quy tắc license của dự án.

| Sự kiện | File | Nguồn (CC0) | Trạng thái |
|---|---|---|---|
| Bước chân | `step.ogg` | Kenney RPG Audio | Mới |
| Vung kiếm | `attack.ogg` | Kenney RPG Audio (knifeSlice) | Mới |
| Đánh trúng quái | `hit.ogg` | Kenney Impact Sounds | Mới |
| Người chơi bị đánh | `hurt.ogg` | Kenney Impact Sounds (soft heavy) | Mới |
| Người chơi chết | `death.ogg` | Kenney Impact Sounds (glass heavy) | Mới |
| Quái xuất hiện | `enemy_spawn.ogg` | Kenney Digital Audio | Mới |
| Quái chết | `enemy_die.ogg` | Kenney Impact Sounds (soft medium) | Mới |
| Nhặt XP | `pickup.ogg` | Gem Collect SFX | Mới |
| Lên cấp | `level.ogg` | Gem Collect SFX (reverb) | Mới |
| Bấm nút UI | `select.ogg` | Kenney Interface Sounds | Mới |
| Kỹ năng | `skill.ogg` | Cure Magic | Mới |
| Kỹ năng hồi xong | `skill_ready.ogg` | Kenney Digital Audio | Mới |
| Đánh không mục tiêu | `no_target.ogg` | Kenney Interface Sounds (error) | Mới |
| Nhạc menu | `music_menu.ogg` | Cyberpunk Menu Music | Mới |
| Nhạc trận | `music_battle.ogg` | Level & Battle Theme Loops | Mới |

## VFX — vẫn là bản vẽ code tạm

Hiệu ứng hình (vòng/spark, số damage) vẫn dùng chung renderer tạm như các bản trước — **chưa** coi là hoàn thành theo yêu cầu SFX/VFX riêng từng sự kiện. Bảng này sẽ cập nhật khi làm VFX riêng.

## Giới hạn cần đo trên máy thật

- Mức âm tổng khi nhiều SFX chồng (giới hạn kênh: 6 kênh SFX, tối đa 2 âm cùng tên) chưa đo trên Android yếu.
- Nhạc `music_battle` dài ~2 phút, file ~2,3 MB — có thể cắt ngắn nếu cần giảm dung lượng APK.
