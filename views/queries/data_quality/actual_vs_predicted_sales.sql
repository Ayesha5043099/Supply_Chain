-- Actual vs Predicted Sales
-- Shows items with largest forecast errors

SELECT
    item_id,
    avg_actual_sales,
    avg_predicted_sales,
    avg_abs_error
FROM supply_chain.gold.vw_forecast_accuracy
ORDER BY avg_abs_error DESC
LIMIT 15