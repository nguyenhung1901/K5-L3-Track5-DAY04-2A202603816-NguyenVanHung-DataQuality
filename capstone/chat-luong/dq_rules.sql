-- Quy tắc chất lượng chạy được · CaseCo · Bài làm cá nhân
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--
-- Viết quy tắc của nhóm từ dưới dòng này. Xóa chữ "VIẾT TIẾP" khi bắt đầu.
-- Các quy tắc thực hành (ngưỡng đề xuất, chờ Owner phê duyệt).
-- Một SELECT/CTE trả về một số dòng vi phạm cho mỗi thẻ.

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd < 0;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND dat_luc IS NOT NULL AND ket_thuc_luc IS NOT NULL AND ket_thuc_luc < dat_luc;

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Nhất quán | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di AS c WHERE c.chuyen_id IS NOT NULL AND c.tai_xe_id IS NOT NULL AND EXISTS (SELECT 1 FROM chuyen_di AS d WHERE d.chuyen_id = c.chuyen_id AND d.tai_xe_id IS NOT NULL AND TRIM(d.tai_xe_id) <> TRIM(c.tai_xe_id));

-- DQ-R07 | Duy nhất | chuyen_di.chuyen_id
SELECT COALESCE(SUM(so_ban_ghi - 1), 0) FROM (SELECT COUNT(*) AS so_ban_ghi FROM chuyen_di WHERE chuyen_id IS NOT NULL GROUP BY chuyen_id HAVING COUNT(*) > 1);

-- DQ-R08 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*) FROM chuyen_di WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R09 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND ket_thuc_luc IS NOT NULL AND ghi_nhan_luc IS NOT NULL AND (julianday(ghi_nhan_luc) - julianday(ket_thuc_luc)) * 24 > 2;

-- DQ-R10 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*) FROM thanh_toan WHERE trang_thai = 'thanh_cong' AND (don_vi IS NULL OR TRIM(don_vi) <> 'VND');

-- DQ-R11 | Nhất quán | thanh_toan.so_tien
SELECT COUNT(*) FROM thanh_toan AS t JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id WHERE t.trang_thai = 'thanh_cong' AND c.trang_thai = 'hoan_thanh' AND t.don_vi = 'VND' AND t.so_tien IS NOT NULL AND c.gia_cuoc_vnd IS NOT NULL AND (c.ma_khuyen_mai IS NULL OR TRIM(c.ma_khuyen_mai) = '') AND ABS(t.so_tien - c.gia_cuoc_vnd) > 1000;

-- DQ-R12 | Chính xác | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di AS c JOIN thanh_toan AS t ON t.chuyen_id = c.chuyen_id WHERE c.trang_thai = 'hoan_thanh' AND t.trang_thai = 'thanh_cong' AND c.gia_cuoc_vnd > 0 AND t.so_tien > 0 AND t.don_vi = 'nghin_VND' AND c.gia_cuoc_vnd = t.so_tien AND (c.ma_khuyen_mai IS NULL OR TRIM(c.ma_khuyen_mai) = '');

-- DQ-R13 | Hợp lệ | chuyen_di.ket_thuc_luc
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND ket_thuc_luc IS NOT NULL AND ket_thuc_luc > :ngay_trich;
