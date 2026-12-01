select 
  u.user_id, 
  count(distinct(p.category)) as category_count
from users u
join transactions t on u.user_id = t.user_id
join products p on t.product_id = p.product_id
where t.total_amount <= 500
group by u.user_id
having category_count > 1
order by category_count desc
