select 
  date_trunc('month', impression_time) as revenue_month, 
  sum(revenue) as total_revenue,
  max(revenue) as max_revenue,
  avg(revenue) as avg_revenue
from ad_impressions
where lower(ad_campaign) like '%retarget%'
group by date_trunc('month', impression_time)
order by total_revenue desc limit 1
