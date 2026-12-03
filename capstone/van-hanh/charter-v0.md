# Charter quản trị dữ liệu CaseCo · v0 · Bài làm cá nhân

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- **Owner chương trình chất lượng dữ liệu (chức danh):** Trưởng khối Vận hành (đề xuất điều phối chương trình, cần phê duyệt).
- **CDE trọng yếu và số quy tắc:** `chuyen_di.gia_cuoc_vnd` có 3 quy tắc DQ-R01, R02, R12; `chuyen_di.trang_thai` có 2 quy tắc R03, R04; `chuyen_di.tai_xe_id` có 2 quy tắc R05, R06. Ngoài ra `chuyen_di.chuyen_id` có R07, `chuyen_di.kenh` có R08, `chuyen_di.ghi_nhan_luc` có R09, `thanh_toan.don_vi` có R10, `thanh_toan.so_tien` có R11 và `chuyen_di.ket_thuc_luc` có R13.
- **Mức sự cố 1/2/3 và SLA khoanh vùng:** Đề xuất 1 giờ, 4 giờ và 24 giờ tương ứng theo `capstone/chat-luong/sla.csv`; đây là mốc nội bộ của bản nháp Skill 3, **khác** mức ví dụ 1/3/10 ngày làm việc trên slide giảng viên, cần chốt một hệ SLA trước khi dùng chính thức.
- **Quy tắc chặn và cảnh báo:** DQ-R10 chặn dữ liệu đơn vị tiền khác VND trước tổng hợp, DQ-R02/R03/R07 cách ly bản ghi không hợp lệ hoặc trùng; các quy tắc còn lại cảnh báo và tạo sự cố vì cần đối chiếu nghiệp vụ hoặc tránh chặn nhầm chuyến miễn phí `FREE100`.
- **Lineage và thay đổi nguồn nguy hiểm:** `capstone/chat-luong/lineage-cot.md` chỉ rõ `so_tien` đi qua `stg_thanh_toan` rồi vào `SUM()` của `doanh_thu_theo_kenh`, trong khi `don_vi` không được kiểm soát; đổi VND sang nghìn VND là rủi ro cao nhất của pipeline doanh thu.
- **Hợp đồng với bên cung cấp:** `capstone/chat-luong/hop-dong-chat-luong.md` đề xuất báo trước ít nhất 7 ngày khi thay đổi kiểu hoặc đơn vị; hai Owner nghiệp vụ liên quan xác nhận và Custodian triển khai.
- **Chi phí 1-10-100 (ví dụ giả định):** Chặn giao dịch sai đơn vị ngay nguồn tốn 1 giờ công; khi vào kho phải đối soát và chạy lại báo cáo tốn khoảng 10 giờ; nếu báo cáo sai dẫn đến phân bổ ngân sách sai, chi phí xử lý và điều chỉnh ước tương đương 100 giờ công. Đây là ví dụ tỷ lệ chi phí, không phải số đo thực tế.
- **Duyệt nháp AI:** ChatGPT hỗ trợ dự thảo quy tắc và phân tích, `caseco-dq-rule` kiểm đủ bảy trường/Owner, `caseco-dq-incident` đòi bằng chứng cho 5 Whys; người làm bài tự rà SQL, chạy `labkit`, Owner nghiệp vụ duyệt ngưỡng, nguyên nhân gốc và việc đóng sự cố. Không dùng kết quả AI làm quyết định phê duyệt tự động.
- **Nhịp rà soát:** Data Steward kiểm số liệu quy tắc hằng ngày, tổng hợp theo tuần cho Owner; rà ngưỡng và ngoại lệ mỗi tháng hoặc khi pipeline/đơn vị/kênh thay đổi, ghi lại lịch sử phê duyệt.

> Thay dòng "Điền ở Ngày 4." bằng các ý dưới đây, mỗi ý một gạch đầu dòng, không để lại "…":
>
> - Owner chương trình chất lượng dữ liệu (chức danh): <một chức danh, không phải đơn vị hay Data Engineering>
> - CDE trọng yếu và số quy tắc của mỗi CDE: <từ capstone/chat-luong/quy-tac-cde.md>
> - Mức sự cố 1/2/3 và SLA khoanh vùng: <từ capstone/chat-luong/sla.csv>
> - Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: <...>
> - Lineage cột và thay đổi nguồn nguy hiểm nhất: <link capstone/chat-luong/lineage-cot.md>
> - Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: <...>
> - Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): <một ví dụ của CaseCo>
> - Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): <...>
> - Nhịp rà quy tắc và ngưỡng: <...>

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
