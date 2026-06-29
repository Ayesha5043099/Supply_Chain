-- View: Forecast Accuracy
-- Purpose: Shows how accurate the ML predictions are for each item
-- This view aggregates data from the demand_forecast table

CREATE OR REPLACE VIEW supply_chain.gold.vw_forecast_accuracy AS
SELECT
  item_id,                                -- Product item ID
  dept_id,                                -- Department ID
  ROUND(AVG(actual_sales), 2) AS avg_actual_sales,          -- Average actual sales
  ROUND(AVG(predicted_sales), 2) AS avg_predicted_sales,    -- Average predicted sales
  ROUND(AVG(ABS(actual_sales - predicted_sales)), 2) AS avg_abs_error,  -- Average error
  COUNT(DISTINCT date) AS days_forecasted                   -- Number of days forecasted
FROM supply_chain.gold.demand_forecast
GROUP BY item_id, dept_id;