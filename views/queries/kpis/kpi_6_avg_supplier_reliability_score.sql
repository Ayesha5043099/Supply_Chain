-- KPI 6: Average Supplier Reliability Score
-- Returns average reliability score across all suppliers

SELECT ROUND(avg_supplier_reliability_score, 1) AS value
FROM supply_chain.gold.vw_executive_kpis