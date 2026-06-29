-- View: High Risk Suppliers
-- Purpose: Shows all suppliers with their risk metrics and performance scores
-- This view pulls data from the supplier_risk_scores table

CREATE OR REPLACE VIEW supply_chain.gold.vw_high_risk_suppliers AS
SELECT
  supplier_id,                            -- Supplier identifier (category_department)
  total_orders,                           -- Total number of orders
  ROUND(late_delivery_rate, 1) AS late_delivery_pct,        -- Late delivery percentage
  ROUND(cancellation_rate, 1) AS cancellation_pct,          -- Order cancellation percentage
  ROUND(reliability_score, 2) AS reliability_score,         -- Overall reliability score (0-100)
  risk_flag                               -- 'HIGH_RISK' or 'OK'
FROM supply_chain.gold.supplier_risk_scores;