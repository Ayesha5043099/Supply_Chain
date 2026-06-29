-- Reorder Needed by Category
-- Breaks down inventory status by product category

SELECT
    cat_id,
    inventory_status,
    COUNT(*) AS item_count
FROM supply_chain.gold.vw_inventory_alerts
GROUP BY cat_id, inventory_status
ORDER BY item_count DESC