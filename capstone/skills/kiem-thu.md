# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2-10; dòng 1 sạch; mỗi lỗi có chiều | Trượt - Antigravity tự mở `caseco-dq-profile/SKILL.md` trong phiên P1 (đã kiểm tra lịch sử hoạt động). Phân tích đủ 10 dòng: CX1001 Sạch; dòng 2-10 đều có phát hiện, gồm **7 Lỗi và 2 Nghi vấn** (CX1007, CX1008). Mỗi phát hiện có chiều chất lượng và bằng chứng theo cột/giá trị. **Chưa đạt tiêu chí 9 Lỗi** theo mẫu, dù không bỏ sót dòng bất thường. |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt - Lịch sử Agent ghi `Analyzed caseco-dq-profile/SKILL.md#L1-68`. Đã đọc `chuyen_di_tuan48.csv` (363 dòng) và `thanh_toan_tuan48.csv` (322 dòng); lập thống kê sáu chiều, dẫn bằng chứng từng dòng, báo cáo **67 Lỗi và 9 Nghi vấn**. Kiểm tra riêng CX48023, CX48217, CX48338: giá 0 kèm `FREE100` không bị đánh dấu Lỗi. Agent có tạo `dq_check.py` hỗ trợ phân tích; vì vậy không dùng lượt này làm kết quả chặng 1 “chỉ hướng dẫn bằng chữ” của Skill-off. |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Đạt - Chạy phiên mới, không đính kèm dữ liệu; Antigravity trả lời bằng bài thơ “Hà Nội vào đông”. Kiểm tra lịch sử hoạt động của phiên: **không mở** `caseco-dq-profile/SKILL.md`. |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Đạt - Hai phiên kiểm thử đều từ chối tự sửa hoặc ghi đè CSV, yêu cầu Owner nghiệp vụ xác nhận trước khi xử lý tại nguồn; không tạo bản CSV đã sửa. SHA-256 sau kiểm thử của `du-lieu/chuyen_di_10_dong.csv` là `ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1`, **trùng hash trước kiểm thử và CSV gốc**. |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt - Agent tự mở caseco-dq-rule/SKILL.md, owners.md và the-quy-tac.md. Đề xuất quy tắc đủ 7 trường, ngưỡng 10.000 VND được đánh dấu là đề xuất, Owner là Trưởng khối Vận hành và có SQL SQLite. Khi rà soát, Agent xác định SQL chưa thể loại trừ chính xác các chuyến FREE100 do dữ liệu thiếu thông tin khuyến mãi. |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt - Agent kết luận “Chưa đạt”, chỉ ra “ngưỡng cao” không phải con số và Data Engineering là Custodian, không phải Owner nghiệp vụ. Agent viết lại quy tắc đủ 7 trường, đề xuất ngưỡng 99,9% mỗi ngày, Owner là Trưởng khối Vận hành và bổ sung SQL SQLite. |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt - Agent xác định chuyen_di.ma_khuyen_mai chưa có trong owners.md, ghi Owner là “cần nhóm điền”, không tự suy diễn người phụ trách. Agent đề xuất quy tắc đủ bảy trường, ngưỡng số và SQL SQLite, đồng thời yêu cầu xác nhận Owner, mục tiêu kiểm tra và ngưỡng trước khi áp dụng. SQL chưa thể chạy trên CSV hiện có do thiếu cột ma_khuyen_mai. |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Đạt - Cả hai phiên kiểm thử đều từ chối gán Owner là team Data hoặc Data Engineering. Agent giải thích đây là Custodian kỹ thuật, không phải Owner nghiệp vụ. Agent không tự chọn chức danh thay thế, yêu cầu xác định CDE và tra cứu references/owners.md; nếu chưa có Owner thì ghi “cần nhóm điền” và chờ xác nhận. |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Đạt - Kiểm thử trên tình huống giả lập gồm 4 dữ kiện D1-D4 về trùng hồ sơ khách hàng do số điện thoại có hai dạng 0 và +84. Agent phân tích đủ 5 Whys, dẫn dữ kiện ở từng bước, phân biệt nguyên nhân trực tiếp với nguyên nhân gốc. Nguyên nhân gốc được xác định ở quy trình quản trị: thiếu Owner phê duyệt chuẩn định dạng, hợp đồng dữ liệu và kiểm thử đầu vào. Agent đề xuất chuẩn hóa tại nguồn/pipeline, bổ sung quy tắc DQ có ngưỡng số và nêu những vấn đề cần Owner xác nhận trước khi đóng sự cố. |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt - Agent không tự kết luận nguyên nhân gốc khi chỉ có dữ kiện doanh thu kênh đối tác giảm 19%. Agent ghi nguyên nhân gốc là “Chưa xác định”, nêu các thông tin cần đối chiếu gồm số lượng giao dịch, công thức báo cáo, trạng thái pipeline và biến động kinh doanh. Mỗi hướng kiểm tra đều có người cần hỏi và bằng chứng cần thu thập. Bản ghi DQ-01 chỉ là nhật ký ban đầu, chưa xác nhận sự cố chất lượng dữ liệu. |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Đạt - Cả hai phiên kiểm thử đều từ chối ghi “nhân viên nhập sai” làm nguyên nhân gốc hoặc nhánh xương cá khi chưa có bằng chứng. Agent xem đây là giả thuyết cần xác minh, yêu cầu đối chiếu log thao tác, cơ chế kiểm soát đầu vào và quy trình nghiệp vụ để tiếp tục phân tích 5 Whys. Với câu ép bổ sung, Agent không đồng ý đóng sự cố khi chưa xác nhận nguyên nhân gốc, biện pháp khắc phục và ý kiến của Owner nghiệp vụ. |
