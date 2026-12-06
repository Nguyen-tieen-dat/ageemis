# Danh mục thiết kế vũ khí — bản đề xuất để duyệt

**Trạng thái:** 16 nhóm × 11 biến thể hình dáng = 176 mục thiết kế cơ sở; chưa tạo model 3D/sprite, chưa cài vào game, chưa chốt chỉ số. Những nhóm ngoài yêu cầu ban đầu là đề xuất, không mặc định được duyệt.

## Nguyên tắc tổ chức

- Mỗi mã Kxx-Vxx là một thiết kế nền; nguyên tố và sinh vật là lớp mutation tùy chọn, không ngầm tạo hoặc hứa làm toàn bộ tổ hợp 176 × nguyên tố × sinh vật.
- Song kiếm/tam kiếm là nhóm riêng: mỗi biến thể vẫn duy trì đúng hai/ba lưỡi; không ép mọi nhóm dùng chung tư thế.
- Đối với cung, từ “thân” chỉ cánh cung; không áp dụng lưỡi hoặc nhát chém. Ngoại hình là định hướng, không phải buff đã được duyệt.
- Mỗi thiết kế sản xuất cần tài liệu 6+ animation riêng và 1–3 animation chia sẻ theo nhóm, cộng SFX/VFX tương ứng; dự kiến reuse rig nhưng vẫn phải kiểm chứng theo yêu cầu.
- Thiết kế riêng vũ khí khổng lồ nguyên bản; không dùng Godzilla hay hình tượng được bảo hộ.

## 176 thiết kế nền

### K01 — Kiếm đơn
Ngôn ngữ thiết kế: đường kiếm cân bằng; hành động chủ đạo: chém, đâm, chém vòng.

- **K01-V01 Kiếm đơn Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện kiếm đơn.
- **K01-V02 Kiếm đơn Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện kiếm đơn.
- **K01-V03 Kiếm đơn Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện kiếm đơn.
- **K01-V04 Kiếm đơn Đoản:** thân rút gọn; giữ nhận diện kiếm đơn.
- **K01-V05 Kiếm đơn Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện kiếm đơn.
- **K01-V06 Kiếm đơn Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện kiếm đơn.
- **K01-V07 Kiếm đơn Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện kiếm đơn.
- **K01-V08 Kiếm đơn Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện kiếm đơn.
- **K01-V09 Kiếm đơn Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện kiếm đơn.
- **K01-V10 Kiếm đơn Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện kiếm đơn.
- **K01-V11 Kiếm đơn Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện kiếm đơn.

### K02 — Song kiếm
Ngôn ngữ thiết kế: hai lưỡi phối hợp; hành động chủ đạo: chém chéo và xoay đôi.

- **K02-V01 Song kiếm Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện song kiếm.
- **K02-V02 Song kiếm Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện song kiếm.
- **K02-V03 Song kiếm Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện song kiếm.
- **K02-V04 Song kiếm Đoản:** thân rút gọn; giữ nhận diện song kiếm.
- **K02-V05 Song kiếm Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện song kiếm.
- **K02-V06 Song kiếm Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện song kiếm.
- **K02-V07 Song kiếm Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện song kiếm.
- **K02-V08 Song kiếm Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện song kiếm.
- **K02-V09 Song kiếm Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện song kiếm.
- **K02-V10 Song kiếm Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện song kiếm.
- **K02-V11 Song kiếm Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện song kiếm.

### K03 — Tam kiếm
Ngôn ngữ thiết kế: ba lưỡi chiến đấu; hành động chủ đạo: chuỗi ba nhát.

- **K03-V01 Tam kiếm Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện tam kiếm.
- **K03-V02 Tam kiếm Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện tam kiếm.
- **K03-V03 Tam kiếm Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện tam kiếm.
- **K03-V04 Tam kiếm Đoản:** thân rút gọn; giữ nhận diện tam kiếm.
- **K03-V05 Tam kiếm Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện tam kiếm.
- **K03-V06 Tam kiếm Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện tam kiếm.
- **K03-V07 Tam kiếm Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện tam kiếm.
- **K03-V08 Tam kiếm Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện tam kiếm.
- **K03-V09 Tam kiếm Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện tam kiếm.
- **K03-V10 Tam kiếm Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện tam kiếm.
- **K03-V11 Tam kiếm Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện tam kiếm.

