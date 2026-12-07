# AgeEmis — animation vẽ tay mới (Terraria-style) thay animation cũ

## Vấn đề bạn báo (07/12/2026)

- "Không thấy cử động gì khi di chuyển/tấn công" — animation cũ (dotomata motion template) chỉ dịch chuyển vài pixel nguyên, quá nhẹ nên nhìn như đứng hình; walk swap cũ còn bị hở cổ chân.

## Cách làm mới

- **Sinh frame vẽ tay bằng AI** (8 strip: idle/walk/attack/hurt cho cả hero và quái) — mỗi strip nhiều frame cùng nhân vật, cùng bảng màu, phong cách pixel chi tiết kiểu Terraria. Bạn duyệt style "phối cả hai": nhân vật Terraria + map/hiệu ứng Minecraft (map làm bước sau).
- **Xử lý strip → sheet + motion.json** (`tools/anim_strip.py`-style pipeline, chạy trong bước này): key nền magenta, tách frame theo hàng trống + cột đều, căn hàng chân, thu về ô 128×96. Frame count đặt đúng kỳ vọng: hero idle 4 / walk 8 / attack 7 / hit 2 / down 1; quái idle 4 / walk 10 / attack 8 / hit 2 / down 1.
- **`frame_player.gd` dùng lại nguyên** (đọc motion.json format dotomata) — không đổi engine.
- Scale trong game: 0.42 (cùng cỡ nhân vật cũ).

## Kết quả

- Hero: 5 hàng frame — đi lại có vung tay nhấc chân rõ, chém kiếm đủ pha (vung lên – chém xuống – thu về), trúng đòn giật mình, ngã xuống đất.
- Quái: đi lóc cóc 10 frame, nhảy cắn há mồm 8 frame, trúng đòn, ngã.
- Godot 4.7.2 headless: import sạch, **32/32 test GUT pass**.

## Việc còn (các bước sau, đã chốt hướng)

1. **Map đổi sang đô thị đổ nát kiểu Terraria** (đường nhựa, vỉa hè, gạch, tường đổ, cây khô).
2. **Effect kiểu Minecraft**: hạt vuông (tia lửa khi đánh, bụi khi đi, mảnh vụn khi chết).
3. UI lấy ý tưởng Minecraft/Terraria (ô inventory, viền pixel).
4. Tích hợp addon phù hợp từ các repo đã cấp (beehave cho AI quái, gameplay-abilities, template UI, gdscript-toolkit/godot-ci cho CI...) + dùng `agent-reach` làm công cụ tra cứu.
