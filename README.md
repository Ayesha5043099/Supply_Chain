# Supply Chain Analytics - Beginner's Guide

## 🎯 What Is This Project?

This is a **complete supply chain analytics system** for Databricks. It takes raw data about sales, suppliers, and orders, then:
- Predicts which items you'll need to reorder
- Identifies risky suppliers
- Forecasts demand using machine learning
- Creates reports and dashboards

## 📦 What's Inside?

```
Supply_chain_DAB/
├── src/                        # 7 Notebooks (the actual code)
│   ├── 0_setup.py             # Step 1: Sets up your database
│   ├── 1_bronze_ingestion.py  # Step 2: Loads raw data
│   ├── (Silver layer runs automatically via pipeline)
│   ├── 3_gold_demand_forecast.py  # Step 3: Predicts sales
│   ├── 4_gold_supplier_risk.py    # Step 4: Scores suppliers
│   ├── 5_gold_inventory.py        # Step 5: Checks inventory
│   ├── 6_gold_logistics.py        # Step 6: Predicts delays
│   └── 7_executive_summary.py     # Step 7: Creates summary
│
├── resources/                  # Configuration files
│   ├── jobs.yml               # Automated job (runs all 7 notebooks)
│   └── pipelines.yml          # Data cleaning pipeline
│
├── views/                      # 4 Database views (shortcuts for queries)
│   ├── vw_executive_kpis.sql
│   ├── vw_high_risk_suppliers.sql
│   ├── vw_inventory_alerts.sql
│   └── vw_forecast_accuracy.sql
│
├── queries/                    # 15 SQL queries for analysis
│   ├── data_quality/          # 9 analysis queries
│   └── kpis/                  # 6 dashboard KPI queries
│
└── dashboards/                 # Dashboard setup guide
    ├── supply_chain_dashboard_manifest.json
    └── README.md              # How to create the dashboard
```

## 🚀 Quick Start (3 Steps)

### Step 1: Deploy Everything to Databricks

Open your terminal and run these 3 commands:

```bash
# 1. Check if everything is correct
databricks bundle validate --target dev

# 2. Upload everything to Databricks
databricks bundle deploy --target dev

# 3. Run the job (processes all your data)
databricks bundle run supply_chain_daily_etl --target dev
```

**What happens:**
- Uploads all 7 notebooks to your workspace
- Creates 1 automated job
- Creates 1 data pipeline
- Runs everything and creates your tables

### Step 2: Create Database Views

Database views make your queries easier. Create them by:

1. Open **SQL Editor** in Databricks
2. Go to `views/` folder in this project
3. Copy each `.sql` file and run it in SQL Editor
   - vw_executive_kpis.sql
   - vw_high_risk_suppliers.sql
   - vw_inventory_alerts.sql
   - vw_forecast_accuracy.sql

**Or use this shortcut:** Run this in a Databricks notebook:

```python
view_files = ['vw_executive_kpis.sql', 'vw_high_risk_suppliers.sql', 
              'vw_inventory_alerts.sql', 'vw_forecast_accuracy.sql']

for view_file in view_files:
    with open(f'/Workspace/Users/YOUR_EMAIL@example.com/Supply_chain_DAB/views/{view_file}') as f:
        spark.sql(f.read())
    print(f"✓ Created {view_file}")
```

(Replace `YOUR_EMAIL@example.com` with your actual email)

### Step 3: Create Your Dashboard

Follow the guide in `dashboards/README.md` to:
1. Import the 15 SQL queries
2. Create a new dashboard
3. Add 15 widgets (6 KPIs + 9 charts)

**Detailed instructions are in:** `dashboards/README.md`

## 📊 What Data Gets Created?

After running the job, you'll have these tables:

### Bronze Tables (Raw Data)
- `supply_chain.bronze.calendar`
- `supply_chain.bronze.sales`
- `supply_chain.bronze.prices`
- `supply_chain.bronze.orders`

