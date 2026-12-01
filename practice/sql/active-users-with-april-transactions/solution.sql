select count(distinct(t.user_id)) as active_users_with_transactions
from transactions t
join users u on t.user_id = u.user_id
where u.account_status = "active" and t.transaction_date like "2026-04%"
