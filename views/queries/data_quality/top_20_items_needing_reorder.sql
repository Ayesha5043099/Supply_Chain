-- Top 20 Items Needing Reorder
-- Shows items with highest demand that need restocking

SELECT
    item_id,
    cat_id,
    dept_id,
    assigned_supplier_id,
    ROUND(avg_daily_demand, 2) AS avg_daily_demand,
    current_stock,
    ROUND(reorder_point, 0) AS reorder_point,
    supplier_risk,
    inventory_status
FROM supply_chain.gold.vw_inventory_alerts
WHERE inventory_status = 'REORDER_NEEDED'
ORDER BY avg_daily_demand DESC
LIMIT 20