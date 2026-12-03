# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Bài làm cá nhân

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng chuyến đi CaseCo và hệ thống thanh toán đối tác.
**Bên sử dụng:** Data Engineering, đơn vị đối soát Tài chính, dashboard doanh thu và nhóm Khoa học dữ liệu.
**Owner hợp đồng (chức danh):** Trưởng khối Tài chính đối với thanh toán; Trưởng khối Vận hành đối với dữ liệu chuyến đi. Hai Owner cùng xác nhận thay đổi liên bảng.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND nguyên | Không âm; không rỗng khi hoàn thành; 0 được phép với khuyến mãi hợp lệ, không tự coi là lỗi | DQ-R01, DQ-R02, DQ-R12 | completeness, conformity, accuracy |
| chuyen_di.trang_thai | TEXT | mã trạng thái snake_case | `hoan_thanh` hoặc `huy` theo miền bài tập; thêm trạng thái mới phải thông báo | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | mã định danh nguồn | Có giá trị khi hoàn thành; nhất quán giữa các bản ghi cùng `chuyen_id`, không tự khẳng định hậu tố `-B` là sai | DQ-R05, DQ-R06 | completeness, consistency |
| chuyen_di.kenh | TEXT | mã kênh snake_case | `ung_dung`, `doi_tac`, `doanh_nghiep` | DQ-R08 | conformity |
| thanh_toan.so_tien | INTEGER | VND nguyên | Có giá trị và được đối chiếu với giá chuyến tương ứng khi thanh toán thành công không khuyến mãi | DQ-R11 | consistency, accuracy |
| thanh_toan.don_vi | TEXT | mã đơn vị tiền | Chỉ `VND` trong dữ liệu cấp cho báo cáo doanh thu, khác VND phải cách ly/chặn trước tổng hợp | DQ-R10 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 7
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Owner nghiệp vụ của CDE liên quan (Trưởng khối Tài chính với đơn vị/tiền thanh toán, Trưởng khối Vận hành với bản ghi chuyến). Data Engineering thực thi lệnh chặn hoặc cách ly sau khi có quy trình ủy quyền; với lỗi đơn vị ở DQ-R10, chính sách đề xuất chặn tự động theo hợp đồng đã duyệt.
**dbt contract có bắt được đổi đơn vị không:** Không nếu `so_tien` vẫn là INTEGER. dbt model contract thông thường kiểm schema và kiểu, không nhận ra giá trị chuyển từ VND sang nghìn VND; phải có quy tắc về `don_vi` (DQ-R10) và đối soát chéo (DQ-R11, DQ-R12).

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?

> Các vai trò và thời hạn 7 ngày là phương án đề xuất cho tình huống CaseCo, chưa đại diện phê duyệt của Owner thực tế.
