select u.user_id, u.username, sum(t.total_amount) as lifetime_spend
from users u
join transactions t on u.user_id = t.user_id
group by t.user_id
order by lifetime_spend desc
limit 10
