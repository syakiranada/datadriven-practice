select 
  date(session_start) as day,
  count(distinct user_id) as dau
from user_sessions
group by day
having user_id >= 11
order by day
