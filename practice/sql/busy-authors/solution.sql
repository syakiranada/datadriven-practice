select 
  lower(trim(author)) as author, 
  count(commit_id) as commit_count, 
  count(distinct(repo_name)) as repo_count
from repo_commits
where message is not null
group by lower(trim(author))
having commit_count >= 24
