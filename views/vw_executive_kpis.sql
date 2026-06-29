-- View: Executive KPIs
-- Purpose: Creates a simple view with all the key performance indicators for the dashboard
-- This view pulls data from the executive_summary table created by the pipeline

CREATE OR REPLACE VIEW supply_chain.gold.vw_executive_kpis AS
SELECT
  high_risk_suppliers,                    -- Count of suppliers flagged as high risk
  ROUND(high_risk_suppliers * 100.0 / total_suppliers, 1) AS high_risk_supplier_pct,  -- Percentage of high risk suppliers
  items_needing_reorder,                  -- Count of items below reorder point
  ROUND(items_needing_reorder * 100.0 / total_skus, 1) AS reorder_needed_pct,  -- Percentage needing reorder
  ROUND(predicted_late_delivery_rate * 100, 1) AS predicted_late_delivery_pct,  -- Late delivery rate as percentage
  avg_supplier_reliability_score,         -- Average reliability score
  avg_forecast_error                      -- Average forecast error
FROM supply_chain.gold.executive_summary;