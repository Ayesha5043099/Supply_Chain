-- Delivery Risk Distribution
-- Shows distribution of delivery statuses

SELECT
    delivery_status,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM supply_chain.silver.supplier_orders
GROUP BY delivery_status
ORDER BY order_count DESC