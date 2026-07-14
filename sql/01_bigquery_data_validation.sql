-- ============================================================
-- FMCG Category Analytics Project
-- BigQuery Standard SQL
-- File 01: Data validation and first performance queries
-- ============================================================
--
-- Replace:
-- `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
--
-- estimated_revenue = units_sold * sell_price
-- It is not profit because cost data are unavailable.
--
-- promotion_proxy_flag is based on calendar events or SNAP.
-- It is a descriptive proxy, not a confirmed retailer promotion.
-- ============================================================


-- 1. DATA-QUALITY AUDIT

WITH base AS (
  SELECT *
  FROM `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
)

SELECT
  COUNT(*) AS row_count,
  COUNT(DISTINCT CONCAT(
    CAST(store_id AS STRING), '|',
    CAST(item_id AS STRING), '|',
    CAST(d AS STRING)
  )) AS unique_store_item_day_keys,
  COUNTIF(date IS NULL) AS missing_date_rows,
  COUNTIF(sell_price IS NULL) AS missing_price_rows,
  SAFE_DIVIDE(COUNTIF(sell_price IS NOT NULL), COUNT(*)) AS price_match_rate,
  COUNTIF(units_sold < 0) AS negative_sales_rows,
  COUNTIF(sell_price <= 0) AS nonpositive_price_rows,
  SAFE_DIVIDE(COUNTIF(units_sold = 0), COUNT(*)) AS zero_sales_rate,
  MIN(date) AS date_min,
  MAX(date) AS date_max
FROM base;


-- 2. STORE AND DEPARTMENT PERFORMANCE

WITH performance AS (
  SELECT
    state_id,
    store_id,
    dept_id,
    SUM(units_sold) AS units_sold,
    SUM(estimated_revenue) AS estimated_revenue,
    COUNT(DISTINCT item_id) AS unique_skus,
    AVG(sell_price) AS average_selling_price
  FROM `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
  GROUP BY 1, 2, 3
)

SELECT
  *,
  SAFE_DIVIDE(
    estimated_revenue,
    SUM(estimated_revenue) OVER ()
  ) AS total_revenue_share,
  RANK() OVER (
    ORDER BY estimated_revenue DESC
  ) AS revenue_rank
FROM performance
ORDER BY estimated_revenue DESC;


-- 3. WEEKLY STORE GROWTH

WITH weekly AS (
  SELECT
    week_start,
    state_id,
    store_id,
    SUM(units_sold) AS units_sold,
    SUM(estimated_revenue) AS estimated_revenue
  FROM `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
  GROUP BY 1, 2, 3
),

with_lag AS (
  SELECT
    *,
    LAG(estimated_revenue) OVER (
      PARTITION BY state_id, store_id
      ORDER BY week_start
    ) AS previous_week_revenue
  FROM weekly
)

SELECT
  *,
  SAFE_DIVIDE(
    estimated_revenue - previous_week_revenue,
    previous_week_revenue
  ) AS week_over_week_revenue_growth
FROM with_lag
ORDER BY state_id, store_id, week_start;


-- 4. SKU CONTRIBUTION AND RANKING

WITH sku_performance AS (
  SELECT
    state_id,
    store_id,
    dept_id,
    item_id,
    SUM(units_sold) AS units_sold,
    SUM(estimated_revenue) AS estimated_revenue,
    AVG(sell_price) AS average_selling_price,
    SAFE_DIVIDE(COUNTIF(units_sold = 0), COUNT(*)) AS zero_sales_rate
  FROM `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
  GROUP BY 1, 2, 3, 4
),

ranked AS (
  SELECT
    *,
    SAFE_DIVIDE(
      estimated_revenue,
      SUM(estimated_revenue) OVER (
        PARTITION BY state_id, store_id, dept_id
      )
    ) AS department_revenue_share,
    RANK() OVER (
      PARTITION BY state_id, store_id, dept_id
      ORDER BY estimated_revenue DESC
    ) AS sku_revenue_rank
  FROM sku_performance
)

SELECT *
FROM ranked
ORDER BY state_id, store_id, dept_id, sku_revenue_rank;


-- 5. ABC CLASSIFICATION

WITH sku_revenue AS (
  SELECT
    state_id,
    store_id,
    dept_id,
    item_id,
    SUM(estimated_revenue) AS estimated_revenue
  FROM `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
  GROUP BY 1, 2, 3, 4
),

