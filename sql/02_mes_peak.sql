WITH pedidos_mes AS (
    SELECT 
        STRFTIME('%Y-%m', order_purchase_timestamp) AS mes,
        COUNT(*) AS total_pedidos
    FROM olist_orders_dataset
    GROUP BY mes
)
SELECT mes, total_pedidos
FROM pedidos_mes
ORDER BY total_pedidos DESC
LIMIT 5;