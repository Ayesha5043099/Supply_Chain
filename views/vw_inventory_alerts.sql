-- View: Inventory Alerts
-- Purpose: Shows items that need attention (reorder, overstock, etc.)
-- This view pulls data from the inventory_status table

CREATE OR REPLACE VIEW supply_chain.gold.vw_inventory_alerts AS
SELECT
  id,                                     -- Item identifier
  item_id,                                -- Product item ID
  cat_id,                                 -- Category ID
  dept_id,                                -- Department ID
  assigned_supplier_id,                   -- Supplier assigned to this item
  ROUND(avg_daily_demand, 2) AS avg_daily_demand,  -- Average daily demand
  current_stock,                          -- Current inventory level
  ROUND(reorder_point, 0) AS reorder_point,        -- When to reorder (safety threshold)
  inventory_status,                       -- 'REORDER_NEEDED', 'OK', or 'OVERSTOCK'
  risk_flag AS supplier_risk              -- Supplier risk level
FROM supply_chain.gold.inventory_status;