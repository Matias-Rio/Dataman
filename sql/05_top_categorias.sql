SELECT 
    t.product_category_name_english AS categoria,
    COUNT(DISTINCT i.order_id) AS pedidos,
    ROUND(SUM(i.price), 2) AS ventas,
    ROUND(SUM(i.price) / COUNT(DISTINCT i.order_id), 2) AS ventas_por_pedido
FROM olist_order_items_dataset i
JOIN olist_products_dataset p
    ON i.product_id = p.product_id
JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY categoria
ORDER BY ventas DESC
LIMIT 10;