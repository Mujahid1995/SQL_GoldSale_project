--PART OF whole analysis

with category_sales AS (
select
category,
SUM(sales_amoUnt) total_sales
from gold.fact_sales f
left join gold.dim_prodUcts p
On p.prodUct_key = f.prodUct_key
GroUp BY category
)

select
category,
total_sales,
SUm(total_sales) OVER () overall_sales,
CONCAT(ROUND((CAST(total_sales AS Float)/ SUm (total_sales) OVER ())*100,2),'%') AS 'percentage_of_total'
from category_sales
ORDER BY total_sales DESC