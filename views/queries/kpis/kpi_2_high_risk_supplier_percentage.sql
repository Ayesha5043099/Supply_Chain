-- KPI 2: High Risk Supplier Percentage
-- Returns percentage of suppliers flagged as high risk

SELECT CONCAT(high_risk_supplier_pct, '%') AS value, 'of Suppliers are High Risk' AS label
FROM supply_chain.gold.vw_executive_kpis