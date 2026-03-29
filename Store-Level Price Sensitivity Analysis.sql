SELECT 
    e.store_id, 
    e.fuel, 
    s.weekly_sales 
FROM economy e 
LEFT JOIN sales s 
    ON e.sales_id = s.sales_id  
WHERE e.fuel <= 3 and e.store_id = 1
order by e.fuel desc

LIMIT 15;