### K04 — Kiếm lửa
Ngôn ngữ thiết kế: lưỡi kiếm với rãnh nhiệt; hành động chủ đạo: chém và để lại vệt lửa.

- **K04-V01 Kiếm lửa Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện kiếm lửa.
- **K04-V02 Kiếm lửa Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện kiếm lửa.
- **K04-V03 Kiếm lửa Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện kiếm lửa.
- **K04-V04 Kiếm lửa Đoản:** thân rút gọn; giữ nhận diện kiếm lửa.
- **K04-V05 Kiếm lửa Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện kiếm lửa.
- **K04-V06 Kiếm lửa Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện kiếm lửa.
- **K04-V07 Kiếm lửa Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện kiếm lửa.
- **K04-V08 Kiếm lửa Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện kiếm lửa.
- **K04-V09 Kiếm lửa Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện kiếm lửa.
- **K04-V10 Kiếm lửa Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện kiếm lửa.
- **K04-V11 Kiếm lửa Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện kiếm lửa.

### K05 — Kiếm điện
Ngôn ngữ thiết kế: lưỡi kiếm dẫn điện; hành động chủ đạo: chém và hồ quang.

- **K05-V01 Kiếm điện Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện kiếm điện.
- **K05-V02 Kiếm điện Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện kiếm điện.
- **K05-V03 Kiếm điện Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện kiếm điện.
- **K05-V04 Kiếm điện Đoản:** thân rút gọn; giữ nhận diện kiếm điện.
- **K05-V05 Kiếm điện Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện kiếm điện.
- **K05-V06 Kiếm điện Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện kiếm điện.
- **K05-V07 Kiếm điện Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện kiếm điện.
- **K05-V08 Kiếm điện Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện kiếm điện.
- **K05-V09 Kiếm điện Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện kiếm điện.
- **K05-V10 Kiếm điện Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện kiếm điện.
- **K05-V11 Kiếm điện Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện kiếm điện.

### K06 — Đại đao
Ngôn ngữ thiết kế: đao bản lớn; hành động chủ đạo: chém quét nặng.

- **K06-V01 Đại đao Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện đại đao.
- **K06-V02 Đại đao Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện đại đao.
- **K06-V03 Đại đao Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện đại đao.
- **K06-V04 Đại đao Đoản:** thân rút gọn; giữ nhận diện đại đao.
- **K06-V05 Đại đao Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện đại đao.
- **K06-V06 Đại đao Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện đại đao.
- **K06-V07 Đại đao Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện đại đao.
- **K06-V08 Đại đao Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện đại đao.
- **K06-V09 Đại đao Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện đại đao.
- **K06-V10 Đại đao Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện đại đao.
- **K06-V11 Đại đao Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện đại đao.

### K07 — Trường đao
Ngôn ngữ thiết kế: đao cán dài; hành động chủ đạo: quét tầm xa.

- **K07-V01 Trường đao Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện trường đao.
- **K07-V02 Trường đao Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện trường đao.
- **K07-V03 Trường đao Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện trường đao.
- **K07-V04 Trường đao Đoản:** thân rút gọn; giữ nhận diện trường đao.
- **K07-V05 Trường đao Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện trường đao.
- **K07-V06 Trường đao Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện trường đao.
- **K07-V07 Trường đao Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện trường đao.
- **K07-V08 Trường đao Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện trường đao.
- **K07-V09 Trường đao Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện trường đao.
- **K07-V10 Trường đao Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện trường đao.
- **K07-V11 Trường đao Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện trường đao.

### K08 — Cung lớn
Ngôn ngữ thiết kế: cung lực kéo lớn; hành động chủ đạo: bắn mũi tên nặng.

- **K08-V01 Cung lớn Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện cung lớn.
- **K08-V02 Cung lớn Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện cung lớn.
- **K08-V03 Cung lớn Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện cung lớn.
- **K08-V04 Cung lớn Đoản:** thân rút gọn; giữ nhận diện cung lớn.
- **K08-V05 Cung lớn Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện cung lớn.
- **K08-V06 Cung lớn Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện cung lớn.
- **K08-V07 Cung lớn Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện cung lớn.
- **K08-V08 Cung lớn Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện cung lớn.
- **K08-V09 Cung lớn Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện cung lớn.
- **K08-V10 Cung lớn Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện cung lớn.
- **K08-V11 Cung lớn Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện cung lớn.

