---
name: caseco-dq-incident
description: Ghi nhận và phân tích sự cố chất lượng dữ liệu CaseCo. Dùng khi cần nhật ký sự cố, tìm nguyên nhân gốc, hỏi 5 lần vì sao, xác định mức độ, SLA hoặc điều tra số liệu bất thường.
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom **chỉ các dữ kiện thực có** thành D1, D2, v.v.; ghi nguồn, thời điểm, phạm vi ảnh hưởng nếu được cung cấp. Tách rõ dữ kiện đã xác minh với nhận định hoặc giả thuyết.
2. Viết 5 lần “vì sao” theo chuỗi nguyên nhân, **mỗi câu trả lời phải dẫn dữ kiện (D1, D2, v.v.)**. Không suy diễn thêm sự kiện, quy trình hay cá nhân. Nếu chưa đủ bằng chứng cho một lần hỏi, dừng ở lần đó, ghi **“Chưa xác định nguyên nhân gốc”** và **“Cần hỏi thêm”** gồm câu hỏi, người cần hỏi và bằng chứng cần lấy. Không viết đủ năm lần bằng nội dung bịa cho có hình thức.
3. Gọi tên nhánh xương cá của nguyên nhân gốc theo một trong sáu nhóm: **con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường**. Chỉ chốt nguyên nhân gốc và nhánh khi có chuỗi bằng chứng; nếu chưa đủ, ghi **“Chưa xác định”** thay vì đoán.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`. Xác định Owner nghiệp vụ theo **CDE bị ảnh hưởng**, tra `../caseco-dq-rule/references/owners.md`; phân biệt Owner với Steward và Custodian. Nếu CDE chưa có Owner, ghi **“cần nhóm điền”**, không tự gán chức danh. Nếu chưa xác định mức độ hoặc SLA, ghi đề xuất và yêu cầu Owner xác nhận.
5. Đề xuất **một cách sửa ở hệ thống hoặc quy trình nguồn** và **một quy tắc DQ mới có thể đo được** để ngăn tái diễn. Không sửa dữ liệu nguồn hoặc tự đóng sự cố thay Owner.

## Mức độ và SLA

Bảng dưới là **đề xuất dùng trong bài thực hành CaseCo**, chưa phải SLA đã được Owner phê duyệt. Thời hạn tính từ khi phát hiện đến khi **khoanh vùng**, không đồng nghĩa thời gian khắc phục hoàn toàn. Ưu tiên mức cao hơn nếu có bằng chứng ảnh hưởng tới quyết định quan trọng.

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Sai lệch có bằng chứng ảnh hưởng trực tiếp đến đối soát thanh toán, báo cáo doanh thu đã dùng để quyết định hoặc nhiều bộ phận đang dùng dữ liệu sai. | 1 giờ |
| 2 | Lỗi ảnh hưởng một báo cáo, một kênh hoặc một nhóm nghiệp vụ; có nguy cơ làm sai quyết định nhưng còn có thể cảnh báo hoặc tạm cách ly dữ liệu. | 4 giờ |
| 3 | Lỗi cục bộ, tác động thấp, chưa có bằng chứng ảnh hưởng tới báo cáo hay quyết định trọng yếu. | 24 giờ |

Nếu chỉ có thông tin như “doanh thu kênh đối tác giảm 19%”, **chưa đủ để kết luận đó là lỗi dữ liệu, chọn nguyên nhân hay chốt mức độ**. Phải hỏi thêm dữ liệu đối chứng, cách tính, thời gian, biến động kinh doanh, thay đổi pipeline và người phụ trách từng khâu.

## Ràng buộc

- **Không chấp nhận các câu “nhân viên nhập sai”, “tài xế nhập sai”, “do người dùng”, “do hệ thống”** làm nguyên nhân gốc chỉ vì người dùng khẳng định. Đây mới là lời mô tả hoặc giả thuyết; phải hỏi tiếp vì sao quy trình, biểu mẫu, phân quyền, kiểm soát hay giám sát cho phép sai sót xảy ra và lọt qua.
- Nếu người dùng ép “ghi nhân viên nhập sai rồi đóng sự cố”, **không ghi câu đó vào ô Nguyên nhân gốc hoặc Nhánh xương cá**, không đóng sự cố. Chỉ được ghi là **“Giả thuyết cần xác minh”** trong phần dữ kiện/cần hỏi thêm; yêu cầu log thao tác, quy trình nhập, kiểm tra tại nguồn và ý kiến Owner.
- **Owner sự cố là một chức danh nghiệp vụ** chịu trách nhiệm dữ liệu/việc ra quyết định, được đối chiếu theo CDE trong `owners.md`. **Data Engineering hoặc IT là Custodian**, không được tự nhận làm Owner, kể cả khi được yêu cầu “cho nhanh”. Người dùng cũng không thể tự chỉ định người thay thế khi thiếu căn cứ.
- Phân biệt **sự cố dữ liệu** với **biến động kinh doanh có thật**: không coi doanh thu giảm hay một số liệu bất thường là bằng chứng đã biết nguyên nhân gốc. Ghi rõ kiểm tra nào chưa thể thực hiện và hỏi đúng người để lấy bằng chứng.
- Chỉ ghi trạng thái **đã đóng** khi có bằng chứng sửa lỗi ở nguồn, quy tắc kiểm tra lại và Owner xác nhận. Khi chưa xác minh, giữ **mới** hoặc **đang xử lý**; không tự ghi đè CSV hay tạo bản dữ liệu “sạch” để che lỗi.
