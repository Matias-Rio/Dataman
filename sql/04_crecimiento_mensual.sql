WITH ventas_mes AS (
    SELECT 
        STRFTIME('%Y-%m', o.order_purchase_timestamp) AS mes,
        ROUND(SUM(i.price), 2) AS ventas
    FROM olist_orders_dataset o
    JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY mes
)
SELECT 
    mes,
    ventas,
    LAG(ventas) OVER (ORDER BY mes) AS ventas_mes_anterior,
    ROUND((ventas - LAG(ventas) OVER (ORDER BY mes)) * 100.0 
          / LAG(ventas) OVER (ORDER BY mes), 1) AS crecimiento_pct
FROM ventas_mes
ORDER BY mes;