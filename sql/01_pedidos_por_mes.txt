SELECT COUNT(*) FROM olist_orders_dataset;
SELECT 
    STRFTIME('%Y-%m', order_purchase_timestamp) AS mes,
    COUNT(*) AS total_pedidos
FROM olist_orders_dataset
GROUP BY mes
ORDER BY mes;