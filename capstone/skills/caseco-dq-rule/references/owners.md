# Owner theo CDE · đối chiếu với Catalog CaseCo Ngày 3

Bảng dưới kế thừa **Owner/Steward/Custodian theo bộ dữ liệu** trong `capstone/catalog/README.md` của bài Ngày 3 đã thực hiện. Đây là phân công phục vụ bài tập CaseCo, cần người làm bài xác nhận trước khi xem là quyết định phê duyệt ở cấp CDE.

| CDE | Owner nghiệp vụ | Steward | Custodian |
|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Data Engineering |
| thanh_toan.so_tien, thanh_toan.don_vi | Trưởng khối Tài chính | Steward dữ liệu doanh thu | Data Engineering |
| chuyen_di.trang_thai | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Data Engineering |
| chuyen_di.tai_xe_id | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Data Engineering |
| chuyen_di.kenh | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Data Engineering |

**Phân biệt:** `chuyen_di.tai_xe_id` ở đây là thông tin tài xế gắn với *chuyến đi*, do bên vận hành quản lý chất lượng bản ghi chuyến. Hồ sơ tài xế gốc (`tai_xe_ho_so`, `tai_xe_ung_dung`) trong Catalog Ngày 3 có Owner **Trưởng nhóm Quản lý tài xế**. Nếu quy tắc đối chiếu dữ liệu định danh giữa hai hệ thống, hai vai phải cùng xác nhận trách nhiệm.

**Lưu ý về tiền:** Khối Tài chính sử dụng `gia_cuoc_vnd` để đối soát; quy tắc đối soát liên bảng cần phối hợp Trưởng khối Tài chính. Vai Owner ở dòng `chuyen_di.gia_cuoc_vnd` hiện kế thừa từ Catalog bảng nguồn; nếu lớp đã duyệt Owner CDE khác với Owner bảng, cập nhật dòng này và các thẻ quy tắc liên quan cho thống nhất.
