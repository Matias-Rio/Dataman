WITH ventas_estado AS (
    SELECT 
        c.customer_state AS estado,
        ROUND(SUM(i.price), 2) AS ventas
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY estado
)
SELECT 
    estado,
    ventas,
    ROUND(ventas * 100.0 / SUM(ventas) OVER (), 1) AS pct_del_total
FROM ventas_estado
ORDER BY ventas DESC
LIMIT 10;