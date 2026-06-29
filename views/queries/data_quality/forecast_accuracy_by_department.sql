-- Forecast Accuracy by Department
-- Aggregates demand forecast accuracy metrics by department

SELECT
    dept_id,
    ROUND(AVG(avg_actual_sales), 2) AS avg_actual,
    ROUND(AVG(avg_predicted_sales), 2) AS avg_predicted,
    ROUND(AVG(avg_abs_error), 2) AS avg_error,
    SUM(days_forecasted) AS total_days
FROM supply_chain.gold.vw_forecast_accuracy
GROUP BY dept_id
ORDER BY avg_error DESC