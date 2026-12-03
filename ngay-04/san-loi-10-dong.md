# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Bài làm cá nhân

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | Không áp dụng | Chưa phát hiện vi phạm trong các trường được kiểm tra | Không áp dụng |
| 2 | CX1002 | Lỗi | Đầy đủ | gia_cuoc_vnd để trống dù trang_thai = hoan_thanh | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | giá trị kenh viết sai | Data Science |
| 4 | CX1004 | Lỗi | Chính xác | thời gian ket_thuc_luc sớm hơn dat_luc | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | Ghi nhận kết thúc sau 73 giờ 14 phút, vượt ngưỡng tham chiếu 2 giờ | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | chuyến này đã được ghi rồi, trùng lặp | Data Science |
| 7 | CX1007 | Nghi vấn | Chính xác | gia_cuoc_vnd khó có thể là 47 đồng, có thể là sai đơn vị tiền | Tài chính |
| 8 | CX1008 | Nghi vấn | Hợp lệ | `tai_xe_id = TX0023-B` khác mã `TX0023`; chưa có quy tắc định dạng hoặc hồ sơ định danh xác nhận đây là lỗi | Data Science |
| 9 | CX1009 | Lỗi | Hợp lệ | ket_thuc_luc = 2026-12-22 09:05 nằm sau thời điểm trích dữ liệu, vi phạm quy tắc thời gian kết thúc. | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | gia_cuoc_vnd không thể là âm | Tài chính |

**Cặp chấm chéo là:** Hoàng Ngọc Hiệu
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** CX1008 khác nhau về lỗi hay nghi vấn, chốt nghi vấn vì chưa chắc ID tài xế này là sai
