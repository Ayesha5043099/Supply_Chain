-- Late Delivery Rate vs Cancellation Rate
-- Compares supplier reliability metrics

SELECT
    supplier_id,
    late_delivery_pct,
    cancellation_pct,
    total_orders,
    reliability_score,
    risk_flag
FROM supply_chain.gold.vw_high_risk_suppliers