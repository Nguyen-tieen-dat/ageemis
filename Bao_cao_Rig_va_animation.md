# AgeEmis — rig Skeleton2D theo "bộ phận tháo rời" + animation đầy đủ

> **CẬP NHẬT 07/12/2026:** model và animation trong trận đã chuyển sang pipeline dotomata (frame animation nguyên pixel) — xem `Bao_cao_Dotomata_model.md`. Rig cutout dưới đây giữ làm thư viện tham khảo.


## Thay đổi cách làm (bạn yêu cầu 07/12/2026)

- **Bỏ hoàn toàn cách cắt từ sprite phẳng** (nguồn gốc gây khe hở ở khớp). Nhân vật được **thiết kế lại dạng bộ phận tháo rời**: sheet sinh bằng AI gồm 6 mảnh rời nhau hoàn toàn trên nền phẳng (`game/sprites/source/hero_parts_sheet.png`, `enemy_parts_sheet.png` — bạn đã chọn mỗi loại 1/2 phương án).
- **Pipeline mới** `tools/sprite_parts.py`: cắt nền theo màu nền thật (khoảng cách màu, không đoán hồng — rule cũ suýt nuốt mất màu đỏ của quái), tách mảnh theo **lưới 3×2**, lọc mảnh thừa theo blob liền/nhánh xa, thu 0.25. Chạy lại được hoàn toàn khi đổi sheet.
- Do mảnh rời nhau từ đầu, khi xoay xương **không còn "bóng ma" pixel**; khớp che bằng cách ráp chồng nhẹ tại pivot.

## Rig và animation

- **Hero (diện mạo mới):** 7 xương `Hips → Torso → Head/ArmR/ArmL`, `Hips → LegL/LegR`. **6 animation**: `idle`, `walk`, `attack` (vung kiếm), **`hurt`** (giật lùi, giơ tay), **`death`** (ngã + mờ dần), **`levelup`** (nhảy ăn mừng).
- **Quái (diện mạo mới):** 7 xương `Root → Body → ArmL/ArmR/Tail`, `Root → LegL/LegR`. **5 animation**: `idle`, `walk` (vung chân/tay, pheo đuôi), **`hurt`** (bẹp người), **`death`** (ngã + mờ), **`spawn`** (phóng to ra).
- Khung dùng chung `game/rigs/cutout_rig.gd`: dựng xương + gán sprite + dựng animation bằng code; `hero_rig.gd`/`enemy_rig.gd` chỉ khai số liệu + keyframe (góc tính bằng độ, có chú thích) — nhân vật sau thêm mới bằng cách soạn sheet + file số liệu.

## Tích hợp vào trận

- **Quái trong trận là rig** (thay sprite tĩnh): sinh ra có hiệu ứng spawn, bị đánh thì `hurt`, chết thì chạy animation chết 0,55 giây rồi mới giải phóng node (danh sách `dying_rigs`).
- Hero **bị thương** có animation khi mất máu; **chết** chạy animation ngã trước khi sang màn kết quả (bỏ tấm phủ tối để thấy rõ); **thắng/chơi xong** ăn mừng `levelup`.
- **Lên cấp:** ăn mừng 0,7 giây (nhảy + giơ tay) rồi mới hiện bảng chọn thẻ.

## Kiểm tra

- Headless Godot 4.7.2: import sạch, **29/29 test GUT pass** (thêm `test_enemy_rig.gd`; test hero mở rộng đủ 6 animation; smoke-load cả 2 rig scene).
- Dựng thử bằng mắt qua bản dựng preview trước khi ráp rig: hero rest/walk/attack/hurt, quái rest/walk — khớp kết quả rig. Chưa chạy trên điện thoại.

## Việc còn thiếu / cần bạn phản hồi

- Timing, góc vung kiếm, độ cao nhảy ăn mừng là ước lượng — cần chơi thử nói chỗ nào "sai sai".
- Chưa có animation biến thể ngẫu nhiên (2–3 kiểu đi/đánh), chưa có animation cho skill/bị động; quái chưa có nhiều loại.
- Vũ khí chưa tách riêng khỏi tay kiếm (đổi vũ khí sau sẽ cần sheet vũ khí riêng).
- File `sprites/hero.png`, `sprites/enemy.png` (bản sprite cũ) giữ làm lưu trữ, game không dùng nữa.

## Bước tiếp theo gợi ý

1. Chỉnh animation theo phản hồi của bạn.
2. Tách vũ khí thành mảnh riêng + animation vung theo từng nhóm vũ khí.
3. Rig quái to/boss dùng lại `cutout_rig.gd`.
