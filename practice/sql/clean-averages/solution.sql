select 
  category, 
  count(rating) as rated_products,
  round(avg(rating), 1) as avg_rating
from products
group by category
having count(rating) >= 3
