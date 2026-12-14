select svc_name, lower(severity) as severity, count(svc_name) as alert_count
from alert_events
group by svc_name, lower(severity)
order by alert_count desc
