-- Supplier Reliability Distribution
-- Shows all suppliers ordered by reliability score

SELECT
    supplier_id,
    reliability_score,
    late_delivery_pct,
    cancellation_pct,
    total_orders,
    risk_flag
FROM supply_chain.gold.vw_high_risk_suppliers
ORDER BY reliability_score ASC