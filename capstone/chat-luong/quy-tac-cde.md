# Quy tắc chất lượng cho CDE · Bài làm cá nhân

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước bắt buộc trên chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Chuyến có `trang_thai = hoan_thanh`, bao gồm chuyến miễn phí |
| Ngưỡng | **Đề xuất:** 0 dòng thiếu giá mỗi ngày; 0 VND là giá trị hợp lệ nếu có khuyến mãi |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; đối chiếu bản ghi ở hệ thống nguồn |
| Phục vụ quyết định | Chặn báo cáo giá cước thiếu đầu vào |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

### DQ-R02 · Giá cước không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Các chuyến hoàn thành đã có giá cước |
| Ngưỡng | **Đề xuất:** 0 dòng có giá cước âm mỗi ngày; ngưỡng đề xuất |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; yêu cầu kiểm tra logic định giá tại nguồn |
| Phục vụ quyết định | Ngăn doanh thu âm giả và sai đối soát |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái chuyến thuộc miền cho phép

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · Toàn bộ bản ghi chuyến đi |
| Ngưỡng | **Đề xuất:** 0 dòng ngoài `hoan_thanh`, `huy` mỗi ngày; miền giá trị đề xuất theo dữ liệu bài học |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; kiểm tra giá trị trạng thái mới từ ứng dụng |
| Phục vụ quyết định | Đếm đúng chuyến hoàn thành và chuyến hủy |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cách ly

### DQ-R04 · Thời điểm kết thúc không trước đặt chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · Chuyến hoàn thành có đủ `dat_luc` và `ket_thuc_luc` |
| Ngưỡng | **Đề xuất:** 0 dòng `ket_thuc_luc < dat_luc` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; kiểm tra đồng hồ/mapping nguồn |
| Phục vụ quyết định | Bảo đảm thời lượng chuyến và báo cáo theo thời điểm |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

### DQ-R05 · Mã tài xế không được thiếu trên chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · Chuyến có `trang_thai = hoan_thanh` |
| Ngưỡng | **Đề xuất:** 0 dòng thiếu `tai_xe_id` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi, đối chiếu điều phối tài xế |
| Phục vụ quyết định | Bảo vệ đối soát trả tiền và đặc trưng tài xế |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

### DQ-R06 · Một chuyến không có hai mã tài xế mâu thuẫn

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · Những bản ghi cùng `chuyen_id` và có mã tài xế |
| Ngưỡng | **Đề xuất:** 0 dòng có cùng `chuyen_id` nhưng `tai_xe_id` khác nhau mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; đối chiếu hệ thống điều phối |
| Phục vụ quyết định | Tránh gán chuyến nhầm tài xế và làm sai đặc trưng |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

**Ghi chú kiểm thử tuần 48:** DQ-R06 trả về **0 dòng vi phạm**. Điều kiện SQL chỉ phát hiện các bản ghi có cùng `chuyen_id` nhưng `tai_xe_id` khác nhau (không rỗng). Dữ liệu tuần 48 không có trường hợp thỏa điều kiện này, nên giữ quy tắc để giám sát các kỳ tiếp theo. Các mã tài xế có hậu tố `-B` không tự chứng minh hai hồ sơ thuộc cùng một người; cần đối chiếu định danh và xác nhận nghiệp vụ trước khi kết luận trùng thực thể.

### DQ-R07 · Mã chuyến không trùng

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · Toàn bộ chuyến đi trong kỳ |
| Ngưỡng | **Đề xuất:** 0 bản ghi thừa vì trùng `chuyen_id` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; truy nguồn gửi lặp |
| Phục vụ quyết định | Tránh đếm trùng chuyến và tổng doanh thu |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cách ly

### DQ-R08 · Kênh chuyến đi thuộc miền cho phép

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · Toàn bộ chuyến đi trong kỳ |
| Ngưỡng | **Đề xuất:** 0 dòng ngoài `ung_dung`, `doi_tac`, `doanh_nghiep` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; xác minh mapping kênh |
| Phục vụ quyết định | Bảo vệ phân bổ doanh thu và chiến dịch theo kênh |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

### DQ-R09 · Ghi nhận chuyến trong vòng hai giờ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · Chuyến hoàn thành có thời điểm kết thúc và ghi nhận |
| Ngưỡng | **Đề xuất:** 0 dòng trễ quá 2 giờ mỗi ngày; ngưỡng 2 giờ đề xuất |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi và Custodian để xem pipeline |
| Phục vụ quyết định | Đảm bảo dashboard và chốt sổ đúng hạn |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

### DQ-R10 · Đơn vị tiền thanh toán luôn là VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · Thanh toán có `trang_thai = thanh_cong` |
| Ngưỡng | **Đề xuất:** 0 dòng có `don_vi` khác VND mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, Báo Steward dữ liệu doanh thu và Custodian; khoanh vùng giao dịch sai đơn vị |
| Phục vụ quyết định | Ngăn tổng tiền sai hệ số một nghìn khi chốt doanh thu |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** chặn

### DQ-R11 · Tiền thanh toán khớp giá cước khi không có khuyến mãi

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · Thanh toán thành công theo chuyến hoàn thành, `don_vi = VND`, không có khuyến mãi |
| Ngưỡng | **Đề xuất:** 0 dòng lệch quá 1.000 VND mỗi ngày; dung sai 1.000 VND đề xuất |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, Báo Steward dữ liệu doanh thu; khoanh vùng đối soát; kiểm tra giao dịch nguồn |
| Phục vụ quyết định | Bảo vệ quyết định chốt doanh thu và đối soát |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

### DQ-R12 · Phát hiện giá cước khác hệ đơn vị với tiền nguồn

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Chuyến hoàn thành được thanh toán thành công, chưa có khuyến mãi, đối chiếu đơn vị tiền từ nguồn thanh toán |
| Ngưỡng | **Đề xuất:** 0 cặp bản ghi có số bằng nhau nhưng đơn vị một bên `nghin_VND` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, Báo Steward dữ liệu chuyến đi và Steward doanh thu; đối chiếu chứng từ thật trước khi sửa |
| Phục vụ quyết định | Ngăn huấn luyện giá và tổng doanh thu bị lệch theo bậc nghìn |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo

### DQ-R13 · Ngày kết thúc không nằm sau mốc trích

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · Chuyến hoàn thành có thời điểm kết thúc |
| Ngưỡng | **Đề xuất:** 0 dòng `ket_thuc_luc > :ngay_trich` mỗi lần trích; ngưỡng đề xuất |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R13 · 06:00 hằng ngày (hoặc tại mốc trích) |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, Báo Steward dữ liệu chuyến đi; kiểm tra múi giờ và đồng bộ thời gian |
| Phục vụ quyết định | Ngăn tính báo cáo từ chuyến ở tương lai |

**Nguồn:** ChatGPT hỗ trợ viết bản nháp, người làm bài rà soát logic và thử với `labkit` · **Hành động khi trượt:** cảnh báo
