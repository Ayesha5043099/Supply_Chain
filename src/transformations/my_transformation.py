# Databricks notebook source
# DBTITLE 1,Silver Layer Transformations
# Silver Layer Transformations - Spark Declarative Pipeline
# This notebook contains the data quality and transformation logic for the silver layer

import dlt
from pyspark.sql import functions as F

CATALOG = "supply_chain"
BRONZE_SCHEMA = "bronze"
SILVER_SCHEMA = "silver"

# COMMAND ----------

# DBTITLE 1,Sales Enriched Table
@dlt.table(
    name="sales_enriched",
    comment="Enriched sales data with calendar and price information"
)
@dlt.expect_or_drop("valid_sales_qty", "sales_qty >= 0")
def sales_enriched():
    """
    Join M5 sales with calendar and pricing data to create enriched sales table.
    """
    # Read bronze tables
    sales = spark.table(f"{CATALOG}.{BRONZE_SCHEMA}.m5_sales")
    calendar = spark.table(f"{CATALOG}.{BRONZE_SCHEMA}.m5_calendar")
    prices = spark.table(f"{CATALOG}.{BRONZE_SCHEMA}.m5_sell_prices")
    
    # Unpivot sales data from wide to long format
    # M5 sales data has columns d_1, d_2, ..., d_1941 representing daily sales
    id_cols = ["id", "item_id", "dept_id", "cat_id", "store_id", "state_id"]
    
    # Get all day columns (d_1, d_2, etc.)
    day_cols = [c for c in sales.columns if c.startswith("d_") and c not in id_cols]
    
    # Unpivot using stack
    unpivoted = sales.selectExpr(
        *id_cols,
        f"stack({len(day_cols)}, {', '.join([f"'{c}', {c}" for c in day_cols])}) as (d, sales_qty)"
    )
    
    # Join with calendar to get date information
    with_calendar = unpivoted.join(
        calendar.select("d", "date", "wm_yr_wk", "weekday", "wday", "month", "year", 
                       "event_name_1", "event_type_1", "snap_CA", "snap_TX", "snap_WI"),
        on="d",
        how="inner"
    )
    
    # Join with prices
    enriched = with_calendar.join(
        prices.select("store_id", "item_id", "wm_yr_wk", "sell_price"),
        on=["store_id", "item_id", "wm_yr_wk"],
        how="left"
    )
    
    return enriched

# COMMAND ----------

# DBTITLE 1,Supplier Orders Table
@dlt.table(
    name="supplier_orders",
    comment="Cleaned and validated supplier order data from DataCo"
)
@dlt.expect_or_drop("valid_quantity", "order_item_quantity > 0")
@dlt.expect_or_drop("valid_order_id", "order_id IS NOT NULL")
def supplier_orders():
    """
    Clean and validate DataCo supplier order data.
    Cast numeric fields to appropriate types and filter invalid records.
    """
    orders = spark.table(f"{CATALOG}.{BRONZE_SCHEMA}.dataco_orders")
    
    return (orders
        .withColumn("order_item_quantity", F.col("order_item_quantity").cast("int"))
        .withColumn("days_for_shipment_scheduled", F.col("days_for_shipment_scheduled").cast("int"))
        .withColumn("days_for_shipping_real", F.col("days_for_shipping_real").cast("int"))
        .withColumn("late_delivery_risk", F.col("late_delivery_risk").cast("int"))
        .withColumn("order_item_product_price", F.col("order_item_product_price").cast("double"))
        .withColumn("sales", F.col("sales").cast("double"))
        .withColumn("order_profit_per_order", F.col("order_profit_per_order").cast("double"))
        .filter(F.col("order_id").isNotNull())
        .filter(F.col("order_item_quantity") > 0)
    )

# COMMAND ----------

# DBTITLE 1,Delivery Events Table
@dlt.table(
    name="delivery_events",
    comment="Delivery events with shipping mode and regional information"
)
def delivery_events():
    """
    Extract delivery-specific information from supplier orders.
    """
    orders = spark.table(f"{CATALOG}.{BRONZE_SCHEMA}.dataco_orders")
    
    return (orders
        .select(
            "order_id",
            "shipping_mode",
            "order_region",
            "order_country",
            "market",
            "days_for_shipment_scheduled",
            F.col("days_for_shipping_real").cast("int").alias("days_for_shipping_real"),
            F.col("late_delivery_risk").cast("int").alias("late_delivery_risk"),
            "delivery_status",
            "order_date_dateorders",
            "shipping_date_dateorders"
        )
        .distinct()
    )

# COMMAND ----------


