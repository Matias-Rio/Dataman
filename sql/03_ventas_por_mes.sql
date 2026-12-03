SELECT 
    STRFTIME('%Y-%m', o.order_purchase_timestamp) AS mes,
    COUNT(DISTINCT o.order_id) AS pedidos_entregados,
    ROUND(SUM(i.price), 2) AS ventas
FROM olist_orders_dataset o
JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY mes
ORDER BY ventas DESC