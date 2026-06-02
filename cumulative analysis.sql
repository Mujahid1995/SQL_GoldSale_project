--CUmUlative ANalysis

SELECT
    DATETRUNC(year, order_date) AS order_year,
    SUM(sales_amount) AS Total_Sales,
    SUM(SUM(sales_amount)) OVER (ORDER BY DATETRUNC(year, order_date) ASC) AS Running_Total_Sales,
    AVG(AVG(price)) OVER (ORDER BY DATETRUNC(year, order_date) ASC) AS Average_moving_price
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(year, order_date)
ORDER BY order_year ASC;