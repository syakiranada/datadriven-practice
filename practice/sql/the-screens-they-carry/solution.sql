select d.device_type, count(distinct(d.device_id)) as device_count
from users u
join user_sessions us on u.user_id = us.user_id
join devices d on d.device_id = us.device_id
where u.age_bucket = '25-34'
group by d.device_type
order by device_count desc
