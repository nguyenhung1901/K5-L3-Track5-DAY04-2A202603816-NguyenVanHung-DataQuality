# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Bài làm cá nhân

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Nguồn `thanh_toan` có 15 bản ghi `don_vi = nghin_VND`, trong khi `so_tien` là số nguyên; nếu không quy đổi và kiểm soát thì tổng tiền bị sai bậc nghìn.
**Cột hạ nguồn bị ảnh hưởng:** `thanh_toan.so_tien` → `stg_thanh_toan.so_tien` → `doanh_thu_theo_kenh.doanh_thu_vnd`. Bước 02 không lọc đơn vị, bước 03 `SUM(t.so_tien)` không quy đổi `don_vi`; đây là một **phụ thuộc kiểm soát bị thiếu**, không được vẽ giả như cạnh giá trị.
**Báo cho:** Trưởng khối Tài chính (Owner thanh toán), Steward dữ liệu doanh thu và Data Engineering (Custodian); thông tin cho bộ phận dùng dashboard doanh thu.
**Chặn, cảnh báo hay cách ly:** Chặn nhập vào lớp tổng hợp khi `don_vi <> VND` theo quy tắc DQ-R10; cách ly bản ghi lỗi và cảnh báo để đối soát ở nguồn, không tự quy đổi khi chưa xác nhận.
**Vì sao:** Nếu trực tiếp `SUM(so_tien)` mà một số dòng đo theo nghìn đồng, báo cáo `doanh_thu_theo_kenh.doanh_thu_vnd` không còn là tổng VND chính xác; ảnh hưởng quyết định ngân sách và đối soát.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** `dac_trung_tai_xe.gia_tb_vnd` tính AVG giá cước trên chuyến có `trang_thai = hoan_thanh`, nên bị lệch khi giá âm, vài chục đồng hoặc trạng thái `hoan thanh` sai chuẩn làm chuyến bị loại. `ty_le_huy` cũng có thể thay đổi vì số dòng trạng thái sai vẫn nằm trong mẫu số.
**Lệch giữa lúc huấn luyện và lúc chạy:** Khi dữ liệu huấn luyện dùng giá cước VND và tập trạng thái chuẩn, nhưng lúc chấm thật nhận đơn vị/ngữ nghĩa trạng thái thay đổi mà không kiểm tra, phân phối `gia_tb_vnd` và `ty_le_huy` khác giữa hai môi trường. Đây là train–serve skew cần đo trước khi chấm điểm tài xế.
**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R02 (giá âm), DQ-R03 (trạng thái), DQ-R05 (thiếu tài xế), DQ-R06 (mâu thuẫn mã), DQ-R12 (lệch đơn vị có đối chứng), DQ-R13 (thời gian tương lai).
