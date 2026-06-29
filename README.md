# SupplyIQ — Supply Chain Intelligence Platform

An end-to-end Data Engineering and Machine Learning project built on Databricks, implementing a Bronze to Silver to Gold lakehouse architecture using two real-world supply chain datasets to solve four simultaneous business problems.

---

## Project Overview

This project demonstrates a complete data engineering pipeline that ingests, cleans, transforms, and analyzes supply chain data from Walmart sales records and global order data. The pipeline follows the Medallion Architecture pattern, trains three machine learning models, and delivers business insights through SQL views and an AI/BI Dashboard. The entire pipeline runs automatically on a daily schedule via Databricks Workflows.

---

## Architecture

```
Kaggle Datasets (2 sources)
          |
          v
   +-------------+
   |   BRONZE    |  Raw ingestion via Auto Loader (streaming)
   |  Delta Lake |  Data stored as-is with ingestion timestamp
   +-------------+
          |
          v
   +-------------+
   |   SILVER    |  Delta Live Tables — cleaned, typed, joined data
   |  Delta Lake |  + data quality rules + PII removal
   +-------------+
          |
          v
   +-------------+
   |    GOLD     |  ML model outputs + business logic tables
   |  Delta Lake |  Demand forecast, supplier risk, inventory, logistics
   +-------------+
          |
          v
   +-------------+
   |  DASHBOARD  |  Databricks AI/BI — 11 charts and KPI tiles
   +-------------+
          |
          v
   +-------------+
   |  WORKFLOW   |  Databricks Workflows — automated daily pipeline
   +-------------+
```

---

## Datasets

**Dataset 1 — M5 Forecasting Competition (Walmart Sales Data)**
Source: https://www.kaggle.com/competitions/m5-forecasting-accuracy

Coverage: 3,049 products across 10 Walmart stores over 5 years
Format: CSV
Used for: Demand forecasting (Phase 1) and Inventory Optimization (Phase 3)

| File | Rows | Description |
|---|---|---|
| sales_train_evaluation.csv | 30,490 | Daily unit sales per item per store in wide format |
| calendar.csv | 1,969 | Date mapping with holidays, events, and SNAP flags |
| sell_prices.csv | 6,841,121 | Weekly sell price per item per store |

**Dataset 2 — DataCo Smart Supply Chain Dataset**
Source: https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis

Coverage: 180,519 global retail orders
Format: CSV
Used for: Supplier Risk Scoring (Phase 2), Inventory Optimization (Phase 3), Logistics Prediction (Phase 4)

| File | Rows | Description |
|---|---|---|
| DataCoSupplyChainDataset.csv | 180,519 | Orders with supplier, shipping, delivery, and fraud data |

---

## Tech Stack

| Layer | Technology |
|---|---|
| Platform | Databricks Free Edition |
| Storage | Unity Catalog Volumes + Delta Lake |
| Streaming Ingestion | Databricks Auto Loader |
| Declarative Transformation | Delta Live Tables (DLT) |
| Demand Forecasting | LightGBM |
| Supplier Risk Classification | XGBoost |
| Logistics Delay Classification | Scikit-learn Random Forest |
| Model Tracking and Registry | MLflow + Unity Catalog Model Registry |
| Pipeline Orchestration | Databricks Workflows |
| Visualization | Databricks AI/BI Dashboard |
| Query Layer | Databricks SQL Editor |
| Deployment | Databricks Asset Bundles |
| Languages | Python (PySpark + Pandas) and SQL |
| Source Control | GitHub |

---

## Project Structure

```
Supply_chain_DAB/
|
|-- src/
|   |-- 0_setup.py                    # Catalog, schema, and volume path configuration
|   |-- 1_bronze_ingestion.py         # Auto Loader streaming ingestion to Delta tables
|   |-- 3_gold_demand_forecast.py     # LightGBM training and demand forecast output
|   |-- 4_gold_supplier_risk.py       # XGBoost training and supplier risk scoring
|   |-- 5_gold_inventory.py           # Reorder point and inventory status calculation
|   |-- 6_gold_logistics.py           # Random Forest training and delivery predictions
|   |-- 7_executive_summary.py        # KPI aggregation across all Gold tables
|
|-- resources/
|   |-- jobs.yml                      # Databricks Workflow job configuration
|   |-- pipelines.yml                 # Silver DLT pipeline configuration
|
|-- views/
|   |-- vw_executive_kpis.sql         # CEO-level KPI view with percentage columns
|   |-- vw_high_risk_suppliers.sql    # Filtered view of HIGH_RISK suppliers only
|   |-- vw_inventory_alerts.sql       # Items needing reorder or flagged as overstock
|   |-- vw_forecast_accuracy.sql      # Model accuracy per item and department
|
|-- queries/
|   |-- data_quality/                 # 9 data validation and profiling queries
|   |-- kpis/                         # 6 queries powering dashboard KPI cards
|
|-- dashboards/
|   |-- supply_chain_dashboard_manifest.json
|   |-- README.md                     # Dashboard recreation instructions
|
|-- databricks.yml                    # Databricks Asset Bundle main configuration
|-- .gitignore
|-- README.md
```

---

## Lakehouse Tables

### Bronze Layer — `supply_chain.bronze`

| Table | Description |
|---|---|
| bronze.m5_sales | Raw M5 sales data in wide format with ingestion timestamp |
| bronze.m5_calendar | Raw calendar with events and SNAP flags |
| bronze.m5_sell_prices | Raw weekly pricing per item per store |
| bronze.dataco_orders | Raw DataCo orders with cleaned column names |

