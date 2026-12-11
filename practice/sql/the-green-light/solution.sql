select distinct trim(lower(svc_name)) as service
from deploy_logs
where lower(status) = "in_progress" or 
(lower(status) = "success" and  dur_secs is null)
order by service
