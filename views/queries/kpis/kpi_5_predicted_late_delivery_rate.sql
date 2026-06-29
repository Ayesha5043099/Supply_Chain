-- KPI 5: Predicted Late Delivery Rate
-- Returns predicted percentage of late deliveries

SELECT CONCAT(predicted_late_delivery_pct, '%') AS value
FROM supply_chain.gold.vw_executive_kpis