### Silver Layer — `supply_chain.silver`

| Table | Description |
|---|---|
| silver.m5_sales_long | M5 sales melted from wide to long format (one row per item per day) |
| silver.sales_enriched | sales_long joined with calendar and sell_prices |
| silver.supplier_orders | DataCo orders cleaned, typed, deduplicated, PII removed |
| silver.delivery_events | Logistics-focused subset for Phase 4 |

**Transformations applied:**
- M5 sales melted from 1,969 day columns into long format using Spark stack expression
- DataCo PII columns removed: customer email, password, first name, last name, street
- All string columns cast to correct types: integers, doubles, and timestamps
- Deduplication on order ID
- Data quality rule: rows with null order ID are dropped via DLT expect_or_drop
- Column names sanitized: spaces and special characters replaced with underscores

### Gold Layer — `supply_chain.gold`

| Table | Description |
|---|---|
| gold.demand_forecast | LightGBM predictions vs actual sales per item per day |
| gold.supplier_risk_scores | Reliability score and risk flag per supplier |
| gold.late_delivery_predictions | XGBoost order-level late delivery probability |
| gold.inventory_status | Reorder point, safety stock, and status per item |
| gold.logistics_predictions | Random Forest delivery delay predictions |
| gold.executive_summary | Single-row KPI summary across all four phases |

---

## Machine Learning Models

### LightGBM — Demand Forecasting

| Detail | Value |
|---|---|
| Target | Daily unit sales (regression) |
| Features | Lag 7, Lag 28, Rolling mean 7, Rolling mean 28, day of week, month, year, sell price, SNAP flag, holiday flag, item ID, department ID, category ID |
| Training rows | 2,143,447 |
| Test set | Last 28 days (time-based split) |
| RMSE | 2.022 |
| MAE | 1.080 |

### XGBoost — Supplier Late Delivery Risk

| Detail | Value |
|---|---|
| Target | Will this order be late? (binary classification) |
| Features | Category ID, department ID, shipping mode, order region, country, market, item quantity, scheduled shipment days |
| Training rows | 52,601 |
| Accuracy | 68.5% |
| AUC | 0.723 |
| Late delivery precision | 0.80 |

### Random Forest — Logistics Delay Prediction

| Detail | Value |
|---|---|
| Target | Will this delivery be late? (binary classification) |
| Features | All XGBoost features plus supplier reliability score, one-hot encoded categoricals (195 total features) |
| Training rows | 52,601 |
| Accuracy | 68.9% |
| AUC | 0.729 |

All three models are logged in MLflow with parameters, metrics, and signatures, and registered in the Unity Catalog Model Registry under supply_chain.gold.

---

## SQL Views and Dashboard

Four SQL views are built on top of Gold tables to power the dashboard and simplify analysis.

| View | Purpose |
|---|---|
| vw_executive_kpis | Adds percentage columns to executive summary for KPI tiles |
| vw_high_risk_suppliers | Shows only HIGH_RISK suppliers with formatted rate columns |
| vw_inventory_alerts | Shows only items needing reorder or flagged as overstock |
| vw_forecast_accuracy | Aggregates forecast accuracy by department |

The AI/BI Dashboard contains 11 visualizations including KPI counter tiles, horizontal bar charts, pie chart, scatter plot, stacked bar chart, grouped bar chart, and data tables.

---

## Workflow Orchestration

The pipeline runs as a Databricks Workflow with 8 tasks. Independent tasks run in parallel.

```
setup
  |
  v
bronze_ingestion
  |
  v
silver_pipeline
  |           |
  v           v
demand_    supplier_
forecast    risk
  |           |    |
  v           v    v
inventory   logistics
  |               |
  +------+---------+
         |
         v
   executive_summary
```

Total pipeline duration on Serverless compute: approximately 6 minutes.

---

## Key Results

| Metric | Value |
|---|---|
| Total items demand forecasted | 3,049 products |
| Average daily forecast error (MAE) | 1.08 units |
| Suppliers analyzed | 51 |
| High-risk suppliers identified | 10 of 51 (19.6%) |
| Average supplier reliability score | 69.7 out of 100 |
| Items flagged for reorder | 1,266 of 3,049 (41.5%) |
| Overstocked items | 600 of 3,049 (19.7%) |
| Predicted late delivery rate | 39.9% |
| Total records processed | approximately 66 million rows |
| End-to-end pipeline duration | 6 minutes |

---

## How to Run

### Prerequisites
- Databricks account (Free Edition works)
- Kaggle account to download datasets

### Steps

1. Download both datasets from Kaggle and extract the CSV files

2. In Databricks, create a Unity Catalog Volume named `supply_chain` under catalog `supply_chain` and schema `default`. Inside the volume create two directories: `m5-forecasting-accuracy` and `dataco_raw`. Upload respective CSV files to each directory.

3. Clone this repository into your Databricks workspace via Git integration or deploy using Databricks Asset Bundles:
```bash
databricks configure --host <your-workspace-url>
databricks bundle deploy --target dev
```

4. Create the Silver DLT Pipeline once manually in the Databricks UI by going to Jobs and Pipelines, clicking Create, then ETL Pipeline, pointing the source to the Silver transformation file, setting catalog to `supply_chain` and schema to `silver`, and clicking Start.

5. Run notebooks in order or trigger the full workflow:
```bash
databricks bundle run supply_chain_daily_pipeline
```

6. Open Databricks SQL Editor, run the four view files from the views folder, then open the Dashboard to view results.

---

## Author

GitHub: https://github.com/Ayesha5043099
