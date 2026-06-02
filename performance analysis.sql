--Performance analysis

With Yearly_prodUct_sales AS(
select
YEAR(f.order_date) AS order_year,
p.prodUct_name,
SUM(f.sales_amoUnt) AS cUrrent_sales
from
gold.fact_sales f
left join gold.dim_prodUcts p
ON f.prodUct_key = p.prodUct_key
Where f.order_date IS NOT NULL
GroUp by
Year(f.order_date),
p.prodUct_name
)

SELECT
    order_year,
    product_name,
    current_sales,
    -- FIX 1: Fixed spelling to 'current_sales'
    AVG(current_sales) OVER (PARTITION BY product_name) AS avg_sales,
    
    -- FIX 1: Fixed spelling to 'current_sales'
    current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS diff_avg,
    
    -- FIX 1 & 2: Fixed spelling and added 'END AS sales_status'
    CASE 
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) > 0 THEN 'ABOVE Average'
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) < 0 THEN 'Below Average'
        ELSE 'AVG'
    END AS sales_status
FROM yearly_product_sales
ORDER BY product_name, order_year