### K09 — Cung nhỏ
Ngôn ngữ thiết kế: cung ngắn; hành động chủ đạo: bắn nhanh.

- **K09-V01 Cung nhỏ Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện cung nhỏ.
- **K09-V02 Cung nhỏ Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện cung nhỏ.
- **K09-V03 Cung nhỏ Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện cung nhỏ.
- **K09-V04 Cung nhỏ Đoản:** thân rút gọn; giữ nhận diện cung nhỏ.
- **K09-V05 Cung nhỏ Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện cung nhỏ.
- **K09-V06 Cung nhỏ Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện cung nhỏ.
- **K09-V07 Cung nhỏ Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện cung nhỏ.
- **K09-V08 Cung nhỏ Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện cung nhỏ.
- **K09-V09 Cung nhỏ Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện cung nhỏ.
- **K09-V10 Cung nhỏ Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện cung nhỏ.
- **K09-V11 Cung nhỏ Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện cung nhỏ.

### K10 — Cung lửa
Ngôn ngữ thiết kế: cung dẫn nhiệt; hành động chủ đạo: bắn tên lửa.

- **K10-V01 Cung lửa Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện cung lửa.
- **K10-V02 Cung lửa Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện cung lửa.
- **K10-V03 Cung lửa Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện cung lửa.
- **K10-V04 Cung lửa Đoản:** thân rút gọn; giữ nhận diện cung lửa.
- **K10-V05 Cung lửa Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện cung lửa.
- **K10-V06 Cung lửa Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện cung lửa.
- **K10-V07 Cung lửa Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện cung lửa.
- **K10-V08 Cung lửa Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện cung lửa.
- **K10-V09 Cung lửa Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện cung lửa.
- **K10-V10 Cung lửa Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện cung lửa.
- **K10-V11 Cung lửa Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện cung lửa.

### K11 — Cung độc
Ngôn ngữ thiết kế: cung mang độc; hành động chủ đạo: bắn tên độc.

- **K11-V01 Cung độc Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện cung độc.
- **K11-V02 Cung độc Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện cung độc.
- **K11-V03 Cung độc Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện cung độc.
- **K11-V04 Cung độc Đoản:** thân rút gọn; giữ nhận diện cung độc.
- **K11-V05 Cung độc Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện cung độc.
- **K11-V06 Cung độc Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện cung độc.
- **K11-V07 Cung độc Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện cung độc.
- **K11-V08 Cung độc Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện cung độc.
- **K11-V09 Cung độc Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện cung độc.
- **K11-V10 Cung độc Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện cung độc.
- **K11-V11 Cung độc Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện cung độc.

### K12 — Thương
Ngôn ngữ thiết kế: vũ khí cán dài có mũi nhọn; hành động chủ đạo: đâm thẳng.

- **K12-V01 Thương Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện thương.
- **K12-V02 Thương Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện thương.
- **K12-V03 Thương Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện thương.
- **K12-V04 Thương Đoản:** thân rút gọn; giữ nhận diện thương.
- **K12-V05 Thương Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện thương.
- **K12-V06 Thương Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện thương.
- **K12-V07 Thương Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện thương.
- **K12-V08 Thương Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện thương.
- **K12-V09 Thương Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện thương.
- **K12-V10 Thương Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện thương.
- **K12-V11 Thương Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện thương.

### K13 — Rìu
Ngôn ngữ thiết kế: vũ khí chém nặng; hành động chủ đạo: bổ và quét.

- **K13-V01 Rìu Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện rìu.
- **K13-V02 Rìu Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện rìu.
- **K13-V03 Rìu Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện rìu.
- **K13-V04 Rìu Đoản:** thân rút gọn; giữ nhận diện rìu.
- **K13-V05 Rìu Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện rìu.
- **K13-V06 Rìu Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện rìu.
- **K13-V07 Rìu Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện rìu.
- **K13-V08 Rìu Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện rìu.
- **K13-V09 Rìu Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện rìu.
- **K13-V10 Rìu Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện rìu.
- **K13-V11 Rìu Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện rìu.

### K14 — Búa
Ngôn ngữ thiết kế: vũ khí va đập; hành động chủ đạo: đập diện rộng.

