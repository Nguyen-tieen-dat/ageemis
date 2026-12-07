# AgeEmis — model & animation theo pipeline dotomata

## Cách làm (theo yêu cầu 07/12/2026: dùng zeikar/dotomata thiết kế lại model)

- Dùng **dotomata** (MIT) — pipeline AI sinh sprite sheet pixel art có animation, kiểm tra chặt và xuất **sheet + mask + motion.json** đọc được bởi mọi engine. Triết lý cốt lõi: model vẽ **một pose đứng**, tách bộ phận trên rig, các **motion template di chuyển nguyên pixel** (không xoay/không scale) → hết hiện tượng "giả trân" của transform animation.
- Chạy **CLI thật** của dotomata (`reduce → convert → fix → parts → assemble → build → verify`). Không có Codex CLI nên ảnh sinh bằng Arena: `generation.json` ghi rõ provenance này (model `arena-image-generation`, người dùng chọn ứng viên 2/2 cho cả hai).
- **2 unit:** `hero` (kind humanoid, vũ khí kiếm, template `sword_slash`) và `enemy_imp` (kind beast — quái sừng). Mỗi unit có `idle 4帧 / attack 6帧 (strike frame 2) / hit 2帧 / down 1帧` trên ô 128×96, bảng màu ≤24.

## Xử lý dọc đường (đều trong nguồn, tái lập được)

- Nền ảnh sinh ra không đúng magenta của dotomata (`(233,19,117)` vs `(249,5,249)`) → chuẩn hóa nền candidate trước khi reduce; nếu không nền bị giữ làm một "màu" trong lưới.
- Viền hồng sót lại: `fixes.json` sơn 59 ô viền về màu outline `a` + xóa 2 ô rác (một ô rác từng làm layer vũ khí tràn ô).
- Gán `parts_mask.txt` theo vùng (đầu/thân/tay/kiếm/chân) + joints; variant `down` = lưới gốc chuyển vị (nằm ngang).
- Vung kiếm `sword_slash`: template chỉ dịch thân, ta thêm `overrides` dịch `front_arm` theo pha (giơ lên – chém xuống) trong **biên ô an toàn** (kiếm không được vượt hàng chân).
- Hero khai `height: 68` (thân thấp hơn chuẩn kind) — đúng cơ chế "chiều cao riêng của unit" trong docs.

## Tích hợp vào game

- `game/sprites/frames/{hero,enemy_imp}/`: sheet + mask + motion.json (copy từ `build/sprites/`).
- `game/rigs/frame_player.gd`: đọc motion.json, dựng frame AtlasTexture, chơi theo `frame_ms`, lật `flip_h`, bob nguyên pixel khi đi, pop scale khi sinh/ăn mừng, nháy sáng khi trúng. API giữ như rig cũ (`trigger_attack/trigger_hurt/play_death/play_spawn/set_moving`) nên `main.gd` đổi tối thiểu.
- Hero và **tất cả quái trong trận** nay chạy frame animation thật (idle/attack/hit/down). Rig cutout Skeleton2D (`cutout_rig/hero_rig/enemy_rig`) giữ nguyên làm thư viện + test, chưa dùng trong trận.

## Kiểm tra

- **dotomata verify: OK** — dựng lại từ nguồn khớp pixel từng file cho cả 2 unit (6/6 file mỗi unit).
- Godot 4.7.2 headless: import sạch, **32/32 test GUT** (thêm `test_frame_player.gd`).
- Chưa chạy trên điện thoại; chưa có nhạc/SFX mới.

## Giới hạn / việc còn thiếu

- `sword_slash` vung kiếm bằng offset tay (giơ–chém) — chưa có swap vẽ tay cho thế kiếm chém chéo; có thể thêm `front_arm@raise/weapon@raise` vào `overrides` khi cần đẹp hơn.
- Chưa có template **đi bộ** (đang dùng idle + bob nguyên pixel khi di chuyển); có thể thêm template `humanoid_walk`/`beast_walk` trong config dotomata.
- Pose `down` là lưới chuyển vị (nằm ngang), chưa vẽ tay lại tư thế ngã đẹp.
- Chưa dùng mask cho hit-flash (đang nháy modulate); mask đã có sẵn trong game để dùng sau.

## Bước tiếp theo gợi ý

1. Vẽ swap cho cú chém + thêm template đi bộ trong dotomata config (unit mới chỉ cần một pose vẽ).
2. Boss (kind `boss`, ô 128×128) và quái bay (rig `flyer`) cho biến thể.
3. Đồng bộ SFX theo `strike_frame` trong motion.json (điểm gây đòn đã có sẵn).