### Silver Tables (Cleaned Data)
- `supply_chain.silver.sales_enriched`
- `supply_chain.silver.supplier_orders`

### Gold Tables (Analytics Ready)
- `supply_chain.gold.demand_forecast` - Sales predictions
- `supply_chain.gold.supplier_risk_scores` - Supplier ratings
- `supply_chain.gold.inventory_status` - Stock levels
- `supply_chain.gold.logistics_predictions` - Delivery predictions
- `supply_chain.gold.executive_summary` - Key metrics

## 🎓 How It Works (Simple Explanation)

### The Data Flow

```
RAW DATA (Bronze)
  ↓
  → Notebook 1 loads data
  ↓
CLEANED DATA (Silver)
  ↓
  → Pipeline cleans and joins data
  ↓
ANALYTICS (Gold)
  ↓
  → Notebooks 3-7 run ML models and create insights
  ↓
DASHBOARD
  → Shows charts and KPIs
```

### What Each Notebook Does

1. **0_setup.py** - Creates your database and folders (run once)
2. **1_bronze_ingestion.py** - Loads raw CSV files into tables
3. **Silver Pipeline** - Cleans data (runs automatically)
4. **3_gold_demand_forecast.py** - Uses ML to predict sales
5. **4_gold_supplier_risk.py** - Scores suppliers as risky or safe
6. **5_gold_inventory.py** - Calculates reorder points
7. **6_gold_logistics.py** - Predicts delivery delays
8. **7_executive_summary.py** - Summarizes everything into KPIs

## ⚙️ Configuration (Optional)

You can change settings in `databricks.yml`:

- **catalog** - Database name (default: `supply_chain`)
- **user_email** - Your email for notifications
- **workspace.host** - Your Databricks workspace URL

## 🔄 Running Regularly (Automation)

To run this daily automatically:

1. Open `resources/jobs.yml`
2. Uncomment the schedule section:

```yaml
schedule:
  quartz_cron_expression: "0 0 2 * * ?"  # Runs at 2 AM daily
  timezone_id: "America/Los_Angeles"
```

3. Deploy again:
```bash
databricks bundle deploy --target prod
```

Now it runs automatically every day!

## 🆘 Troubleshooting

### Problem: "databricks: command not found"
**Solution:** Install Databricks CLI:
```bash
pip install databricks-cli
databricks configure
```

### Problem: "Table not found" errors
**Solution:** Run the job first - it creates all tables:
```bash
databricks bundle run supply_chain_daily_etl --target dev
```

### Problem: "Permission denied" errors
**Solution:** Ask your admin to give you permissions on the `supply_chain` catalog.

### Problem: Dashboard queries fail
**Solution:** Create the 4 views first (see Step 2 above).

### Problem: Views return no data
**Solution:** Your job hasn't created data yet. Run it once first.

## 📚 More Information

- **Queries:** See `queries/README.md` for all 15 SQL queries
- **Views:** See `views/README.md` for database view setup
- **Dashboard:** See `dashboards/README.md` for dashboard creation

## 🎯 What You Get

After setup, you'll have:

✅ **Automated daily pipeline** processing supply chain data  
✅ **ML predictions** for demand and supplier risk  
✅ **Dashboard** with 15 visualizations  
✅ **Reorder alerts** for inventory management  
✅ **Supplier risk scores** to avoid bad suppliers  

## 💡 Tips for Beginners

1. **Start with dev environment** - Test everything before going to production
2. **Run manually first** - Don't enable automation until you've tested
3. **Check the dashboards folder** - Clear step-by-step guide for creating visualizations
4. **Read the views README** - Simplest explanations of what each view does

## 📞 Need Help?

If something doesn't work:
1. Check the troubleshooting section above
2. Look at the README files in each subfolder
3. Contact your data engineering team

---

**This project is ready to use!** Just follow the 3 steps in Quick Start and you're done. 🚀