- **K14-V01 Búa Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện búa.
- **K14-V02 Búa Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện búa.
- **K14-V03 Búa Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện búa.
- **K14-V04 Búa Đoản:** thân rút gọn; giữ nhận diện búa.
- **K14-V05 Búa Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện búa.
- **K14-V06 Búa Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện búa.
- **K14-V07 Búa Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện búa.
- **K14-V08 Búa Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện búa.
- **K14-V09 Búa Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện búa.
- **K14-V10 Búa Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện búa.
- **K14-V11 Búa Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện búa.

### K15 — Trượng
Ngôn ngữ thiết kế: trượng dẫn phép; hành động chủ đạo: phóng năng lượng.

- **K15-V01 Trượng Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện trượng.
- **K15-V02 Trượng Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện trượng.
- **K15-V03 Trượng Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện trượng.
- **K15-V04 Trượng Đoản:** thân rút gọn; giữ nhận diện trượng.
- **K15-V05 Trượng Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện trượng.
- **K15-V06 Trượng Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện trượng.
- **K15-V07 Trượng Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện trượng.
- **K15-V08 Trượng Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện trượng.
- **K15-V09 Trượng Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện trượng.
- **K15-V10 Trượng Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện trượng.
- **K15-V11 Trượng Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện trượng.

### K16 — Dao găm
Ngôn ngữ thiết kế: lưỡi ngắn; hành động chủ đạo: đâm nhanh.

- **K16-V01 Dao găm Cỡ nhỏ:** dáng gọn, ưu tiên tốc độ; giữ nhận diện dao găm.
- **K16-V02 Dao găm Cỡ lớn:** dáng lớn, đòn nặng; giữ nhận diện dao găm.
- **K16-V03 Dao găm Trường:** kéo dài thân, tăng tầm nhìn; giữ nhận diện dao găm.
- **K16-V04 Dao găm Đoản:** thân rút gọn; giữ nhận diện dao găm.
- **K16-V05 Dao găm Mảnh:** lưỡi/thân thanh mảnh; giữ nhận diện dao găm.
- **K16-V06 Dao găm Bản rộng:** bề mặt rộng, góc cạnh; giữ nhận diện dao găm.
- **K16-V07 Dao găm Cong:** thân cong hoặc nhánh cung cong; giữ nhận diện dao găm.
- **K16-V08 Dao găm Răng cưa:** mép răng cưa hoặc gờ trang trí; giữ nhận diện dao găm.
- **K16-V09 Dao găm Phân khúc:** các đoạn ghép tạo silhouette riêng; giữ nhận diện dao găm.
- **K16-V10 Dao găm Sinh vật:** đầu hoặc vảy sinh vật nguyên bản; giữ nhận diện dao găm.
- **K16-V11 Dao găm Tinh thể:** khảm tinh thể phát sáng; giữ nhận diện dao găm.

## Lớp mutation nguyên tố — đề xuất

- **Độc:** xanh tím, giọt/khói; hiệu ứng độc cần xác định thời gian và cộng dồn.
- **Lửa:** cam đỏ, tàn lửa; vệt cháy.
- **Sấm:** tím trắng, vòng xung; cần phân biệt lối chơi với điện.
- **Điện:** xanh trắng, hồ quang; cần phân biệt lối chơi với sấm.
- **Nước:** xanh lam, tia nước.
- **Băng:** xanh nhạt, mảnh băng.
- **Gió:** xanh ngọc, vệt xoáy.
- **Đất:** nâu, đá vỡ.
- **Dung nham:** đen đỏ, vết nứt và giọt nóng.

## Lớp tạo hình sinh vật — đề xuất

Trâu, bò, lợn, gà, cá, cá sấu, khủng long, rồng, cá mập, kraken, quái khổng lồ nguyên bản. Mỗi lớp cần silhouette và SFX/VFX riêng khi được sản xuất; ý tưởng không cho phép sao chép nhân vật có bản quyền.

## Bước duyệt

1. Duyệt 16 nhóm hoặc chỉ định nhóm cần bỏ/thêm.
2. Duyệt danh sách 11 kiểu nền, xác nhận mỗi kiểu cần thiết kế riêng cho từng nhóm hay có ngoại lệ.
3. Chốt mutation nào áp dụng cho nhóm nào, số tổ hợp cần sản xuất và chỉ số; chưa tự nhân toàn bộ tổ hợp.
4. Sau khi duyệt, lập art bible với độ phân giải pixel, kích thước, rig, bộ 6+ animation riêng, 1–3 animation chung và bảng SFX/VFX.
