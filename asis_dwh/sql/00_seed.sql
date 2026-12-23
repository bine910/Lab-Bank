-- Dữ liệu mẫu tối thiểu: tình huống file ngày 16/12 bị gửi lại
-- Lần nạp 1 (file lỗi) có TK 999; file sửa không còn TK 999, TK 001 đổi số dư.
CREATE SCHEMA IF NOT EXISTS labbank_asis;
SET search_path = labbank_asis;
DROP TABLE IF EXISTS stg_casa, fct_deposits;

CREATE TABLE stg_casa (
  fic_mis_date date,
  account_no   text,
  branch_code  text,
  eop_balance  numeric
);

CREATE TABLE fct_deposits (
  fic_mis_date date,
  account_no   text,
  branch_code  text,
  eop_balance  numeric,
  PRIMARY KEY (fic_mis_date, account_no)
);

-- Kết quả lần nạp 1 (file lỗi) + 1 dòng của ngày 15/12
INSERT INTO fct_deposits VALUES
  ('2026-12-15','001','HN01', 90),
  ('2026-12-16','001','HN01',100),
  ('2026-12-16','002','HN01',200),
  ('2026-12-16','999','HN01',999);

-- File sửa ngày 16/12
INSERT INTO stg_casa VALUES
  ('2026-12-16','001','HN01',110),
  ('2026-12-16','002','HN01',200);
