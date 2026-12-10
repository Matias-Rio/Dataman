SELECT 
    c.customer_state AS estado,
    COUNT(DISTINCT o.order_id) AS pedidos,
    ROUND(SUM(i.price), 2) AS ventas,
    ROUND(SUM(i.price) / COUNT(DISTINCT o.order_id), 2) AS ticket_promedio
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY estado
ORDER BY ventas DESC
LIMIT 10;