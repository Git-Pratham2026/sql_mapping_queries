create table NATIONAL_DS_fb_obj1 as (
WITH base AS (
  SELECT 
    campaign_date as "Date",
    campaign_name,objective,
    sum(spend) as metric
  FROM bellavita_fb_ads.bellavita_fb_cmp_geo_2024_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY campaign_date, campaign_name, objective
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
      WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
      WHEN objective = 'CONVERSIONS' THEN 'conversions'
      WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%advantage%' or campaign_name ilike '%shopping%' THEN 'advntg_shpng'
	else 'other_outcome_sales'
    END AS campaign_group,
    metric
  FROM base
)
SELECT 
  "Date",
  
  COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives,
  COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales,
  COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions,
  COALESCE(SUM(CASE WHEN campaign_group = 'advntg_shpng' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_advantge_shopping,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_non_advshp
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_fb_obj2 as (
WITH base AS (
  SELECT 
    campaign_date as "Date",
    campaign_name,objective,
    sum(spend) as metric
  FROM bellavita_fb_ads.bellavita_fb_cmp_geo_2024_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY campaign_date, campaign_name, objective
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
      WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
      WHEN objective = 'CONVERSIONS' THEN 'conversions'
      WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%partnership%' THEN 'partnership'
	else 'other_outcome_sales'
    END AS campaign_group,
    metric
  FROM base
)
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives,
  COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales,
  COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions,
  COALESCE(SUM(CASE WHEN campaign_group = 'partnership' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_partnership,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_prshp,
  sum(metric) AS Meta_all
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);


CREATE table NATIONAL_DS_gads AS (
WITH base AS (
  SELECT 
    campaign_date as "Date",
    campaign_type,
    sum(spend) as metric
  FROM bellavita_gads.bellavita_gads_cmp_geo_2024_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY campaign_date, campaign_type
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN campaign_type = 'PERFORMANCE_MAX' THEN 'g_perf_max'
      WHEN campaign_type = 'SEARCH' THEN 'g_search'
      WHEN campaign_type = 'VIDEO' THEN 'g_video'
      else 'other_campaign_type'
    END AS campaign_group,
    metric
  FROM base
)
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'g_perf_max' THEN metric ELSE 0 END), 0) AS Google_Perf_Max,
  COALESCE(SUM(CASE WHEN campaign_group = 'g_search' THEN metric ELSE 0 END), 0) AS Google_Search,
  COALESCE(SUM(CASE WHEN campaign_group = 'g_video' THEN metric ELSE 0 END), 0) AS Google_Video,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_campaign_type' THEN metric ELSE 0 END), 0) AS Google_other_campaign_type,
  sum(metric) as google_all,
  COALESCE(SUM(CASE WHEN campaign_group != 'g_search' THEN metric ELSE 0 END), 0) AS Google_all_non_search
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_amzn as (
WITH base AS (
  SELECT 
    order_date as "Date",
    category_description,
    SUM(units) as metric
    FROM bellavita_orders.bellavita_amzn_orders_jan2025_sept2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, category_description
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN category_description ilike '%fragrance%' THEN 'fragrance'
	else 'non_fragrance'
    END AS campaign_group_1,
    CASE 
      WHEN category_description ilike '%fragrance%' THEN 'fragrance_bath_and_body'
      WHEN category_description ilike '%bath & shower%' THEN 'fragrance_bath_and_body'
	else 'non_fragrance_bath_and_body'
    END AS campaign_group_2,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS amzn_orders_fragrance,
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS amzn_orders_non_fragrance,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS amzn_orders_fragrance_bath_and_body,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS amzn_orders_non_fragrance_bath_and_body,
  sum(metric) as amzn_all_orders
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_blinkit as (
WITH base AS (
  SELECT 
    order_date as "Date",
    product_name,
    SUM(qty_sold) as metric
  FROM bellavita_orders.bellavita_blinkit_orders_dec2023_sept2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, product_name
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN product_name ilike '%perfume%' THEN 'perfume'
      WHEN product_name ilike '%Eau de Parfum%' THEN 'perfume'
      WHEN product_name ilike '%oud%' THEN 'perfume'
      WHEN product_name ilike '%edp%' THEN 'perfume'
      WHEN product_name ilike '%gift set%' THEN 'perfume'
	else 'non_perfume'
    END AS campaign_group,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS blnk_orders_perfume,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS blnk_orders_non_perfume,
  sum(metric) as blnk_all_orders
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_d2c as (
WITH base AS (
  SELECT 
    order_date as "Date", major_category,product_name,
    SUM(item_quantity) as metric
  FROM bellavita_orders.bellavita_d2c_orders_jan2025_sept2025  
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, major_category,product_name
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN major_category ilike '%fragrance%' THEN 'fragrance'
	else 'non_fragrance'
    END AS campaign_group_1,
    CASE 
      WHEN major_category ilike '%fragrance%' THEN 'fragrance_bath_and_body'
      WHEN major_category ilike '%bath & body%' THEN 'fragrance_bath_and_body'
	else 'non_fragrance_bath_and_body'
    END AS campaign_group_2,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance,
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body,
  sum(metric) as d2c_all
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_meesho as (
WITH base AS (
  SELECT 
    order_date as "Date", product_name,
    SUM(quantity) as metric
  FROM bellavita_orders.bellavita_meesho_orders_jan2025_sept2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, product_name
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN product_name ilike '%perfume%' THEN 'perfume'
      WHEN product_name ilike '%Eau de Parfum%' THEN 'perfume'
      WHEN product_name ilike '%oud%' THEN 'perfume'
      WHEN product_name ilike '%edp%' THEN 'perfume'
      WHEN product_name ilike '%gift set%' THEN 'perfume'
	else 'non_perfume'
    END AS campaign_group,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS meesho_orders_perfume,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS meesho_orders_non_perfume,
  sum(metric) as meesho_all_orders
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_zepto as (
WITH base AS (
  SELECT 
    order_date as "Date", sku_name,
    sum(total) as metric
  FROM bellavita_orders.bellavita_zepto_orders_nov2024_sept2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, sku_name
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN sku_name ilike '%perfume%' THEN 'perfume'
      WHEN sku_name ilike '%Eau de Parfum%' THEN 'perfume'
      WHEN sku_name ilike '%oud%' THEN 'perfume'
      WHEN sku_name ilike '%edp%' THEN 'perfume'
      WHEN sku_name ilike '%gift set%' THEN 'perfume'
	else 'non_perfume'
    END AS campaign_group,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS zepto_orders_perfume,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS zepto_orders_non_perfume,
  sum(metric) as zepto_all_orders
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_swiggy as (
WITH base AS (
  SELECT 
    order_date as "Date", l3_category,
    sum(units_sold) as metric
  FROM bellavita_orders.bellavita_swiggy_orders_jan2025_sept2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, l3_category
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN l3_category ilike '%fragrance%' THEN 'fragrance'
	else 'non_fragrance'
    END AS campaign_group_1,
    CASE 
      WHEN l3_category ilike '%fragrance%' THEN 'fragrance_bath_and_body'
      WHEN l3_category ilike '%fragrance shower gel%' THEN 'fragrance_bath_and_body'
	else 'non_fragrance_bath_and_body'
    END AS campaign_group_2,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS swiggy_orders_fragrance,
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS swiggy_orders_non_fragrance,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS swiggy_orders_fragrance_bath_and_body,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS swiggy_orders_non_fragrance_bath_and_body,
  sum(metric) as swiggy_all_orders
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_flipkart as (
WITH base AS (
  SELECT 
    order_date as "Date",product_name,
    SUM(item_quantity) as metric
  FROM bellavita_orders.bellavita_flipkart_orders_apr2025_sept2025 
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date,product_name
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN product_name ilike '%perfume%' THEN 'perfume'
      WHEN product_name ilike '%Eau de Parfum%' THEN 'perfume'
      WHEN product_name ilike '%oud%' THEN 'perfume'
      WHEN product_name ilike '%edp%' THEN 'perfume'
      WHEN product_name ilike '%gift set%' THEN 'perfume'
	else 'non_perfume'
	END as campaign_Group,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS flipkart_orders_perfume,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS flipkart_orders_non_perfume,
  sum(metric) as flipkart_all_orders
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_calls as (
WITH base AS (
  SELECT 
    order_date as "Date", line_item_name,
    COUNT(bellavita_order_id) as metric
  FROM bellavita_orders.bellavita_d2c_cc_orders_apr2025_sept2025  
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, line_item_name
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN line_item_name ilike '%perfume%' THEN 'perfume'
      WHEN line_item_name ilike '%Eau de Parfum%' THEN 'perfume'
      WHEN line_item_name ilike '%oud%' THEN 'perfume'
      WHEN line_item_name ilike '%edp%' THEN 'perfume'
	else 'non_perfume'
    END AS campaign_group,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS d2c_calls_perfume,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS d2c_calls_non_perfume,
  sum(metric) as d2c_all_calls
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);

create table NATIONAL_DS_discounts as (
  select order_date as "Date",sum(abs(discounts)) as discounts
  from bellavita_orders.bellavita_d2c_discounts_orders_may2024_sept2025
  where order_date between '2024-01-01' and '2025-09-30'
  group by order_date
);

create table NATIONAL_DS_amzn_ads as
(WITH categorized AS (
  SELECT 
    campaign_date as "Date",
    CASE 
      WHEN product ilike '%perfume%' THEN 'perfume'
      WHEN product ilike '%Eau de Parfum%' THEN 'perfume'
      WHEN product ilike '%oud%' THEN 'perfume'
      WHEN product ilike '%edp%' THEN 'perfume'
	else 'non_perfume'
    END AS campaign_group,
    spend as metric
  FROM bellavita_other_ads.bellavita_amzn_ads_jan2025_sept2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30' 
)
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS amzn_ads_perfume,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS amzn_ads_non_perfume,
  sum(metric) as amzn_all_spends
FROM categorized
GROUP BY "Date"
ORDER BY "Date");


create table NATIONAL_DS_flipkart_ads as
(WITH categorized AS (
  SELECT 
    campaign_date as "Date",
    CASE 
      WHEN advertised_product_name ilike '%perfume%' THEN 'perfume'
      WHEN advertised_product_name ilike '%Eau de Parfum%' THEN 'perfume'
      WHEN advertised_product_name ilike '%oud%' THEN 'perfume'
      WHEN advertised_product_name ilike '%edp%' THEN 'perfume'
	else 'non_perfume'
    END AS campaign_group,
    spends as metric
  FROM bellavita_other_ads.bellavita_flipkart_ads_jan2025_sept2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30' 
)
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS flipkart_ads_perfume,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS flipkart_ads_non_perfume,
  sum(metric) as flipkart_all_spends
FROM categorized
GROUP BY "Date"
ORDER BY "Date");

create table NATIONAL_DS_meesho_spends as (
  select campaign_date as "Date",sum(total_spend_daywise) as meesho_spends
  from bellavita_other_ads.bellavita_meesho_ads_jan2025_sept2025
  where campaign_date between '2024-01-01' and '2025-09-30'
  group by campaign_date
);

create table NATIONAL_DS_swiggy_spends as (
  select campaign_date as "Date",sum(spends) as swiggy_spends
  from bellavita_other_ads.bellavita_swiggy_ads_apr2025_sept2025
  where campaign_date between '2024-01-01' and '2025-09-30'
  group by campaign_date
);

create table NATIONAL_DS_blnk_spends as (
  select campaign_date as "Date",sum(estimated_budget_consumed) as blnk_spends
  from bellavita_other_ads.bellavita_blinkit_ads_jan2025_sept2025
  where campaign_date between '2024-01-01' and '2025-09-30'
  group by campaign_date
);

create table NATIONAL_DS_d2c_orders as (
  WITH ranked AS (
  SELECT
    t.*,
    ROW_NUMBER() OVER (
      PARTITION BY order_number
      ORDER BY net_sales_after_tax DESC
    ) AS rn
  FROM bellavita_orders.bellavita_d2c_orders_jan2025_sept2025 t
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
),
base AS (
  SELECT 
    order_date as "Date", major_category,product_name,
    COUNT(DISTINCT order_number) as metric
  FROM ranked  
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30' and rn = 1
  GROUP BY order_date, major_category,product_name
),
categorized AS (
  SELECT 
    "Date",
    CASE 
      WHEN major_category ilike '%fragrance%' THEN 'fragrance'
	else 'non_fragrance'
    END AS campaign_group_1,
    CASE 
      WHEN major_category ilike '%fragrance%' THEN 'fragrance_bath_and_body'
      WHEN major_category ilike '%bath & body%' THEN 'fragrance_bath_and_body'
	else 'non_fragrance_bath_and_body'
    END AS campaign_group_2,
    metric
  FROM base
)

SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2,
  COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2,
  COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2,
  sum(metric) as d2c_all_orders_2
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);