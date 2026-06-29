-- High Risk Supplier Order Volume
-- Shows order volumes for suppliers sorted by total orders

SELECT
    supplier_id,
    total_orders,
    ROUND(late_delivery_pct, 1) AS late_delivery_pct,
    reliability_score
FROM supply_chain.gold.vw_high_risk_suppliers
ORDER BY total_orders DESC