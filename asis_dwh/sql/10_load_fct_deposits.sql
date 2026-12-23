SET search_path = labbank_asis;
insert into fct_deposits
select fic_mis_date, account_no, branch_code, eop_balance
from stg_casa
where fic_mis_date = '2026-12-16'
on conflict (fic_mis_date, account_no) do update
set eop_balance = excluded.eop_balance,
branch_code = excluded.branch_code;