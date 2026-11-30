select product_name, price
from products
where category like "electronics" and in_stock is 1
order by price desc limit 5
