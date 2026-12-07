# AgeEmis — sửa animation "đơ" + thay toàn bộ âm thanh

## 1. Animation (chốt: Cả hai — template dotomata + polish engine)

- **Thêm template `walk` vào dotomata** (đúng pipeline, di chuyển nguyên pixel):
  - `humanoid_walk` (4帧, 110ms): chân vung so le bằng **swap vẽ bằng script** (`legs@step_a/step_b` — mỗi bên nhấc 2px, chân trụ giữ nguyên nên không rơi khỏi hàng chân), tay vung, thân nhún.
  - `beast_walk` (4帧, 100ms): chân trước vung (chân sau giữ nền — phần foot không rời đất), đuôi pheo, thân nhún.
- **Polish engine** (đồng ý "cả hai"): bob mạnh hơn khi di chuyển, pop scale khi sinh/ăn mừng, nháy sáng khi trúng — tất cả vẫn nguyên pixel (offset/scale cả khối).
- **Kết quả:** `dotomata verify OK** — dựng lại từ nguồn khớp pixel (hero và enemy_imp mỗi unit 6/6 file, sheet nay có hàng `walk`).
- Chẩn đoán trước khi sửa: animation KHÔNG bị đơ cứng — frame vẫn chạy; vấn đề là trước đây khi di chuyển chỉ có idle thở nhẹ ±1px (dotomata chưa có walk) nên trông như đứng hình.

## 2. Âm thanh (chốt: gói CC0 hiện đại + nhạc luôn)

- **13 SFX + 2 nhạc** thay toàn bộ bộ 8-bit cũ (jsfxr/WAV tổng hợp đã xóa). Nguồn: **Kenney** (RPG Audio, Impact Sounds, Interface Sounds, Digital Audio) + OpenGameArt (Gem Collect, Cure Magic, Cyberpunk Menu Music, Level & Battle Theme Loops).
- **Tất cả CC0** — đã loại 3 gói CC-BY (monster-scream, the-battle-begins-looping, 8-magic-attacks) theo quy tắc license của dự án. Chi tiết từng file: `game/audio/LICENSES.md`.
- Chuẩn hóa loudness **-16 LUFS** (ffmpeg) — âm lượng đồng đều giữa các sự kiện.
- **Nhạc nền:** tự chuyển menu ↔ trận qua `RunConfig.play_music()`, bus `Music` riêng (chỉnh được trong Cài đặt).

## Kiểm tra

- Godot 4.7.2 headless: import sạch, **32/32 test GUT pass**.
- `dotomata verify`: OK (2 unit).
- Chưa nghe trên điện thoại — cần bạn nghe và báo file nào to/nhỏ/chói để chỉnh.

## Việc còn thiếu

- VFX riêng từng sự kiện vẫn chưa làm (hiện là vòng/spark tạm).
- Chưa có âm biến thể (nhiều tiếng bước/đánh ngẫu nhiên); tiếng chân hiện 1 mẫu.
- Walk template chưa có swing tay chân "đẩy người về trước" (bước tại chỗ) — có thể tinh thêm số liệu.
