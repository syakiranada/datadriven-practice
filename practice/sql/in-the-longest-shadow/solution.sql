select 
  *,
  cast(duration_seconds as decimal(10,0)) as duration_decimal,
  cast(
        max(duration_seconds) over() - duration_seconds
        as decimal(10, 1)
    ) AS diff_from_longest
from content_items