contribution AS (
  SELECT
    *,
    SAFE_DIVIDE(
      estimated_revenue,
      SUM(estimated_revenue) OVER (
        PARTITION BY state_id, store_id, dept_id
      )
    ) AS revenue_share
  FROM sku_revenue
),

cumulative AS (
  SELECT
    *,
    SUM(revenue_share) OVER (
      PARTITION BY state_id, store_id, dept_id
      ORDER BY estimated_revenue DESC
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue_share
  FROM contribution
)

SELECT
  *,
  CASE
    WHEN cumulative_revenue_share <= 0.70 THEN 'A'
    WHEN cumulative_revenue_share <= 0.90 THEN 'B'
    ELSE 'C'
  END AS abc_class
FROM cumulative
ORDER BY state_id, store_id, dept_id, estimated_revenue DESC;


-- 6. EVENT / PROMOTION-PROXY LIFT
-- Descriptive comparison, not a causal estimate.

WITH sku_period AS (
  SELECT
    state_id,
    store_id,
    dept_id,
    item_id,
    promotion_proxy_flag,
    AVG(units_sold) AS average_daily_units,
    COUNT(*) AS observation_days
  FROM `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
  GROUP BY 1, 2, 3, 4, 5
),

pivoted AS (
  SELECT
    state_id,
    store_id,
    dept_id,
    item_id,
    MAX(IF(promotion_proxy_flag = 1, average_daily_units, NULL))
      AS promo_proxy_average_units,
    MAX(IF(promotion_proxy_flag = 0, average_daily_units, NULL))
      AS regular_average_units,
    MAX(IF(promotion_proxy_flag = 1, observation_days, NULL))
      AS promo_proxy_days,
    MAX(IF(promotion_proxy_flag = 0, observation_days, NULL))
      AS regular_days
  FROM sku_period
  GROUP BY 1, 2, 3, 4
)

SELECT
  *,
  SAFE_DIVIDE(
    promo_proxy_average_units - regular_average_units,
    regular_average_units
  ) AS descriptive_promotion_lift
FROM pivoted
WHERE promo_proxy_days >= 5
  AND regular_days >= 20
ORDER BY descriptive_promotion_lift DESC;


-- 7. DECLINING SKU SCREEN

WITH weekly_sku AS (
  SELECT
    week_start,
    state_id,
    store_id,
    dept_id,
    item_id,
    SUM(units_sold) AS weekly_units,
    SUM(estimated_revenue) AS weekly_revenue
  FROM `YOUR_PROJECT.YOUR_DATASET.analysis_master_table`
  GROUP BY 1, 2, 3, 4, 5
),

recent_window AS (
  SELECT
    *,
    MAX(week_start) OVER () AS max_week
  FROM weekly_sku
),

periodized AS (
  SELECT
    state_id,
    store_id,
    dept_id,
    item_id,
    SUM(
      IF(
        week_start > DATE_SUB(max_week, INTERVAL 4 WEEK),
        weekly_revenue,
        0
      )
    ) AS latest_4w_revenue,
    SUM(
      IF(
        week_start > DATE_SUB(max_week, INTERVAL 8 WEEK)
        AND week_start <= DATE_SUB(max_week, INTERVAL 4 WEEK),
        weekly_revenue,
        0
      )
    ) AS previous_4w_revenue
  FROM recent_window
  GROUP BY 1, 2, 3, 4
)

SELECT
  *,
  SAFE_DIVIDE(
    latest_4w_revenue - previous_4w_revenue,
    previous_4w_revenue
  ) AS four_week_revenue_growth
FROM periodized
WHERE previous_4w_revenue > 0
ORDER BY four_week_revenue_growth ASC;