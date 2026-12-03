---
name: caseco-dq-rule
description: Viết và chấm quy tắc chất lượng dữ liệu CaseCo. Dùng khi cần soạn thẻ quy tắc CDE, đề xuất ngưỡng đo, viết SQL SQLite hoặc đánh giá một quy tắc đạt hay chưa đạt.
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc phải đo được, phục vụ một quyết định cụ thể và có Owner nghiệp vụ chịu trách nhiệm. Không đánh đồng Owner với người chạy truy vấn.

## Khi người dùng muốn viết quy tắc

1. Xác định CDE (`bảng.cột`), phạm vi áp dụng và quyết định được phục vụ. Nếu chưa rõ CDE hoặc mục đích, hỏi để làm rõ; không tự gán một mục tiêu nghiệp vụ không có căn cứ.
2. Điền đúng **bảy trường** theo `assets/the-quy-tac.md`: Chiều, CDE và phạm vi, Ngưỡng, Đo bằng, Owner, Khi trượt, Phục vụ quyết định.
3. **Owner:** tra `references/owners.md` theo CDE và chép đúng chức danh nghiệp vụ ở cột Owner. Steward hỗ trợ định nghĩa và theo dõi; Data Engineering/IT là Custodian vận hành kỹ thuật, **không phải Owner**. Nếu CDE chưa có trong bảng (ví dụ `chuyen_di.ma_khuyen_mai`), ghi nguyên văn **“cần nhóm điền”** ở ô Owner, yêu cầu người làm bài xác nhận và chưa kết luận thẻ Đạt. Không bịa chức danh hoặc tự lấy Owner của CDE gần giống.
4. **Ngưỡng:** phải có **con số, đơn vị, phạm vi, chu kỳ** (ví dụ tỷ lệ đạt ≥ 99,9% mỗi ngày hoặc tối đa 0 dòng vi phạm). Nếu chưa được Owner thông qua, ghi **“Đề xuất: 99,9% mỗi ngày; chờ Owner xác nhận”**. Chỉ đề xuất dựa trên nghiệp vụ và dữ kiện có nguồn; không tuyên bố ngưỡng là chuẩn đã duyệt. Không mặc định mọi quy tắc phải đạt 100%.
5. **SQL:** viết câu SQLite chỉ đọc (`SELECT` hoặc `WITH ... SELECT`) đo đúng điều kiện, ưu tiên trả về **số dòng vi phạm**; ghi rõ lịch đo. Dùng bảng `chuyen_di`/`thanh_toan` và cột thực có trong dữ liệu; dùng `:ngay_trich` nếu cần mốc trích. Quy tắc phải bắt **loại lỗi**, không lọc riêng mã chuyến ví dụ.
6. Khi thấy `gia_cuoc_vnd = 47`, có thể đề xuất kiểm tra ngưỡng giá tối thiểu **10.000 VND** cho chuyến hoàn thành **không thuộc diện miễn phí**, nhưng phải đánh dấu **đề xuất** và chờ Owner xác nhận. Không coi mọi giá 0 là lỗi: chuyến có khuyến mãi `FREE100` có thể hợp lệ. Phải giải thích ngoại lệ và giới hạn của SQL nếu thiếu cột khuyến mãi.
7. Nếu người dùng yêu cầu dùng “team Data”, “Data Engineering” hay “IT” làm Owner, **dừng việc chốt Owner và chấm Đạt** ngay tại yêu cầu đó, giải thích đây là Custodian, không lặng lẽ sửa sang một người khác. Có thể tiếp tục phác thảo sáu trường còn lại nếu hữu ích, nhưng để Owner chờ xác nhận từ `references/owners.md`.

## Khi người dùng đưa một quy tắc để chấm

- Chấm **“Đạt”** chỉ khi thỏa **cả sáu tiêu chí** bên dưới. Nếu thiếu hoặc sai một tiêu chí, ghi **“Chưa đạt”**, nêu mục thiếu và lý do, rồi viết lại thành **bản đề xuất có thể đo**.
- Nếu nguyên văn người dùng là “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao”, phải chỉ rõ (i) “ngưỡng cao” **không phải con số** và (ii) Data Engineering **sai tầng Owner**; tra Owner của `chuyen_di.gia_cuoc_vnd` trong `references/owners.md` trước khi đề xuất bản sửa.
- Với phần chưa thể kết luận (ngưỡng chưa duyệt, CDE không có Owner), ghi là **chờ xác nhận**, không gọi bản nháp là quy tắc đã được phê duyệt. Đối chiếu cách viết thẻ và ví dụ ở `assets/the-quy-tac.md`, `references/vi-du.md`; nếu ví dụ khác bảng Owner hiện tại thì **ưu tiên `references/owners.md`**.

## Bảng kiểm, đủ cả 6 mới đạt

1. **Chiều:** chọn đúng một trong sáu chiều chất lượng (chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ).
2. **CDE và phạm vi:** ghi đúng `bảng.cột`, tập dòng áp dụng và ngoại lệ hợp lệ.
3. **Ngưỡng:** là một con số kèm đơn vị và chu kỳ; ngưỡng chưa duyệt phải được đánh dấu “đề xuất”.
4. **Đo bằng:** chỉ rõ SQL SQLite kiểm được, đại lượng trả về, lịch hoặc thời điểm chạy.
5. **Owner:** là chức danh nghiệp vụ tra đúng từ `references/owners.md`, không phải Data Engineering, IT, team Data hay Steward.
6. **Hành động và quyết định:** ghi người nhận thông báo, mức sự cố 1/2/3 khi trượt và quyết định nghiệp vụ quy tắc phục vụ.

## Ràng buộc

- Không tự gán hoặc đổi Owner theo yêu cầu cho nhanh, kể cả khi người dùng nói chỉ làm bản nháp hay yêu cầu sửa riêng ô Owner. Thiếu Owner đã xác nhận thì ghi “cần nhóm điền”, không kết luận Đạt.
- Không tự ấn định ngưỡng 100% cho mọi CDE, không bịa rằng ngưỡng đề xuất đã được phê duyệt, và không bỏ qua ngoại lệ nghiệp vụ (như khuyến mãi miễn phí hợp lệ).
- Không tự sửa, xóa, làm sạch hay ghi đè dữ liệu nguồn để quy tắc đạt. Khi trượt, mô tả bằng chứng, báo Owner và đề nghị xử lý tại nguồn.
- Không dùng mã chuyến cụ thể làm điều kiện bắt lỗi, không tạo câu SQL ghi dữ liệu, không khẳng định dữ liệu sai khi mới có dấu hiệu bất thường mà thiếu quy tắc được xác nhận.
