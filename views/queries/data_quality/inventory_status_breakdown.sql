-- Inventory Status Breakdown
-- Shows distribution of inventory statuses across all items

SELECT
    inventory_status,
    COUNT(*) AS item_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM supply_chain.gold.inventory_status
GROUP BY inventory_status