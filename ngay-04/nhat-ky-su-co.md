# Nhật ký sự cố chất lượng dữ liệu · Bài làm cá nhân

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Đổi dòng tiêu đề dưới đây thành `### DQ-1 · <tên ngắn của sự cố>` rồi điền.

### DQ-1 · Thanh toán có đơn vị nghìn VND lọt vào nguồn tổng hợp

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R10: `thanh_toan.don_vi` phải là `VND` đối với thanh toán thành công; dữ liệu tuần 48 có 15 bản ghi `nghin_VND` |
| Phát hiện lúc, bởi | Phân tích bộ dữ liệu tuần 48, thời điểm trích `2026-11-30 06:00`; kiểm tra bằng Python/SQLite trên CSV trong repo, bản nháp ChatGPT |
| Mức độ | 1 (đề xuất do nguy cơ ảnh hưởng báo cáo doanh thu và đối soát, chờ Owner xác nhận) |
| Owner | Trưởng khối Tài chính |
| SLA | 1 giờ khoanh vùng (đề xuất trong Skill 3, chưa duyệt) |
| Ảnh hưởng | Bước 02 đưa mọi thanh toán `thanh_cong` vào staging mà không lọc đơn vị; bước 03 `SUM(t.so_tien)` không chuẩn hóa đơn vị. Có nguy cơ báo cáo `doanh_thu_theo_kenh.doanh_thu_vnd` sai, chưa định lượng chính thức |
| Trạng thái | mới, đang cần Owner xác minh; chưa đóng |

**Dữ kiện:** (D1) `thanh_toan_tuan48.csv` có 15 dòng `don_vi = nghin_VND` trên 322 dòng thanh toán. (D2) `du-lieu/sql/02_stg_thanh_toan.sql` lọc `trang_thai = thanh_cong`, không kiểm `don_vi`. (D3) `du-lieu/sql/03_doanh_thu_theo_kenh.sql` tính `COALESCE(SUM(t.so_tien),0)` mà không dùng `t.don_vi`. (D4) `capstone/chat-luong/hop-dong-chat-luong.md` trong bản bài tập mới chỉ là hợp đồng đề xuất, chưa phải xác nhận của hệ thống nguồn.

**5 lần vì sao**

1. Vì sao có nguy cơ doanh thu kênh bị sai? Vì bước tổng hợp cộng các trị số `so_tien` bất kể `don_vi` (D3), trong khi bản ghi có hơn một đơn vị (D1).
2. Vì sao các dòng đơn vị `nghin_VND` đi tới lớp staging? Vì bước 02 chỉ lọc thanh toán thành công, không lọc hoặc chuẩn hóa đơn vị (D1, D2).
3. Vì sao bảng tổng hợp không phát hiện chênh đơn vị? Vì câu `SUM()` không kiểm `don_vi` và không có biểu thức quy đổi theo đơn vị (D3).
4. Vì sao kiểm soát đầu vào hiện tại chưa ngăn được loại vi phạm này? Chỉ có bằng chứng về hai đoạn SQL 02/03 thiếu bước kiểm (D2, D3); cần xác minh quy tắc tại nguồn và các tầng khác trước khi kết luận toàn hệ thống.
5. Vì sao thay đổi định dạng/đơn vị không được cảnh báo từ trước? **Chưa xác định**; hợp đồng hiện tại chỉ là đề xuất chưa được Owner phê duyệt (D4), cần hỏi nhóm phát hành API và Owner Tài chính.

**Nguyên nhân gốc:** Chưa đủ bằng chứng để chốt nguyên nhân tổ chức. Điểm yếu kiểm soát đã chứng minh: SQL 02/03 không xác nhận `don_vi` trước cộng tiền (D2, D3). · **Nhánh xương cá:** hệ thống (nhánh điều tra, chưa kết luận nguyên nhân gốc).

**Sửa ở nguồn:** Đề xuất hệ thống thanh toán xuất tất cả số tiền theo VND và khai báo `don_vi`; xác nhận lại lịch sử thay đổi đơn vị, không sửa CSV gốc để che lỗi. Bổ sung bước kiểm/cách ly đơn vị trước `SUM` (D2, D3). · **Quy tắc mới:** DQ-R10 trong `capstone/chat-luong/dq_rules.sql` trả về số bản ghi thành công có đơn vị khác VND. · **Cần hỏi thêm:** Owner Tài chính xác minh đơn vị chuẩn và chứng từ, Data Engineering cung cấp log phát hành API, nhật ký thay đổi schema, thời điểm triển khai, kết quả đối soát và bằng chứng sửa nguồn để hoàn tất RCA.

> **Phạm vi:** Đây là hồ sơ sự cố thực hành dựa trên CSV tuần 48 và SQL trong repo; chưa phải quyết định phê duyệt của Owner. Các điểm quy trình còn thiếu chứng cứ được giữ ở mục Cần hỏi thêm.
