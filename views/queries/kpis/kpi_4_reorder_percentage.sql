-- KPI 4: Reorder Percentage
-- Returns percentage of items needing reorder

SELECT CONCAT(reorder_needed_pct, '%') AS value
FROM supply_chain.gold.vw_executive_kpis