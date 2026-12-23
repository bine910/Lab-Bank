# asis_dwh — mô phỏng DWH hiện trạng

Mục đích: dựng lại tối thiểu cách DWH hiện tại vận hành để hiểu input trước khi thiết kế cái mới.

Đặc điểm cần mô phỏng:
- Bốn tầng: `SRC` (chép nguyên nguồn) → `STAGE` (làm sạch, ghép) → `STG` (khuôn vendor) → Mart (`DIM_` / `FCT_`).
- Fact số dư là **periodic snapshot**: grain 1 tài khoản × 1 ngày nghiệp vụ (`fic_mis_date`).
- Pipeline chạy **một ngày mỗi lần**, nạp theo kiểu **delete-reload** để chạy lại không trùng.

Chạy trên PostgreSQL, schema `labbank_asis`. File trong `sql/` chạy theo thứ tự số.
