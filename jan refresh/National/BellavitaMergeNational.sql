WITH step1 AS (
  SELECT 
    COALESCE(d1."Date", d2."Date") AS date,
    COALESCE(d1."Geo", d2."Geo") AS region,
    COALESCE(d1.Meta_other_objectives, 0) AS Meta_other_objectives,
    COALESCE(d1.Meta_product_catalog_sales, 0) AS Meta_product_catalog_sales,
    COALESCE(d1.Meta_conversions, 0) AS Meta_conversions,
    COALESCE(d1.Meta_outcome_sales_advantge_shopping, 0) AS Meta_outcome_sales_advantge_shopping,
    COALESCE(d1.Meta_outcome_sales_non_advshp, 0) AS Meta_outcome_sales_non_advshp,
    COALESCE(d2.Meta_outcome_sales_partnership, 0) AS Meta_outcome_sales_partnership,
    COALESCE(d2.Meta_outcome_sales_prshp, 0) AS Meta_outcome_sales_prshp,
    COALESCE(d2.Meta_all, 0) AS Meta_all
  FROM DS_fb_obj1 d1
  FULL OUTER JOIN DS_fb_obj2 d2 
    ON d1."Date" = d2."Date" AND d1."Geo" = d2."Geo"
),

step2 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    COALESCE(d2.Google_Perf_Max, 0) AS Google_Perf_Max,
    COALESCE(d2.Google_Search, 0) AS Google_Search,
    COALESCE(d2.Google_Video, 0) AS Google_Video,
    COALESCE(d2.Google_other_campaign_type, 0) AS Google_other_campaign_type,
    COALESCE(d2.Google_all_non_search, 0) AS Google_all_non_search,
    COALESCE(d2.Google_all, 0) AS Google_all
  FROM step1 d1
  FULL OUTER JOIN DS_gads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step3 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    COALESCE(d2.amzn_orders_fragrance, 0) AS amzn_orders_fragrance,
    COALESCE(d2.amzn_orders_non_fragrance, 0) AS amzn_orders_non_fragrance,
    COALESCE(d2.amzn_orders_fragrance_bath_and_body, 0) AS amzn_orders_fragrance_bath_and_body,
    COALESCE(d2.amzn_orders_non_fragrance_bath_and_body, 0) AS amzn_orders_non_fragrance_bath_and_body,
    COALESCE(d2.amzn_all_orders, 0) AS amzn_all_orders
  FROM step2 d1
  FULL OUTER JOIN DS_amzn d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step4 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    COALESCE(d2.blnk_orders_perfume, 0) AS blnk_orders_perfume,
    COALESCE(d2.blnk_orders_non_perfume, 0) AS blnk_orders_non_perfume,
    COALESCE(d2.blnk_all_orders, 0) AS blnk_all_orders
  FROM step3 d1
  FULL OUTER JOIN DS_blinkit d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step5 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    COALESCE(d2.d2c_products_fragrance_new_cod, 0) AS d2c_products_fragrance_products_new_cod,
    COALESCE(d2.d2c_products_non_fragrance_new_cod, 0) AS d2c_products_non_fragrance_products_new_cod,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_new_cod, 0) AS d2c_products_fragrance_bath_and_body_products_new_cod,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_new_cod, 0) AS d2c_products_non_fragrance_bath_and_body_products_new_cod,
    COALESCE(d2.d2c_products_fragrance_repeat_cod, 0) AS d2c_products_fragrance_products_repeat_cod,
    COALESCE(d2.d2c_products_non_fragrance_repeat_cod, 0) AS d2c_products_non_fragrance_products_repeat_cod,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_repeat_cod, 0) AS d2c_products_fragrance_bath_and_body_products_repeat_cod,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_repeat_cod, 0) AS d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    COALESCE(d2.d2c_products_fragrance_cod, 0) AS d2c_products_fragrance_products_cod,
    COALESCE(d2.d2c_products_non_fragrance_cod, 0) AS d2c_products_non_fragrance_products_cod,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_cod, 0) AS d2c_products_fragrance_bath_and_body_products_cod,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_cod, 0) AS d2c_products_non_fragrance_bath_and_body_products_cod,
    COALESCE(d2.d2c_products_new_cod, 0) AS d2c_products_new_cod,
    COALESCE(d2.d2c_products_repeat_cod, 0) AS d2c_products_repeat_cod,

COALESCE(d2.d2c_products_fragrance_new_prepaid, 0) AS d2c_products_fragrance_products_new_prepaid,
    COALESCE(d2.d2c_products_non_fragrance_new_prepaid, 0) AS d2c_products_non_fragrance_products_new_prepaid,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_new_prepaid, 0) AS d2c_products_fragrance_bath_and_body_products_new_prepaid,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_new_prepaid, 0) AS d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    COALESCE(d2.d2c_products_fragrance_repeat_prepaid, 0) AS d2c_products_fragrance_products_repeat_prepaid,
    COALESCE(d2.d2c_products_non_fragrance_repeat_prepaid, 0) AS d2c_products_non_fragrance_products_repeat_prepaid,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_repeat_prepaid, 0) AS d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_repeat_prepaid, 0) AS d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    COALESCE(d2.d2c_products_fragrance_prepaid, 0) AS d2c_products_fragrance_products_prepaid,
    COALESCE(d2.d2c_products_non_fragrance_prepaid, 0) AS d2c_products_non_fragrance_products_prepaid,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_prepaid, 0) AS d2c_products_fragrance_bath_and_body_products_prepaid,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_prepaid, 0) AS d2c_products_non_fragrance_bath_and_body_products_prepaid,
    COALESCE(d2.d2c_products_new_prepaid, 0) AS d2c_products_new_prepaid,
    COALESCE(d2.d2c_products_repeat_prepaid, 0) AS d2c_products_repeat_prepaid,

COALESCE(d2.d2c_products_fragrance_new, 0) AS d2c_products_fragrance_products_new,
    COALESCE(d2.d2c_products_non_fragrance_new, 0) AS d2c_products_non_fragrance_products_new,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_new, 0) AS d2c_products_fragrance_bath_and_body_products_new,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_new, 0) AS d2c_products_non_fragrance_bath_and_body_products_new,
    COALESCE(d2.d2c_products_fragrance_repeat, 0) AS d2c_products_fragrance_products_repeat,
    COALESCE(d2.d2c_products_non_fragrance_repeat, 0) AS d2c_products_non_fragrance_products_repeat,
    COALESCE(d2.d2c_products_fragrance_bath_and_body_repeat, 0) AS d2c_products_fragrance_bath_and_body_products_repeat,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body_repeat, 0) AS d2c_products_non_fragrance_bath_and_body_products_repeat,
    COALESCE(d2.d2c_products_fragrance, 0) AS d2c_products_fragrance_products,
    COALESCE(d2.d2c_products_non_fragrance, 0) AS d2c_products_non_fragrance_products,
    COALESCE(d2.d2c_products_fragrance_bath_and_body, 0) AS d2c_products_fragrance_bath_and_body_products,
    COALESCE(d2.d2c_products_non_fragrance_bath_and_body, 0) AS d2c_products_non_fragrance_bath_and_body_products,

    COALESCE(d2.d2c_products_COD, 0) AS d2c_products_COD,
    COALESCE(d2.d2c_products_prepaid, 0) AS d2c_products_prepaid,
    COALESCE(d2.d2c_products_new, 0) AS d2c_products_new,
    COALESCE(d2.d2c_products_repeat, 0) AS d2c_products_repeat,

    COALESCE(d2.d2c_all_products, 0) AS d2c_all_products
  FROM step4 d1
  FULL OUTER JOIN DS_d2c d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step6 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    COALESCE(d2.meesho_orders_perfume, 0) AS meesho_orders_perfume,
    COALESCE(d2.meesho_orders_non_perfume, 0) AS meesho_orders_non_perfume,
    COALESCE(d2.meesho_all_orders, 0) AS meesho_all_orders
  FROM step5 d1
  FULL OUTER JOIN DS_meesho d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step7 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    COALESCE(d2.zepto_orders_perfume, 0) AS zepto_orders_perfume,
    COALESCE(d2.zepto_orders_non_perfume, 0) AS zepto_orders_non_perfume,
    COALESCE(d2.zepto_all_orders, 0) AS zepto_all_orders
  FROM step6 d1
  FULL OUTER JOIN DS_zepto d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step8 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    COALESCE(d2.swiggy_orders_fragrance, 0) AS swiggy_orders_fragrance,
    COALESCE(d2.swiggy_orders_non_fragrance, 0) AS swiggy_orders_non_fragrance,
    COALESCE(d2.swiggy_orders_fragrance_bath_and_body, 0) AS swiggy_orders_fragrance_bath_and_body,
    COALESCE(d2.swiggy_orders_non_fragrance_bath_and_body, 0) AS swiggy_orders_non_fragrance_bath_and_body,
    COALESCE(d2.swiggy_all_orders, 0) AS swiggy_all_orders
  FROM step7 d1
  FULL OUTER JOIN DS_swiggy d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step9 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    COALESCE(d2.flipkart_orders_perfume, 0) AS flipkart_orders_perfume,
    COALESCE(d2.flipkart_orders_non_perfume, 0) AS flipkart_orders_non_perfume,
    COALESCE(d2.flipkart_all_orders, 0) AS flipkart_all_orders
  FROM step8 d1
  FULL OUTER JOIN DS_flipkart d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step10 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    COALESCE(d2.d2c_calls_perfume, 0) AS d2c_calls_perfume,
    COALESCE(d2.d2c_calls_non_perfume, 0) AS d2c_calls_non_perfume,
    COALESCE(d2.d2c_all_calls, 0) AS d2c_all_calls
  FROM step9 d1
  FULL OUTER JOIN DS_calls d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step11 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    COALESCE(d2.discounts, 0) AS discounts
  FROM step10 d1
  FULL OUTER JOIN DS_discounts d2
    ON d1.date = d2."Date"
),

step12 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    COALESCE(d2.amzn_ads_perfume, 0) AS amzn_ads_perfume,
    COALESCE(d2.amzn_ads_non_perfume, 0) AS amzn_ads_non_perfume,
    COALESCE(d2.amzn_all_spends, 0) AS amzn_all_spends
  FROM step11 d1
  FULL OUTER JOIN DS_amzn_ads d2
    ON d1.date = d2."Date"
),

step13 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    COALESCE(d2.flipkart_ads_perfume, 0) AS flipkart_ads_perfume,
    COALESCE(d2.flipkart_ads_non_perfume, 0) AS flipkart_ads_non_perfume,
    COALESCE(d2.flipkart_all_spends, 0) AS flipkart_all_spends
  FROM step12 d1
  FULL OUTER JOIN DS_flipkart_ads d2
    ON d1.date = d2."Date"
),

step14 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    COALESCE(d2.meesho_spends, 0) AS meesho_spends
  FROM step13 d1
  FULL OUTER JOIN DS_meesho_spends d2
    ON d1.date = d2."Date"
),

step15 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    COALESCE(d2.swiggy_spends, 0) AS swiggy_spends
  FROM step14 d1
  FULL OUTER JOIN DS_swiggy_spends d2
    ON d1.date = d2."Date"
),

step16 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    COALESCE(d2.blnk_spends, 0) AS blnk_spends
  FROM step15 d1
  FULL OUTER JOIN DS_blnk_spends d2
    ON d1.date = d2."Date"
),

step17 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
     COALESCE(d2.d2c_orders_fragrance_2_new_cod, 0) AS d2c_orders_fragrance_orders_new_cod,
    COALESCE(d2.d2c_orders_non_fragrance_2_new_cod, 0) AS d2c_orders_non_fragrance_orders_new_cod,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_new_cod, 0) AS d2c_orders_fragrance_bath_and_body_orders_new_cod,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_new_cod, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    COALESCE(d2.d2c_orders_fragrance_2_repeat_cod, 0) AS d2c_orders_fragrance_orders_repeat_cod,
    COALESCE(d2.d2c_orders_non_fragrance_2_repeat_cod, 0) AS d2c_orders_non_fragrance_orders_repeat_cod,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_repeat_cod, 0) AS d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_repeat_cod, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    COALESCE(d2.d2c_orders_fragrance_2_cod, 0) AS d2c_orders_fragrance_orders_cod,
    COALESCE(d2.d2c_orders_non_fragrance_2_cod, 0) AS d2c_orders_non_fragrance_orders_cod,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_cod, 0) AS d2c_orders_fragrance_bath_and_body_orders_cod,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_cod, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_cod,
    COALESCE(d2.d2c_orders_new_cod, 0) AS d2c_orders_new_cod,
    COALESCE(d2.d2c_orders_repeat_cod, 0) AS d2c_orders_repeat_cod,

 COALESCE(d2.d2c_orders_fragrance_2_new_prepaid, 0) AS d2c_orders_fragrance_orders_new_prepaid,
    COALESCE(d2.d2c_orders_non_fragrance_2_new_prepaid, 0) AS d2c_orders_non_fragrance_orders_new_prepaid,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_new_prepaid, 0) AS d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_new_prepaid, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    COALESCE(d2.d2c_orders_fragrance_2_repeat_prepaid, 0) AS d2c_orders_fragrance_orders_repeat_prepaid,
    COALESCE(d2.d2c_orders_non_fragrance_2_repeat_prepaid, 0) AS d2c_orders_non_fragrance_orders_repeat_prepaid,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_repeat_prepaid, 0) AS d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_repeat_prepaid, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    COALESCE(d2.d2c_orders_fragrance_2_prepaid, 0) AS d2c_orders_fragrance_orders_prepaid,
    COALESCE(d2.d2c_orders_non_fragrance_2_prepaid, 0) AS d2c_orders_non_fragrance_orders_prepaid,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_prepaid, 0) AS d2c_orders_fragrance_bath_and_body_orders_prepaid,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_prepaid, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    COALESCE(d2.d2c_orders_new_prepaid, 0) AS d2c_orders_new_prepaid,
    COALESCE(d2.d2c_orders_repeat_prepaid, 0) AS d2c_orders_repeat_prepaid,

 COALESCE(d2.d2c_orders_fragrance_2_new, 0) AS d2c_orders_fragrance_orders_new,
    COALESCE(d2.d2c_orders_non_fragrance_2_new, 0) AS d2c_orders_non_fragrance_orders_new,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_new, 0) AS d2c_orders_fragrance_bath_and_body_orders_new,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_new, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_new,
    COALESCE(d2.d2c_orders_fragrance_2_repeat, 0) AS d2c_orders_fragrance_orders_repeat,
    COALESCE(d2.d2c_orders_non_fragrance_2_repeat, 0) AS d2c_orders_non_fragrance_orders_repeat,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2_repeat, 0) AS d2c_orders_fragrance_bath_and_body_orders_repeat,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2_repeat, 0) AS d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    COALESCE(d2.d2c_orders_fragrance_2, 0) AS d2c_orders_fragrance_orders,
    COALESCE(d2.d2c_orders_non_fragrance_2, 0) AS d2c_orders_non_fragrance_orders,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2, 0) AS d2c_orders_fragrance_bath_and_body_orders,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2, 0) AS d2c_orders_non_fragrance_bath_and_body_orders,

    COALESCE(d2.d2c_orders_COD, 0) AS d2c_orders_COD,
    COALESCE(d2.d2c_orders_prepaid, 0) AS d2c_orders_prepaid,
    COALESCE(d2.d2c_orders_new, 0) AS d2c_orders_new,
    COALESCE(d2.d2c_orders_repeat, 0) AS d2c_orders_repeat,

    COALESCE(d2.d2c_all_orders_2, 0) AS d2c_all_orders
  FROM step16 d1
  FULL OUTER JOIN DS_d2c_orders d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step18 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
    d1.d2c_orders_fragrance_orders_new_cod,
    d1.d2c_orders_non_fragrance_orders_new_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_fragrance_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_orders_repeat_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_fragrance_orders_cod,
    d1.d2c_orders_non_fragrance_orders_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_new_cod,
    d1.d2c_orders_repeat_cod,

d1.d2c_orders_fragrance_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_orders_new_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_orders_prepaid,
    d1.d2c_orders_non_fragrance_orders_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_new_prepaid,
    d1.d2c_orders_repeat_prepaid,

d1.d2c_orders_fragrance_orders_new,
    d1.d2c_orders_non_fragrance_orders_new,
    d1.d2c_orders_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_fragrance_orders_repeat,
    d1.d2c_orders_non_fragrance_orders_repeat,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_fragrance_orders,
    d1.d2c_orders_non_fragrance_orders,
    d1.d2c_orders_fragrance_bath_and_body_orders,
    d1.d2c_orders_non_fragrance_bath_and_body_orders,
    d1.d2c_orders_cod,
    d1.d2c_orders_prepaid,
    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_all_orders,
    COALESCE(d2.d2c_discounts_fragrance, 0) AS d2c_discounts_fragrance,
    COALESCE(d2.d2c_discounts_non_fragrance, 0) AS d2c_discounts_non_fragrance,
    COALESCE(d2.d2c_discounts_fragrance_bath_and_body, 0) AS d2c_discounts_fragrance_bath_and_body,
    COALESCE(d2.d2c_discounts_non_fragrance_bath_and_body, 0) AS d2c_discounts_non_fragrance_bath_and_body,

    COALESCE(d2.d2c_discounts_fragrance_new, 0) AS d2c_discounts_fragrance_new,
    COALESCE(d2.d2c_discounts_non_fragrance_new, 0) AS d2c_discounts_non_fragrance_new,
    COALESCE(d2.d2c_discounts_fragrance_bath_and_body_new, 0) AS d2c_discounts_fragrance_bath_and_body_new,
    COALESCE(d2.d2c_discounts_non_fragrance_bath_and_body_new, 0) AS d2c_discounts_non_fragrance_bath_and_body_new,

    COALESCE(d2.d2c_discounts_fragrance_repeat, 0) AS d2c_discounts_fragrance_repeat,
    COALESCE(d2.d2c_discounts_non_fragrance_repeat, 0) AS d2c_discounts_non_fragrance_repeat,
    COALESCE(d2.d2c_discounts_fragrance_bath_and_body_repeat, 0) AS d2c_discounts_fragrance_bath_and_body_repeat,
    COALESCE(d2.d2c_discounts_non_fragrance_bath_and_body_repeat, 0) AS d2c_discounts_non_fragrance_bath_and_body_repeat,

    COALESCE(d2.d2c_discounts_new, 0) AS d2c_discounts_new,
    COALESCE(d2.d2c_discounts_repeat, 0) AS d2c_discounts_repeat,
    COALESCE(d2.d2c_discounts_all, 0) AS d2c_discounts_all
  FROM step17 d1
  FULL OUTER JOIN DS_d2c_discounts d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step19 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
    d1.d2c_orders_fragrance_orders_new_cod,
    d1.d2c_orders_non_fragrance_orders_new_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_fragrance_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_orders_repeat_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_fragrance_orders_cod,
    d1.d2c_orders_non_fragrance_orders_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_new_cod,
    d1.d2c_orders_repeat_cod,

d1.d2c_orders_fragrance_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_orders_new_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_orders_prepaid,
    d1.d2c_orders_non_fragrance_orders_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_new_prepaid,
    d1.d2c_orders_repeat_prepaid,

d1.d2c_orders_fragrance_orders_new,
    d1.d2c_orders_non_fragrance_orders_new,
    d1.d2c_orders_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_fragrance_orders_repeat,
    d1.d2c_orders_non_fragrance_orders_repeat,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_fragrance_orders,
    d1.d2c_orders_non_fragrance_orders,
    d1.d2c_orders_fragrance_bath_and_body_orders,
    d1.d2c_orders_non_fragrance_bath_and_body_orders,
    d1.d2c_orders_cod,
    d1.d2c_orders_prepaid,
    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_all_orders,
    d1.d2c_discounts_fragrance,
    d1.d2c_discounts_non_fragrance,
    d1.d2c_discounts_fragrance_bath_and_body,
    d1.d2c_discounts_non_fragrance_bath_and_body,
    d1.d2c_discounts_fragrance_new,
    d1.d2c_discounts_non_fragrance_new,
    d1.d2c_discounts_fragrance_bath_and_body_new,
    d1.d2c_discounts_non_fragrance_bath_and_body_new,
    d1.d2c_discounts_fragrance_repeat,
    d1.d2c_discounts_non_fragrance_repeat,
    d1.d2c_discounts_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_non_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_new,
    d1.d2c_discounts_repeat,
    d1.d2c_discounts_all,
    COALESCE(d2.Meta_other_objectives_new, 0) AS Meta_other_objectives_new,
    COALESCE(d2.Meta_product_catalog_sales_new, 0) AS Meta_product_catalog_sales_new,
    COALESCE(d2.Meta_conversions_new, 0) AS Meta_conversions_new,
    COALESCE(d2.Meta_outcome_sales_advantge_shopping_new, 0) AS Meta_outcome_sales_advantge_shopping_new,
    COALESCE(d2.Meta_outcome_sales_non_advshp_new, 0) AS Meta_outcome_sales_non_advshp_new
  FROM step18 d1
  FULL OUTER JOIN DS_fb_obj1_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step20 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
    d1.d2c_orders_fragrance_orders_new_cod,
    d1.d2c_orders_non_fragrance_orders_new_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_fragrance_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_orders_repeat_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_fragrance_orders_cod,
    d1.d2c_orders_non_fragrance_orders_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_new_cod,
    d1.d2c_orders_repeat_cod,

d1.d2c_orders_fragrance_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_orders_new_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_orders_prepaid,
    d1.d2c_orders_non_fragrance_orders_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_new_prepaid,
    d1.d2c_orders_repeat_prepaid,

d1.d2c_orders_fragrance_orders_new,
    d1.d2c_orders_non_fragrance_orders_new,
    d1.d2c_orders_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_fragrance_orders_repeat,
    d1.d2c_orders_non_fragrance_orders_repeat,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_fragrance_orders,
    d1.d2c_orders_non_fragrance_orders,
    d1.d2c_orders_fragrance_bath_and_body_orders,
    d1.d2c_orders_non_fragrance_bath_and_body_orders,
    d1.d2c_orders_cod,
    d1.d2c_orders_prepaid,
    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_all_orders,
    d1.d2c_discounts_fragrance,
    d1.d2c_discounts_non_fragrance,
    d1.d2c_discounts_fragrance_bath_and_body,
    d1.d2c_discounts_non_fragrance_bath_and_body,
    d1.d2c_discounts_fragrance_new,
    d1.d2c_discounts_non_fragrance_new,
    d1.d2c_discounts_fragrance_bath_and_body_new,
    d1.d2c_discounts_non_fragrance_bath_and_body_new,
    d1.d2c_discounts_fragrance_repeat,
    d1.d2c_discounts_non_fragrance_repeat,
    d1.d2c_discounts_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_non_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_new,
    d1.d2c_discounts_repeat,
    d1.d2c_discounts_all,
    d1.Meta_other_objectives_new,
    d1.Meta_product_catalog_sales_new,
    d1.Meta_conversions_new,
    d1.Meta_outcome_sales_advantge_shopping_new,
    d1.Meta_outcome_sales_non_advshp_new,
    COALESCE(d2.Meta_outcome_sales_partnership_new, 0) AS Meta_outcome_sales_partnership_new,
    COALESCE(d2.Meta_outcome_sales_prshp_new, 0) AS Meta_outcome_sales_prshp_new,
    COALESCE(d2.Meta_all_new, 0) AS Meta_all_new
  FROM step19 d1
  FULL OUTER JOIN DS_fb_obj2_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step21 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
    d1.d2c_orders_fragrance_orders_new_cod,
    d1.d2c_orders_non_fragrance_orders_new_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_fragrance_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_orders_repeat_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_fragrance_orders_cod,
    d1.d2c_orders_non_fragrance_orders_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_new_cod,
    d1.d2c_orders_repeat_cod,

d1.d2c_orders_fragrance_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_orders_new_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_orders_prepaid,
    d1.d2c_orders_non_fragrance_orders_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_new_prepaid,
    d1.d2c_orders_repeat_prepaid,

d1.d2c_orders_fragrance_orders_new,
    d1.d2c_orders_non_fragrance_orders_new,
    d1.d2c_orders_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_fragrance_orders_repeat,
    d1.d2c_orders_non_fragrance_orders_repeat,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_fragrance_orders,
    d1.d2c_orders_non_fragrance_orders,
    d1.d2c_orders_fragrance_bath_and_body_orders,
    d1.d2c_orders_non_fragrance_bath_and_body_orders,
    d1.d2c_orders_cod,
    d1.d2c_orders_prepaid,
    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_all_orders,
    d1.d2c_discounts_fragrance,
    d1.d2c_discounts_non_fragrance,
    d1.d2c_discounts_fragrance_bath_and_body,
    d1.d2c_discounts_non_fragrance_bath_and_body,
    d1.d2c_discounts_fragrance_new,
    d1.d2c_discounts_non_fragrance_new,
    d1.d2c_discounts_fragrance_bath_and_body_new,
    d1.d2c_discounts_non_fragrance_bath_and_body_new,
    d1.d2c_discounts_fragrance_repeat,
    d1.d2c_discounts_non_fragrance_repeat,
    d1.d2c_discounts_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_non_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_new,
    d1.d2c_discounts_repeat,
    d1.d2c_discounts_all,
    d1.Meta_other_objectives_new,
    d1.Meta_product_catalog_sales_new,
    d1.Meta_conversions_new,
    d1.Meta_outcome_sales_advantge_shopping_new,
    d1.Meta_outcome_sales_non_advshp_new,
    d1.Meta_outcome_sales_partnership_new,
    d1.Meta_outcome_sales_prshp_new,
    d1.Meta_all_new,
    COALESCE(d2.Meta_other_objectives_repeat, 0) AS Meta_other_objectives_repeat,
    COALESCE(d2.Meta_product_catalog_sales_repeat, 0) AS Meta_product_catalog_sales_repeat,
    COALESCE(d2.Meta_conversions_repeat, 0) AS Meta_conversions_repeat,
    COALESCE(d2.Meta_outcome_sales_advantge_shopping_repeat, 0) AS Meta_outcome_sales_advantge_shopping_repeat,
    COALESCE(d2.Meta_outcome_sales_non_advshp_repeat, 0) AS Meta_outcome_sales_non_advshp_repeat
  FROM step20 d1
  FULL OUTER JOIN DS_fb_obj1_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step22 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
    d1.d2c_orders_fragrance_orders_new_cod,
    d1.d2c_orders_non_fragrance_orders_new_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_fragrance_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_orders_repeat_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_fragrance_orders_cod,
    d1.d2c_orders_non_fragrance_orders_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_new_cod,
    d1.d2c_orders_repeat_cod,

d1.d2c_orders_fragrance_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_orders_new_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_orders_prepaid,
    d1.d2c_orders_non_fragrance_orders_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_new_prepaid,
    d1.d2c_orders_repeat_prepaid,

d1.d2c_orders_fragrance_orders_new,
    d1.d2c_orders_non_fragrance_orders_new,
    d1.d2c_orders_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_fragrance_orders_repeat,
    d1.d2c_orders_non_fragrance_orders_repeat,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_fragrance_orders,
    d1.d2c_orders_non_fragrance_orders,
    d1.d2c_orders_fragrance_bath_and_body_orders,
    d1.d2c_orders_non_fragrance_bath_and_body_orders,
    d1.d2c_orders_cod,
    d1.d2c_orders_prepaid,
    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_all_orders,
    d1.d2c_discounts_fragrance,
    d1.d2c_discounts_non_fragrance,
    d1.d2c_discounts_fragrance_bath_and_body,
    d1.d2c_discounts_non_fragrance_bath_and_body,
    d1.d2c_discounts_fragrance_new,
    d1.d2c_discounts_non_fragrance_new,
    d1.d2c_discounts_fragrance_bath_and_body_new,
    d1.d2c_discounts_non_fragrance_bath_and_body_new,
    d1.d2c_discounts_fragrance_repeat,
    d1.d2c_discounts_non_fragrance_repeat,
    d1.d2c_discounts_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_non_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_new,
    d1.d2c_discounts_repeat,
    d1.d2c_discounts_all,
    d1.Meta_other_objectives_new,
    d1.Meta_product_catalog_sales_new,
    d1.Meta_conversions_new,
    d1.Meta_outcome_sales_advantge_shopping_new,
    d1.Meta_outcome_sales_non_advshp_new,
    d1.Meta_outcome_sales_partnership_new,
    d1.Meta_outcome_sales_prshp_new,
    d1.Meta_all_new,
    d1.Meta_other_objectives_repeat,
    d1.Meta_product_catalog_sales_repeat,
    d1.Meta_conversions_repeat,
    d1.Meta_outcome_sales_advantge_shopping_repeat,
    d1.Meta_outcome_sales_non_advshp_repeat,
    COALESCE(d2.Meta_outcome_sales_partnership_repeat, 0) AS Meta_outcome_sales_partnership_repeat,
    COALESCE(d2.Meta_outcome_sales_prshp_repeat, 0) AS Meta_outcome_sales_prshp_repeat,
    COALESCE(d2.Meta_all_repeat, 0) AS Meta_all_repeat
  FROM step21 d1
  FULL OUTER JOIN DS_fb_obj2_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step23 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
    d1.d2c_orders_fragrance_orders_new_cod,
    d1.d2c_orders_non_fragrance_orders_new_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_fragrance_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_orders_repeat_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_fragrance_orders_cod,
    d1.d2c_orders_non_fragrance_orders_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_new_cod,
    d1.d2c_orders_repeat_cod,

d1.d2c_orders_fragrance_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_orders_new_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_orders_prepaid,
    d1.d2c_orders_non_fragrance_orders_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_new_prepaid,
    d1.d2c_orders_repeat_prepaid,

d1.d2c_orders_fragrance_orders_new,
    d1.d2c_orders_non_fragrance_orders_new,
    d1.d2c_orders_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_fragrance_orders_repeat,
    d1.d2c_orders_non_fragrance_orders_repeat,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_fragrance_orders,
    d1.d2c_orders_non_fragrance_orders,
    d1.d2c_orders_fragrance_bath_and_body_orders,
    d1.d2c_orders_non_fragrance_bath_and_body_orders,
    d1.d2c_orders_cod,
    d1.d2c_orders_prepaid,
    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_all_orders,
    d1.d2c_discounts_fragrance,
    d1.d2c_discounts_non_fragrance,
    d1.d2c_discounts_fragrance_bath_and_body,
    d1.d2c_discounts_non_fragrance_bath_and_body,
    d1.d2c_discounts_fragrance_new,
    d1.d2c_discounts_non_fragrance_new,
    d1.d2c_discounts_fragrance_bath_and_body_new,
    d1.d2c_discounts_non_fragrance_bath_and_body_new,
    d1.d2c_discounts_fragrance_repeat,
    d1.d2c_discounts_non_fragrance_repeat,
    d1.d2c_discounts_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_non_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_new,
    d1.d2c_discounts_repeat,
    d1.d2c_discounts_all,
    d1.Meta_other_objectives_new,
    d1.Meta_product_catalog_sales_new,
    d1.Meta_conversions_new,
    d1.Meta_outcome_sales_advantge_shopping_new,
    d1.Meta_outcome_sales_non_advshp_new,
    d1.Meta_outcome_sales_partnership_new,
    d1.Meta_outcome_sales_prshp_new,
    d1.Meta_all_new,
    d1.Meta_other_objectives_repeat,
    d1.Meta_product_catalog_sales_repeat,
    d1.Meta_conversions_repeat,
    d1.Meta_outcome_sales_advantge_shopping_repeat,
    d1.Meta_outcome_sales_non_advshp_repeat,
    d1.Meta_outcome_sales_partnership_repeat,
    d1.Meta_outcome_sales_prshp_repeat,
    d1.Meta_all_repeat,
    COALESCE(d2.Meta_other_objectives_unkown, 0) AS Meta_other_objectives_unkown,
    COALESCE(d2.Meta_product_catalog_sales_unkown, 0) AS Meta_product_catalog_sales_unkown,
    COALESCE(d2.Meta_conversions_unkown, 0) AS Meta_conversions_unkown,
    COALESCE(d2.Meta_outcome_sales_advantge_shopping_unkown, 0) AS Meta_outcome_sales_advantge_shopping_unkown,
    COALESCE(d2.Meta_outcome_sales_non_advshp_unkown, 0) AS Meta_outcome_sales_non_advshp_unkown
  FROM step22 d1
  FULL OUTER JOIN DS_fb_obj1_unkown d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step24 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_other_objectives,
    d1.Meta_product_catalog_sales,
    d1.Meta_conversions,
    d1.Meta_outcome_sales_advantge_shopping,
    d1.Meta_outcome_sales_non_advshp,
    d1.Meta_outcome_sales_partnership,
    d1.Meta_outcome_sales_prshp,
    d1.Meta_all,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_other_campaign_type,
    d1.Google_all,
    d1.Google_all_non_search,
    d1.amzn_orders_fragrance,
    d1.amzn_orders_non_fragrance,
    d1.amzn_orders_fragrance_bath_and_body,
    d1.amzn_orders_non_fragrance_bath_and_body,
    d1.amzn_all_orders,
    d1.blnk_orders_perfume,
    d1.blnk_orders_non_perfume,
    blnk_all_orders,
    d1.d2c_products_fragrance_products_new_cod,
    d1.d2c_products_non_fragrance_products_new_cod,
    d1.d2c_products_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_cod,
    d1.d2c_products_fragrance_products_repeat_cod,
    d1.d2c_products_non_fragrance_products_repeat_cod,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_cod,
    d1.d2c_products_fragrance_products_cod,
    d1.d2c_products_non_fragrance_products_cod,
    d1.d2c_products_fragrance_bath_and_body_products_cod,
    d1.d2c_products_non_fragrance_bath_and_body_products_cod,
    d1.d2c_products_new_cod,
    d1.d2c_products_repeat_cod,

d1.d2c_products_fragrance_products_new_prepaid,
    d1.d2c_products_non_fragrance_products_new_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_new_prepaid,
    d1.d2c_products_fragrance_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_products_repeat_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat_prepaid,
    d1.d2c_products_fragrance_products_prepaid,
    d1.d2c_products_non_fragrance_products_prepaid,
    d1.d2c_products_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_non_fragrance_bath_and_body_products_prepaid,
    d1.d2c_products_new_prepaid,
    d1.d2c_products_repeat_prepaid,

d1.d2c_products_fragrance_products_new,
    d1.d2c_products_non_fragrance_products_new,
    d1.d2c_products_fragrance_bath_and_body_products_new,
    d1.d2c_products_non_fragrance_bath_and_body_products_new,
    d1.d2c_products_fragrance_products_repeat,
    d1.d2c_products_non_fragrance_products_repeat,
    d1.d2c_products_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_non_fragrance_bath_and_body_products_repeat,
    d1.d2c_products_fragrance_products,
    d1.d2c_products_non_fragrance_products,
    d1.d2c_products_fragrance_bath_and_body_products,
    d1.d2c_products_non_fragrance_bath_and_body_products,
    d1.d2c_products_cod,
    d1.d2c_products_prepaid,
    d1.d2c_products_new,
    d1.d2c_products_repeat,

    d1.d2c_all_products,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    d1.zepto_orders_perfume,
    d1.zepto_orders_non_perfume,
    d1.zepto_all_orders,
    d1.swiggy_orders_fragrance,
    d1.swiggy_orders_non_fragrance,
    d1.swiggy_orders_fragrance_bath_and_body,
    d1.swiggy_orders_non_fragrance_bath_and_body,
    d1.swiggy_all_orders,
    d1.flipkart_orders_perfume,
    d1.flipkart_orders_non_perfume,
    d1.flipkart_all_orders,
    d1.d2c_calls_perfume,
    d1.d2c_calls_non_perfume,
    d1.d2c_all_calls,
    d1.discounts,
    d1.amzn_ads_perfume,
    d1.amzn_ads_non_perfume,
    d1.amzn_all_spends,
    d1.flipkart_ads_perfume,
    d1.flipkart_ads_non_perfume,
    d1.flipkart_all_spends,
    d1.meesho_spends,
    d1.swiggy_spends,
    d1.blnk_spends,
    d1.d2c_orders_fragrance_orders_new_cod,
    d1.d2c_orders_non_fragrance_orders_new_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_cod,
    d1.d2c_orders_fragrance_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_orders_repeat_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_cod,
    d1.d2c_orders_fragrance_orders_cod,
    d1.d2c_orders_non_fragrance_orders_cod,
    d1.d2c_orders_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_cod,
    d1.d2c_orders_new_cod,
    d1.d2c_orders_repeat_cod,

d1.d2c_orders_fragrance_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_orders_new_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new_prepaid,
    d1.d2c_orders_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat_prepaid,
    d1.d2c_orders_fragrance_orders_prepaid,
    d1.d2c_orders_non_fragrance_orders_prepaid,
    d1.d2c_orders_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_prepaid,
    d1.d2c_orders_new_prepaid,
    d1.d2c_orders_repeat_prepaid,

d1.d2c_orders_fragrance_orders_new,
    d1.d2c_orders_non_fragrance_orders_new,
    d1.d2c_orders_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_new,
    d1.d2c_orders_fragrance_orders_repeat,
    d1.d2c_orders_non_fragrance_orders_repeat,
    d1.d2c_orders_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_non_fragrance_bath_and_body_orders_repeat,
    d1.d2c_orders_fragrance_orders,
    d1.d2c_orders_non_fragrance_orders,
    d1.d2c_orders_fragrance_bath_and_body_orders,
    d1.d2c_orders_non_fragrance_bath_and_body_orders,
    d1.d2c_orders_cod,
    d1.d2c_orders_prepaid,
    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_all_orders,
    d1.d2c_discounts_fragrance,
    d1.d2c_discounts_non_fragrance,
    d1.d2c_discounts_fragrance_bath_and_body,
    d1.d2c_discounts_non_fragrance_bath_and_body,
    d1.d2c_discounts_fragrance_new,
    d1.d2c_discounts_non_fragrance_new,
    d1.d2c_discounts_fragrance_bath_and_body_new,
    d1.d2c_discounts_non_fragrance_bath_and_body_new,
    d1.d2c_discounts_fragrance_repeat,
    d1.d2c_discounts_non_fragrance_repeat,
    d1.d2c_discounts_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_non_fragrance_bath_and_body_repeat,
    d1.d2c_discounts_new,
    d1.d2c_discounts_repeat,
    d1.d2c_discounts_all,
    d1.Meta_other_objectives_new,
    d1.Meta_product_catalog_sales_new,
    d1.Meta_conversions_new,
    d1.Meta_outcome_sales_advantge_shopping_new,
    d1.Meta_outcome_sales_non_advshp_new,
    d1.Meta_outcome_sales_partnership_new,
    d1.Meta_outcome_sales_prshp_new,
    d1.Meta_all_new,
    d1.Meta_other_objectives_repeat,
    d1.Meta_product_catalog_sales_repeat,
    d1.Meta_conversions_repeat,
    d1.Meta_outcome_sales_advantge_shopping_repeat,
    d1.Meta_outcome_sales_non_advshp_repeat,
    d1.Meta_outcome_sales_partnership_repeat,
    d1.Meta_outcome_sales_prshp_repeat,
    d1.Meta_all_repeat,
    d1.Meta_other_objectives_unkown,
    d1.Meta_product_catalog_sales_unkown,
    d1.Meta_conversions_unkown,
    d1.Meta_outcome_sales_advantge_shopping_unkown,
    d1.Meta_outcome_sales_non_advshp_unkown,
    COALESCE(d2.Meta_outcome_sales_partnership_unkown, 0) AS Meta_outcome_sales_partnership_unkown,
    COALESCE(d2.Meta_outcome_sales_prshp_unkown, 0) AS Meta_outcome_sales_prshp_unkown,
    COALESCE(d2.Meta_all_unkown, 0) AS Meta_all_unkown
  FROM step23 d1
  FULL OUTER JOIN DS_fb_obj2_unkown d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step25 AS (
  SELECT
    d1.date,
    -- META
    sum(d1.Meta_other_objectives)                 AS "grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES",
    sum(d1.Meta_product_catalog_sales)            AS "grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES",
    sum(d1.Meta_conversions)                      AS "grp1_ADVSHOP_META_MD_CONVERSIONS",
    sum(d1.Meta_outcome_sales_advantge_shopping)  AS "grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING",
    sum(d1.Meta_outcome_sales_non_advshp)         AS "grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP",

    sum(d1.Meta_other_objectives)              AS "grp2_PARTNERSHIP_META_MD_OTHER_OBJECTIVES",
    sum(d1.Meta_product_catalog_sales)         AS "grp2_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES",
    sum(d1.Meta_conversions)                   AS "grp2_PARTNERSHIP_META_MD_CONVERSIONS",
    sum(d1.Meta_outcome_sales_partnership)     AS "grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP",
    sum(d1.Meta_outcome_sales_prshp)           AS "grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP",
    
    sum(d1.Meta_other_objectives_new)                 AS "grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_NEW",
    sum(d1.Meta_product_catalog_sales_new)            AS "grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_NEW",
    sum(d1.Meta_conversions_new)                       AS "grp3_ADVSHOP_META_MD_CONVERSIONS_NEW",
    sum(d1.Meta_outcome_sales_advantge_shopping_new)   AS "grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_NEW",
    sum(d1.Meta_outcome_sales_non_advshp_new)          AS "grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_NEW",

    sum(d1.Meta_other_objectives_new)               AS "grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_NEW",
    sum(d1.Meta_product_catalog_sales_new)          AS "grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_NEW",
    sum(d1.Meta_conversions_new)                    AS "grp4_PARTNERSHIP_META_MD_CONVERSIONS_NEW",
    sum(d1.Meta_outcome_sales_partnership_new)      AS "grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_NEW",
    sum(d1.Meta_outcome_sales_prshp_new)            AS "grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_NEW",

    sum(d1.Meta_other_objectives_repeat)                 AS "grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_REPEAT",
    sum(d1.Meta_product_catalog_sales_repeat)            AS "grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_REPEAT",
    sum(d1.Meta_conversions_repeat)                      AS "grp3_ADVSHOP_META_MD_CONVERSIONS_REPEAT",
    sum(d1.Meta_outcome_sales_advantge_shopping_repeat)  AS "grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_REPEAT",
    sum(d1.Meta_outcome_sales_non_advshp_repeat)         AS "grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_REPEAT",

    sum(d1.Meta_other_objectives_repeat)              AS "grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_REPEAT",
    sum(d1.Meta_product_catalog_sales_repeat)         AS "grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_REPEAT",
    sum(d1.Meta_conversions_repeat)                   AS "grp4_PARTNERSHIP_META_MD_CONVERSIONS_REPEAT",
    sum(d1.Meta_outcome_sales_partnership_repeat)     AS "grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_REPEAT",
    sum(d1.Meta_outcome_sales_prshp_repeat)           AS "grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_REPEAT",

    sum(d1.Meta_other_objectives_unkown)                 AS "grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_UNKOWN",
    sum(d1.Meta_product_catalog_sales_unkown)            AS "grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN",
    sum(d1.Meta_conversions_unkown)                      AS "grp3_ADVSHOP_META_MD_CONVERSIONS_UNKOWN",
    sum(d1.Meta_outcome_sales_advantge_shopping_unkown)  AS "grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_UNKOWN",
    sum(d1.Meta_outcome_sales_non_advshp_unkown)         AS "grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_UNKOWN",

    sum(d1.Meta_other_objectives_unkown)               AS "grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_UNKOWN",
    sum(d1.Meta_product_catalog_sales_unkown)          AS "grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN",
    sum(d1.Meta_conversions_unkown)                    AS "grp4_PARTNERSHIP_META_MD_CONVERSIONS_UNKOWN",
    sum(d1.Meta_outcome_sales_partnership_unkown)      AS "grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_UNKOWN",
    sum(d1.Meta_outcome_sales_prshp_unkown)            AS "grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_UNKOWN",


    sum(d1.Meta_all_new)                           AS "grp5_META_MD_ALL_NEW",
    sum(d1.Meta_all_repeat)                           AS "grp5_META_MD_ALL_REPEAT",
    sum(d1.Meta_all_unkown)                           AS "grp5_META_MD_ALL_UNKOWN",
    sum(d1.Meta_all)                           AS "META_MD_ALL",

    -- GOOGLE
    sum(d1.Google_Perf_Max)                    AS "grp6_GOOGLE_MD_PERF_MAX",
    sum(d1.Google_Search)                      AS "grp6_GOOGLE_MD_SEARCH",
    sum(d1.Google_Video)                       AS "grp6_GOOGLE_MD_VIDEO",
    sum(d1.Google_other_campaign_type)         AS "grp6_GOOGLE_MD_OTHER_CAMPAIGN_TYPE",
    sum(d1.Google_all)                         AS "GOOGLE_MD_ALL",
    sum(d1.Google_all_non_search)              AS "GOOGLE_MD_NON_SEARCH_ALL",

    -- AMAZON ORDERS
    sum(d1.amzn_orders_FRAGRANCE)                AS "grp7_AMZN_Y_ORDERS_FRAGRANCE",
    sum(d1.amzn_orders_non_FRAGRANCE)            AS "grp7_AMZN_Y_ORDERS_NON_FRAGRANCE",
    sum(d1.amzn_orders_FRAGRANCE_BATH_AND_BODY)                AS "grp8_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY",
    sum(d1.amzn_orders_non_FRAGRANCE_BATH_AND_BODY)            AS "grp8_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY",
    sum(d1.amzn_all_orders)                    AS "AMZN_Y_ALL_ORDERS",

    -- BLINKIT ORDERS
    sum(d1.blnk_orders_perfume)                AS "grp9_BLNK_Y_ORDERS_PERFUME",
    sum(d1.blnk_orders_non_perfume)            AS "grp9_BLNK_Y_ORDERS_NON_PERFUME",
    sum(d1.blnk_all_orders)                    AS "BLNK_Y_ALL_ORDERS",

    -- -- D2C PRODUCTWISE
    sum(d1.d2c_products_FRAGRANCE_products_new_COD)                        AS "grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_COD",
    sum(d1.d2c_products_non_FRAGRANCE_products_new_COD)                    AS "grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_COD",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_new_COD)          AS "grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_new_COD)      AS "grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD",
    sum(d1.d2c_products_FRAGRANCE_products_repeat_COD)                     AS "grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_COD",
    sum(d1.d2c_products_non_FRAGRANCE_products_repeat_COD)                 AS "grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_COD",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_repeat_COD)       AS "grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_repeat_COD)   AS "grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD",
    sum(d1.d2c_products_FRAGRANCE_products_COD)                            AS "grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_COD",
    sum(d1.d2c_products_non_FRAGRANCE_products_COD)                        AS "grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_COD",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_COD)              AS "grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_COD",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_COD)          AS "grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_COD",
    sum(d1.d2c_products_new_COD)                                         AS "grp37_D2C_Y_PRODUCTWISE_NEW_COD",
    sum(d1.d2c_products_repeat_COD)                                      AS "grp37_D2C_Y_PRODUCTWISE_REPEAT_COD",

    sum(d1.d2c_products_FRAGRANCE_products_new_PREPAID)                        AS "grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_PREPAID",
    sum(d1.d2c_products_non_FRAGRANCE_products_new_PREPAID)                    AS "grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_PREPAID",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_new_PREPAID)          AS "grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_new_PREPAID)      AS "grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID",
    sum(d1.d2c_products_FRAGRANCE_products_repeat_PREPAID)                     AS "grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_PREPAID",
    sum(d1.d2c_products_non_FRAGRANCE_products_repeat_PREPAID)                 AS "grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_PREPAID",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_repeat_PREPAID)       AS "grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_repeat_PREPAID)   AS "grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID",
    sum(d1.d2c_products_FRAGRANCE_products_PREPAID)                            AS "grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_PREPAID",
    sum(d1.d2c_products_non_FRAGRANCE_products_PREPAID)                        AS "grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_PREPAID",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_PREPAID)              AS "grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_PREPAID",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_PREPAID)          AS "grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID",
    sum(d1.d2c_products_new_PREPAID)                                         AS "grp37_D2C_Y_PRODUCTWISE_NEW_PREPAID",
    sum(d1.d2c_products_repeat_PREPAID)                                      AS "grp37_D2C_Y_PRODUCTWISE_REPEAT_PREPAID",

    sum(d1.d2c_products_FRAGRANCE_products_new)                        AS "grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW",
    sum(d1.d2c_products_non_FRAGRANCE_products_new)                    AS "grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_new)          AS "grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_new)      AS "grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW",
    sum(d1.d2c_products_FRAGRANCE_products_repeat)                     AS "grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT",
    sum(d1.d2c_products_non_FRAGRANCE_products_repeat)                 AS "grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products_repeat)       AS "grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products_repeat)   AS "grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT",
    sum(d1.d2c_products_FRAGRANCE_products)                            AS "grp12_D2C_Y_PRODUCTWISE_FRAGRANCE",
    sum(d1.d2c_products_non_FRAGRANCE_products)                        AS "grp12_D2C_Y_PRODUCTWISE_NON_FRAGRANCE",
    sum(d1.d2c_products_FRAGRANCE_BATH_AND_BODY_products)              AS "grp13_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY",
    sum(d1.d2c_products_non_FRAGRANCE_BATH_AND_BODY_products)          AS "grp13_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY",

    sum(d1.d2c_products_COD)                                         AS "grp50_D2C_Y_PRODUCTWISE_COD",
    sum(d1.d2c_products_PREPAID)                                      AS "grp50_D2C_Y_PRODUCTWISE_PREPAID",
    sum(d1.d2c_products_new)                                         AS "grp14_D2C_Y_PRODUCTWISE_NEW",
    sum(d1.d2c_products_repeat)                                      AS "grp14_D2C_Y_PRODUCTWISE_REPEAT",

    sum(d1.d2c_all_products)                                         AS "D2C_Y_ALL_PRODUCTWISE",

      -- D2C ORDERWISE
    sum(d1.d2c_orders_FRAGRANCE_orders_new_COD)                        AS "grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_COD",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_new_COD)                    AS "grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_COD",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_new_COD)          AS "grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_new_COD)      AS "grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD",
    sum(d1.d2c_orders_FRAGRANCE_orders_repeat_COD)                     AS "grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_COD",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_repeat_COD)                 AS "grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_COD",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_repeat_COD)       AS "grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_repeat_COD)   AS "grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD",
    sum(d1.d2c_orders_FRAGRANCE_orders_COD)                            AS "grp40_D2C_Y_ORDERWISE_FRAGRANCE_COD",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_COD)                        AS "grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_COD",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_COD)              AS "grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_COD",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_COD)          AS "grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_COD",
    sum(d1.d2c_orders_new_COD)                                         AS "grp42_D2C_Y_ORDERWISE_NEW_COD",
    sum(d1.d2c_orders_repeat_COD)                                      AS "grp42_D2C_Y_ORDERWISE_REPEAT_COD",

    sum(d1.d2c_orders_FRAGRANCE_orders_new_PREPAID)                        AS "grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_PREPAID",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_new_PREPAID)                    AS "grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_PREPAID",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_new_PREPAID)          AS "grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_new_PREPAID)      AS "grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID",
    sum(d1.d2c_orders_FRAGRANCE_orders_repeat_PREPAID)                     AS "grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_PREPAID",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_repeat_PREPAID)                 AS "grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_PREPAID",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_repeat_PREPAID)       AS "grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_repeat_PREPAID)   AS "grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID",
    sum(d1.d2c_orders_FRAGRANCE_orders_PREPAID)                            AS "grp40_D2C_Y_ORDERWISE_FRAGRANCE_PREPAID",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_PREPAID)                        AS "grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_PREPAID",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_PREPAID)              AS "grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_PREPAID",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_PREPAID)          AS "grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID",
    sum(d1.d2c_orders_new_PREPAID)                                         AS "grp42_D2C_Y_ORDERWISE_NEW_PREPAID",
    sum(d1.d2c_orders_repeat_PREPAID)                                      AS "grp42_D2C_Y_ORDERWISE_REPEAT_PREPAID",

    sum(d1.d2c_orders_FRAGRANCE_orders_new)                        AS "grp15_D2C_Y_ORDERWISE_FRAGRANCE_NEW",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_new)                    AS "grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_new)          AS "grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_new)      AS "grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW",
    sum(d1.d2c_orders_FRAGRANCE_orders_repeat)                     AS "grp15_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT",
    sum(d1.d2c_orders_non_FRAGRANCE_orders_repeat)                 AS "grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders_repeat)       AS "grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders_repeat)   AS "grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT",
    sum(d1.d2c_orders_FRAGRANCE_orders)                            AS "grp17_D2C_Y_ORDERWISE_FRAGRANCE",
    sum(d1.d2c_orders_non_FRAGRANCE_orders)                        AS "grp17_D2C_Y_ORDERWISE_NON_FRAGRANCE",
    sum(d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders)              AS "grp18_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY",
    sum(d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders)          AS "grp18_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY",

    sum(d1.d2c_orders_COD)                                         AS "grp51_D2C_Y_ORDERWISE_COD",
    sum(d1.d2c_orders_PREPAID)                                      AS "grp51_D2C_Y_ORDERWISE_PREPAID",
    sum(d1.d2c_orders_new)                                         AS "grp19_D2C_Y_ORDERWISE_NEW",
    sum(d1.d2c_orders_repeat)                                      AS "grp19_D2C_Y_ORDERWISE_REPEAT",

    sum(d1.d2c_all_orders)                                         AS "D2C_Y_ALL_ORDERWISE",

    -- MEESHO ORDERS
    sum(d1.meesho_orders_perfume)              AS "grp20_MEESHO_Y_ORDERS_PERFUME",
    sum(d1.meesho_orders_non_perfume)          AS "grp20_MEESHO_Y_ORDERS_NON_PERFUME",
    sum(d1.meesho_all_orders)                  AS "MEESHO_Y_ALL_ORDERS",

    -- ZEPTO ORDERS
    sum(d1.zepto_orders_perfume)               AS "grp21_ZEPTO_Y_ORDERS_PERFUME",
    sum(d1.zepto_orders_non_perfume)           AS "grp21_ZEPTO_Y_ORDERS_NON_PERFUME",
    sum(d1.zepto_all_orders)                   AS "ZEPTO_Y_ALL_ORDERS",

    -- SWIGGY ORDERS
    sum(d1.swiggy_orders_FRAGRANCE)              AS "grp22_SWIGGY_Y_ORDERS_FRAGRANCE",
    sum(d1.swiggy_orders_non_FRAGRANCE)          AS "grp22_SWIGGY_Y_ORDERS_NON_FRAGRANCE",
    sum(d1.swiggy_orders_FRAGRANCE_BATH_AND_BODY)              AS "grp23_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY",
    sum(d1.swiggy_orders_non_FRAGRANCE_BATH_AND_BODY)          AS "grp23_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY",
    sum(d1.swiggy_all_orders)                  AS "SWIGGY_Y_ALL_ORDERS",

    -- FLIPKART ORDERS
    sum(d1.flipkart_orders_perfume)            AS "grp24_FLIPKART_Y_ORDERS_PERFUME",
    sum(d1.flipkart_orders_non_perfume)        AS "grp24_FLIPKART_Y_ORDERS_NON_PERFUME",
    sum(d1.flipkart_all_orders)                AS "FLIPKART_Y_ALL_ORDERS",

    -- D2C CALLS
    sum(d1.d2c_calls_perfume)                  AS "grp25_D2C_CALLS_NMD_ORDERS_PERFUME",
    sum(d1.d2c_calls_non_perfume)              AS "grp25_D2C_CALLS_NMD_ORDERS_NON_PERFUME",
    sum(d1.d2c_all_calls)                      AS "D2C_CALLS_NMD_ALL",

    sum(d1.d2c_discounts_fragrance_NEW)                     AS "grp43_D2C_DISCOUNT_NMD_FRAGRANCE_NEW",
    sum(d1.d2c_discounts_non_fragrance_NEW)                 AS "grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_NEW",
    sum(d1.d2c_discounts_fragrance_bath_and_body_NEW)       AS "grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_NEW",
    sum(d1.d2c_discounts_non_fragrance_bath_and_body_NEW)   AS "grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_NEW",
    sum(d1.d2c_discounts_fragrance_REPEAT)                     AS "grp43_D2C_DISCOUNT_NMD_FRAGRANCE_REPEAT",
    sum(d1.d2c_discounts_non_fragrance_REPEAT)                 AS "grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_REPEAT",
    sum(d1.d2c_discounts_fragrance_bath_and_body_REPEAT)       AS "grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_REPEAT",
    sum(d1.d2c_discounts_non_fragrance_bath_and_body_REPEAT)   AS "grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_REPEAT",
    sum(d1.d2c_discounts_fragrance)                     AS "grp26_D2C_DISCOUNT_NMD_FRAGRANCE",
    sum(d1.d2c_discounts_non_fragrance)                 AS "grp26_D2C_DISCOUNT_NMD_NON_FRAGRANCE",
    sum(d1.d2c_discounts_fragrance_bath_and_body)       AS "grp27_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY",
    sum(d1.d2c_discounts_non_fragrance_bath_and_body)   AS "grp27_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY",
    sum(d1.d2c_discounts_NEW)   AS "grp45_D2C_DISCOUNT_NMD_NEW",
    sum(d1.d2c_discounts_REPEAT)   AS "grp45_D2C_DISCOUNT_NMD_REPEAT",
    sum(d1.d2c_discounts_all)                           AS "D2C_DISCOUNT_NMD_ALL"

  FROM step24 d1
  group by date
),

step26 as (
  SELECT
  d1.date,
  d1."grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES"
,d1."grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp1_ADVSHOP_META_MD_CONVERSIONS"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP"
,d1."grp2_PARTNERSHIP_META_MD_OTHER_OBJECTIVES"
,d1."grp2_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp2_PARTNERSHIP_META_MD_CONVERSIONS"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_NEW"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_UNKOWN"
,d1."grp5_META_MD_ALL_NEW"
,d1."grp5_META_MD_ALL_REPEAT"
,d1."grp5_META_MD_ALL_UNKOWN"
,d1."META_MD_ALL"
,d1."grp6_GOOGLE_MD_PERF_MAX"
,d1."grp6_GOOGLE_MD_SEARCH"
,d1."grp6_GOOGLE_MD_VIDEO"
,d1."grp6_GOOGLE_MD_OTHER_CAMPAIGN_TYPE"
,d1."GOOGLE_MD_ALL"
,d1."GOOGLE_MD_NON_SEARCH_ALL"
,d1."grp7_AMZN_Y_ORDERS_FRAGRANCE"
,d1."grp7_AMZN_Y_ORDERS_NON_FRAGRANCE"
,d1."grp8_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp8_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."AMZN_Y_ALL_ORDERS"
,d1."grp9_BLNK_Y_ORDERS_PERFUME"
,d1."grp9_BLNK_Y_ORDERS_NON_PERFUME"
,d1."BLNK_Y_ALL_ORDERS"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_PREPAID"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp12_D2C_Y_PRODUCTWISE_FRAGRANCE"
,d1."grp12_D2C_Y_PRODUCTWISE_NON_FRAGRANCE"
,d1."grp13_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp13_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp50_D2C_Y_PRODUCTWISE_COD"
,d1."grp50_D2C_Y_PRODUCTWISE_PREPAID"
,d1."grp14_D2C_Y_PRODUCTWISE_NEW"
,d1."grp14_D2C_Y_PRODUCTWISE_REPEAT"
,d1."D2C_Y_ALL_PRODUCTWISE"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_COD"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_COD"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp42_D2C_Y_ORDERWISE_NEW_COD"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_NEW_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_PREPAID"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_NEW"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp17_D2C_Y_ORDERWISE_FRAGRANCE"
,d1."grp17_D2C_Y_ORDERWISE_NON_FRAGRANCE"
,d1."grp18_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp18_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp51_D2C_Y_ORDERWISE_COD"
,d1."grp51_D2C_Y_ORDERWISE_PREPAID"
,d1."grp19_D2C_Y_ORDERWISE_NEW"
,d1."grp19_D2C_Y_ORDERWISE_REPEAT"
,d1."D2C_Y_ALL_ORDERWISE"
,d1."grp20_MEESHO_Y_ORDERS_PERFUME"
,d1."grp20_MEESHO_Y_ORDERS_NON_PERFUME"
,d1."MEESHO_Y_ALL_ORDERS"
,d1."grp21_ZEPTO_Y_ORDERS_PERFUME"
,d1."grp21_ZEPTO_Y_ORDERS_NON_PERFUME"
,d1."ZEPTO_Y_ALL_ORDERS"
,d1."grp22_SWIGGY_Y_ORDERS_FRAGRANCE"
,d1."grp22_SWIGGY_Y_ORDERS_NON_FRAGRANCE"
,d1."grp23_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp23_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."SWIGGY_Y_ALL_ORDERS"
,d1."grp24_FLIPKART_Y_ORDERS_PERFUME"
,d1."grp24_FLIPKART_Y_ORDERS_NON_PERFUME"
,d1."FLIPKART_Y_ALL_ORDERS"
,d1."grp25_D2C_CALLS_NMD_ORDERS_PERFUME"
,d1."grp25_D2C_CALLS_NMD_ORDERS_NON_PERFUME"
,d1."D2C_CALLS_NMD_ALL"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_REPEAT"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp26_D2C_DISCOUNT_NMD_FRAGRANCE"
,d1."grp26_D2C_DISCOUNT_NMD_NON_FRAGRANCE"
,d1."grp27_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY"
,d1."grp27_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp45_D2C_DISCOUNT_NMD_NEW"
,d1."grp45_D2C_DISCOUNT_NMD_REPEAT"
,d1."D2C_DISCOUNT_NMD_ALL" ,
  COALESCE(d2.amzn_ads_perfume, 0) AS amzn_ads_perfume,
  COALESCE(d2.amzn_ads_non_perfume, 0) AS amzn_ads_non_perfume,
  COALESCE(d2.amzn_all_spends, 0) AS amzn_all_spends

  FROM step25 d1
  FULL OUTER JOIN DS_amzn_ads d2
    ON d1.date = d2."Date"

),

step27 as (
  SELECT
  d1.date,
  d1."grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES"
,d1."grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp1_ADVSHOP_META_MD_CONVERSIONS"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP"
,d1."grp2_PARTNERSHIP_META_MD_OTHER_OBJECTIVES"
,d1."grp2_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp2_PARTNERSHIP_META_MD_CONVERSIONS"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_NEW"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_UNKOWN"
,d1."grp5_META_MD_ALL_NEW"
,d1."grp5_META_MD_ALL_REPEAT"
,d1."grp5_META_MD_ALL_UNKOWN"
,d1."META_MD_ALL"
,d1."grp6_GOOGLE_MD_PERF_MAX"
,d1."grp6_GOOGLE_MD_SEARCH"
,d1."grp6_GOOGLE_MD_VIDEO"
,d1."grp6_GOOGLE_MD_OTHER_CAMPAIGN_TYPE"
,d1."GOOGLE_MD_ALL"
,d1."GOOGLE_MD_NON_SEARCH_ALL"
,d1."grp7_AMZN_Y_ORDERS_FRAGRANCE"
,d1."grp7_AMZN_Y_ORDERS_NON_FRAGRANCE"
,d1."grp8_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp8_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."AMZN_Y_ALL_ORDERS"
,d1."grp9_BLNK_Y_ORDERS_PERFUME"
,d1."grp9_BLNK_Y_ORDERS_NON_PERFUME"
,d1."BLNK_Y_ALL_ORDERS"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_PREPAID"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp12_D2C_Y_PRODUCTWISE_FRAGRANCE"
,d1."grp12_D2C_Y_PRODUCTWISE_NON_FRAGRANCE"
,d1."grp13_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp13_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp50_D2C_Y_PRODUCTWISE_COD"
,d1."grp50_D2C_Y_PRODUCTWISE_PREPAID"
,d1."grp14_D2C_Y_PRODUCTWISE_NEW"
,d1."grp14_D2C_Y_PRODUCTWISE_REPEAT"
,d1."D2C_Y_ALL_PRODUCTWISE"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_COD"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_COD"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp42_D2C_Y_ORDERWISE_NEW_COD"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_NEW_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_PREPAID"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_NEW"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp17_D2C_Y_ORDERWISE_FRAGRANCE"
,d1."grp17_D2C_Y_ORDERWISE_NON_FRAGRANCE"
,d1."grp18_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp18_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp51_D2C_Y_ORDERWISE_COD"
,d1."grp51_D2C_Y_ORDERWISE_PREPAID"
,d1."grp19_D2C_Y_ORDERWISE_NEW"
,d1."grp19_D2C_Y_ORDERWISE_REPEAT"
,d1."D2C_Y_ALL_ORDERWISE"
,d1."grp20_MEESHO_Y_ORDERS_PERFUME"
,d1."grp20_MEESHO_Y_ORDERS_NON_PERFUME"
,d1."MEESHO_Y_ALL_ORDERS"
,d1."grp21_ZEPTO_Y_ORDERS_PERFUME"
,d1."grp21_ZEPTO_Y_ORDERS_NON_PERFUME"
,d1."ZEPTO_Y_ALL_ORDERS"
,d1."grp22_SWIGGY_Y_ORDERS_FRAGRANCE"
,d1."grp22_SWIGGY_Y_ORDERS_NON_FRAGRANCE"
,d1."grp23_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp23_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."SWIGGY_Y_ALL_ORDERS"
,d1."grp24_FLIPKART_Y_ORDERS_PERFUME"
,d1."grp24_FLIPKART_Y_ORDERS_NON_PERFUME"
,d1."FLIPKART_Y_ALL_ORDERS"
,d1."grp25_D2C_CALLS_NMD_ORDERS_PERFUME"
,d1."grp25_D2C_CALLS_NMD_ORDERS_NON_PERFUME"
,d1."D2C_CALLS_NMD_ALL"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_REPEAT"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp26_D2C_DISCOUNT_NMD_FRAGRANCE"
,d1."grp26_D2C_DISCOUNT_NMD_NON_FRAGRANCE"
,d1."grp27_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY"
,d1."grp27_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp45_D2C_DISCOUNT_NMD_NEW"
,d1."grp45_D2C_DISCOUNT_NMD_REPEAT"
,d1."D2C_DISCOUNT_NMD_ALL" ,
  d1.amzn_ads_perfume,
  d1.amzn_ads_non_perfume,
  d1.amzn_all_spends,
  COALESCE(d2.flipkart_ads_perfume, 0) AS flipkart_ads_perfume,
  COALESCE(d2.flipkart_ads_non_perfume, 0) AS flipkart_ads_non_perfume,
  COALESCE(d2.flipkart_all_spends, 0) AS flipkart_all_spends

  FROM step26 d1
  FULL OUTER JOIN DS_flipkart_ads d2
    ON d1.date = d2."Date"
),

step28 as (
  SELECT
  d1.date,
  d1."grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES"
,d1."grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp1_ADVSHOP_META_MD_CONVERSIONS"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP"
,d1."grp2_PARTNERSHIP_META_MD_OTHER_OBJECTIVES"
,d1."grp2_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp2_PARTNERSHIP_META_MD_CONVERSIONS"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_NEW"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_UNKOWN"
,d1."grp5_META_MD_ALL_NEW"
,d1."grp5_META_MD_ALL_REPEAT"
,d1."grp5_META_MD_ALL_UNKOWN"
,d1."META_MD_ALL"
,d1."grp6_GOOGLE_MD_PERF_MAX"
,d1."grp6_GOOGLE_MD_SEARCH"
,d1."grp6_GOOGLE_MD_VIDEO"
,d1."grp6_GOOGLE_MD_OTHER_CAMPAIGN_TYPE"
,d1."GOOGLE_MD_ALL"
,d1."GOOGLE_MD_NON_SEARCH_ALL"
,d1."grp7_AMZN_Y_ORDERS_FRAGRANCE"
,d1."grp7_AMZN_Y_ORDERS_NON_FRAGRANCE"
,d1."grp8_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp8_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."AMZN_Y_ALL_ORDERS"
,d1."grp9_BLNK_Y_ORDERS_PERFUME"
,d1."grp9_BLNK_Y_ORDERS_NON_PERFUME"
,d1."BLNK_Y_ALL_ORDERS"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_PREPAID"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp12_D2C_Y_PRODUCTWISE_FRAGRANCE"
,d1."grp12_D2C_Y_PRODUCTWISE_NON_FRAGRANCE"
,d1."grp13_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp13_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp50_D2C_Y_PRODUCTWISE_COD"
,d1."grp50_D2C_Y_PRODUCTWISE_PREPAID"
,d1."grp14_D2C_Y_PRODUCTWISE_NEW"
,d1."grp14_D2C_Y_PRODUCTWISE_REPEAT"
,d1."D2C_Y_ALL_PRODUCTWISE"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_COD"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_COD"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp42_D2C_Y_ORDERWISE_NEW_COD"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_NEW_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_PREPAID"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_NEW"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp17_D2C_Y_ORDERWISE_FRAGRANCE"
,d1."grp17_D2C_Y_ORDERWISE_NON_FRAGRANCE"
,d1."grp18_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp18_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp51_D2C_Y_ORDERWISE_COD"
,d1."grp51_D2C_Y_ORDERWISE_PREPAID"
,d1."grp19_D2C_Y_ORDERWISE_NEW"
,d1."grp19_D2C_Y_ORDERWISE_REPEAT"
,d1."D2C_Y_ALL_ORDERWISE"
,d1."grp20_MEESHO_Y_ORDERS_PERFUME"
,d1."grp20_MEESHO_Y_ORDERS_NON_PERFUME"
,d1."MEESHO_Y_ALL_ORDERS"
,d1."grp21_ZEPTO_Y_ORDERS_PERFUME"
,d1."grp21_ZEPTO_Y_ORDERS_NON_PERFUME"
,d1."ZEPTO_Y_ALL_ORDERS"
,d1."grp22_SWIGGY_Y_ORDERS_FRAGRANCE"
,d1."grp22_SWIGGY_Y_ORDERS_NON_FRAGRANCE"
,d1."grp23_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp23_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."SWIGGY_Y_ALL_ORDERS"
,d1."grp24_FLIPKART_Y_ORDERS_PERFUME"
,d1."grp24_FLIPKART_Y_ORDERS_NON_PERFUME"
,d1."FLIPKART_Y_ALL_ORDERS"
,d1."grp25_D2C_CALLS_NMD_ORDERS_PERFUME"
,d1."grp25_D2C_CALLS_NMD_ORDERS_NON_PERFUME"
,d1."D2C_CALLS_NMD_ALL"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_REPEAT"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp26_D2C_DISCOUNT_NMD_FRAGRANCE"
,d1."grp26_D2C_DISCOUNT_NMD_NON_FRAGRANCE"
,d1."grp27_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY"
,d1."grp27_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp45_D2C_DISCOUNT_NMD_NEW"
,d1."grp45_D2C_DISCOUNT_NMD_REPEAT"
,d1."D2C_DISCOUNT_NMD_ALL" ,
  d1.amzn_ads_perfume,
  d1.amzn_ads_non_perfume,
  d1.amzn_all_spends,
  d1.flipkart_ads_perfume,
  d1.flipkart_ads_non_perfume,
  d1.flipkart_all_spends,
  COALESCE(d2.meesho_spends, 0) AS meesho_spends

  FROM step27 d1
  FULL OUTER JOIN DS_meesho_spends d2
    ON d1.date = d2."Date"
),

step29 as (
  SELECT
  d1.date,
  d1."grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES"
,d1."grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp1_ADVSHOP_META_MD_CONVERSIONS"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP"
,d1."grp2_PARTNERSHIP_META_MD_OTHER_OBJECTIVES"
,d1."grp2_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp2_PARTNERSHIP_META_MD_CONVERSIONS"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_NEW"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_UNKOWN"
,d1."grp5_META_MD_ALL_NEW"
,d1."grp5_META_MD_ALL_REPEAT"
,d1."grp5_META_MD_ALL_UNKOWN"
,d1."META_MD_ALL"
,d1."grp6_GOOGLE_MD_PERF_MAX"
,d1."grp6_GOOGLE_MD_SEARCH"
,d1."grp6_GOOGLE_MD_VIDEO"
,d1."grp6_GOOGLE_MD_OTHER_CAMPAIGN_TYPE"
,d1."GOOGLE_MD_ALL"
,d1."GOOGLE_MD_NON_SEARCH_ALL"
,d1."grp7_AMZN_Y_ORDERS_FRAGRANCE"
,d1."grp7_AMZN_Y_ORDERS_NON_FRAGRANCE"
,d1."grp8_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp8_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."AMZN_Y_ALL_ORDERS"
,d1."grp9_BLNK_Y_ORDERS_PERFUME"
,d1."grp9_BLNK_Y_ORDERS_NON_PERFUME"
,d1."BLNK_Y_ALL_ORDERS"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_PREPAID"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp12_D2C_Y_PRODUCTWISE_FRAGRANCE"
,d1."grp12_D2C_Y_PRODUCTWISE_NON_FRAGRANCE"
,d1."grp13_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp13_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp50_D2C_Y_PRODUCTWISE_COD"
,d1."grp50_D2C_Y_PRODUCTWISE_PREPAID"
,d1."grp14_D2C_Y_PRODUCTWISE_NEW"
,d1."grp14_D2C_Y_PRODUCTWISE_REPEAT"
,d1."D2C_Y_ALL_PRODUCTWISE"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_COD"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_COD"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp42_D2C_Y_ORDERWISE_NEW_COD"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_NEW_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_PREPAID"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_NEW"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp17_D2C_Y_ORDERWISE_FRAGRANCE"
,d1."grp17_D2C_Y_ORDERWISE_NON_FRAGRANCE"
,d1."grp18_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp18_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp51_D2C_Y_ORDERWISE_COD"
,d1."grp51_D2C_Y_ORDERWISE_PREPAID"
,d1."grp19_D2C_Y_ORDERWISE_NEW"
,d1."grp19_D2C_Y_ORDERWISE_REPEAT"
,d1."D2C_Y_ALL_ORDERWISE"
,d1."grp20_MEESHO_Y_ORDERS_PERFUME"
,d1."grp20_MEESHO_Y_ORDERS_NON_PERFUME"
,d1."MEESHO_Y_ALL_ORDERS"
,d1."grp21_ZEPTO_Y_ORDERS_PERFUME"
,d1."grp21_ZEPTO_Y_ORDERS_NON_PERFUME"
,d1."ZEPTO_Y_ALL_ORDERS"
,d1."grp22_SWIGGY_Y_ORDERS_FRAGRANCE"
,d1."grp22_SWIGGY_Y_ORDERS_NON_FRAGRANCE"
,d1."grp23_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp23_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."SWIGGY_Y_ALL_ORDERS"
,d1."grp24_FLIPKART_Y_ORDERS_PERFUME"
,d1."grp24_FLIPKART_Y_ORDERS_NON_PERFUME"
,d1."FLIPKART_Y_ALL_ORDERS"
,d1."grp25_D2C_CALLS_NMD_ORDERS_PERFUME"
,d1."grp25_D2C_CALLS_NMD_ORDERS_NON_PERFUME"
,d1."D2C_CALLS_NMD_ALL"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_REPEAT"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp26_D2C_DISCOUNT_NMD_FRAGRANCE"
,d1."grp26_D2C_DISCOUNT_NMD_NON_FRAGRANCE"
,d1."grp27_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY"
,d1."grp27_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp45_D2C_DISCOUNT_NMD_NEW"
,d1."grp45_D2C_DISCOUNT_NMD_REPEAT"
,d1."D2C_DISCOUNT_NMD_ALL" ,
  d1.amzn_ads_perfume,
  d1.amzn_ads_non_perfume,
  d1.amzn_all_spends,
  d1.flipkart_ads_perfume,
  d1.flipkart_ads_non_perfume,
  d1.flipkart_all_spends,
  d1.meesho_spends,
  COALESCE(d2.swiggy_spends, 0) AS swiggy_spends

  FROM step28 d1
  FULL OUTER JOIN DS_swiggy_spends d2
    ON d1.date = d2."Date"
),

step30 as (
  SELECT
  d1.date,
  d1."grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES"
,d1."grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp1_ADVSHOP_META_MD_CONVERSIONS"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP"
,d1."grp2_PARTNERSHIP_META_MD_OTHER_OBJECTIVES"
,d1."grp2_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp2_PARTNERSHIP_META_MD_CONVERSIONS"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_NEW"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_UNKOWN"
,d1."grp5_META_MD_ALL_NEW"
,d1."grp5_META_MD_ALL_REPEAT"
,d1."grp5_META_MD_ALL_UNKOWN"
,d1."META_MD_ALL"
,d1."grp6_GOOGLE_MD_PERF_MAX"
,d1."grp6_GOOGLE_MD_SEARCH"
,d1."grp6_GOOGLE_MD_VIDEO"
,d1."grp6_GOOGLE_MD_OTHER_CAMPAIGN_TYPE"
,d1."GOOGLE_MD_ALL"
,d1."GOOGLE_MD_NON_SEARCH_ALL"
,d1."grp7_AMZN_Y_ORDERS_FRAGRANCE"
,d1."grp7_AMZN_Y_ORDERS_NON_FRAGRANCE"
,d1."grp8_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp8_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."AMZN_Y_ALL_ORDERS"
,d1."grp9_BLNK_Y_ORDERS_PERFUME"
,d1."grp9_BLNK_Y_ORDERS_NON_PERFUME"
,d1."BLNK_Y_ALL_ORDERS"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_PREPAID"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp12_D2C_Y_PRODUCTWISE_FRAGRANCE"
,d1."grp12_D2C_Y_PRODUCTWISE_NON_FRAGRANCE"
,d1."grp13_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp13_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp50_D2C_Y_PRODUCTWISE_COD"
,d1."grp50_D2C_Y_PRODUCTWISE_PREPAID"
,d1."grp14_D2C_Y_PRODUCTWISE_NEW"
,d1."grp14_D2C_Y_PRODUCTWISE_REPEAT"
,d1."D2C_Y_ALL_PRODUCTWISE"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_COD"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_COD"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp42_D2C_Y_ORDERWISE_NEW_COD"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_NEW_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_PREPAID"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_NEW"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp17_D2C_Y_ORDERWISE_FRAGRANCE"
,d1."grp17_D2C_Y_ORDERWISE_NON_FRAGRANCE"
,d1."grp18_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp18_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp51_D2C_Y_ORDERWISE_COD"
,d1."grp51_D2C_Y_ORDERWISE_PREPAID"
,d1."grp19_D2C_Y_ORDERWISE_NEW"
,d1."grp19_D2C_Y_ORDERWISE_REPEAT"
,d1."D2C_Y_ALL_ORDERWISE"
,d1."grp20_MEESHO_Y_ORDERS_PERFUME"
,d1."grp20_MEESHO_Y_ORDERS_NON_PERFUME"
,d1."MEESHO_Y_ALL_ORDERS"
,d1."grp21_ZEPTO_Y_ORDERS_PERFUME"
,d1."grp21_ZEPTO_Y_ORDERS_NON_PERFUME"
,d1."ZEPTO_Y_ALL_ORDERS"
,d1."grp22_SWIGGY_Y_ORDERS_FRAGRANCE"
,d1."grp22_SWIGGY_Y_ORDERS_NON_FRAGRANCE"
,d1."grp23_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp23_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."SWIGGY_Y_ALL_ORDERS"
,d1."grp24_FLIPKART_Y_ORDERS_PERFUME"
,d1."grp24_FLIPKART_Y_ORDERS_NON_PERFUME"
,d1."FLIPKART_Y_ALL_ORDERS"
,d1."grp25_D2C_CALLS_NMD_ORDERS_PERFUME"
,d1."grp25_D2C_CALLS_NMD_ORDERS_NON_PERFUME"
,d1."D2C_CALLS_NMD_ALL"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_REPEAT"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp26_D2C_DISCOUNT_NMD_FRAGRANCE"
,d1."grp26_D2C_DISCOUNT_NMD_NON_FRAGRANCE"
,d1."grp27_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY"
,d1."grp27_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp45_D2C_DISCOUNT_NMD_NEW"
,d1."grp45_D2C_DISCOUNT_NMD_REPEAT"
,d1."D2C_DISCOUNT_NMD_ALL" ,
  d1.amzn_ads_perfume,
  d1.amzn_ads_non_perfume,
  d1.amzn_all_spends,
  d1.flipkart_ads_perfume,
  d1.flipkart_ads_non_perfume,
  d1.flipkart_all_spends,
  d1.meesho_spends,
  d1.swiggy_spends,
  COALESCE(d2.blnk_spends, 0) AS blnk_spends

  FROM step29 d1
  FULL OUTER JOIN DS_blnk_spends d2
    ON d1.date = d2."Date"
)

select 
d1.date,

d1."grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES"
,d1."grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp1_ADVSHOP_META_MD_CONVERSIONS"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING"
,d1."grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP"
,d1."grp2_PARTNERSHIP_META_MD_OTHER_OBJECTIVES"
,d1."grp2_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES"
,d1."grp2_PARTNERSHIP_META_MD_CONVERSIONS"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP"
,d1."grp2_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_NEW"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_NEW"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_NEW"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_NEW"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_REPEAT"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_REPEAT"
,d1."grp3_ADVSHOP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING_UNKOWN"
,d1."grp3_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OTHER_OBJECTIVES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_CONVERSIONS_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP_UNKOWN"
,d1."grp4_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP_UNKOWN"
,d1."grp5_META_MD_ALL_NEW"
,d1."grp5_META_MD_ALL_REPEAT"
,d1."grp5_META_MD_ALL_UNKOWN"
,d1."META_MD_ALL"
,d1."grp6_GOOGLE_MD_PERF_MAX"
,d1."grp6_GOOGLE_MD_SEARCH"
,d1."grp6_GOOGLE_MD_VIDEO"
,d1."grp6_GOOGLE_MD_OTHER_CAMPAIGN_TYPE"
,d1."GOOGLE_MD_ALL"
,d1."GOOGLE_MD_NON_SEARCH_ALL"
,d1."grp7_AMZN_Y_ORDERS_FRAGRANCE"
,d1."grp7_AMZN_Y_ORDERS_NON_FRAGRANCE"
,d1."grp8_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp8_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."AMZN_Y_ALL_ORDERS"
,d1."grp9_BLNK_Y_ORDERS_PERFUME"
,d1."grp9_BLNK_Y_ORDERS_NON_PERFUME"
,d1."BLNK_Y_ALL_ORDERS"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_COD"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_COD"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_COD"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp33_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp34_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_FRAGRANCE_PREPAID"
,d1."grp35_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp36_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_NEW_PREPAID"
,d1."grp37_D2C_Y_PRODUCTWISE_REPEAT_PREPAID"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp10_D2C_Y_PRODUCTWISE_FRAGRANCE_REPEAT"
,d1."grp10_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp11_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp12_D2C_Y_PRODUCTWISE_FRAGRANCE"
,d1."grp12_D2C_Y_PRODUCTWISE_NON_FRAGRANCE"
,d1."grp13_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp13_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp50_D2C_Y_PRODUCTWISE_COD"
,d1."grp50_D2C_Y_PRODUCTWISE_PREPAID"
,d1."grp14_D2C_Y_PRODUCTWISE_NEW"
,d1."grp14_D2C_Y_PRODUCTWISE_REPEAT"
,d1."D2C_Y_ALL_PRODUCTWISE"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_COD"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_COD"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_COD"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_COD"
,d1."grp42_D2C_Y_ORDERWISE_NEW_COD"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_COD"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT_PREPAID"
,d1."grp38_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp39_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_FRAGRANCE_PREPAID"
,d1."grp40_D2C_Y_ORDERWISE_NON_FRAGRANCE_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp41_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_NEW_PREPAID"
,d1."grp42_D2C_Y_ORDERWISE_REPEAT_PREPAID"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_NEW"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_NEW"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp15_D2C_Y_ORDERWISE_FRAGRANCE_REPEAT"
,d1."grp15_D2C_Y_ORDERWISE_NON_FRAGRANCE_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp16_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp17_D2C_Y_ORDERWISE_FRAGRANCE"
,d1."grp17_D2C_Y_ORDERWISE_NON_FRAGRANCE"
,d1."grp18_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY"
,d1."grp18_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp51_D2C_Y_ORDERWISE_COD"
,d1."grp51_D2C_Y_ORDERWISE_PREPAID"
,d1."grp19_D2C_Y_ORDERWISE_NEW"
,d1."grp19_D2C_Y_ORDERWISE_REPEAT"
,d1."D2C_Y_ALL_ORDERWISE"
,d1."grp20_MEESHO_Y_ORDERS_PERFUME"
,d1."grp20_MEESHO_Y_ORDERS_NON_PERFUME"
,d1."MEESHO_Y_ALL_ORDERS"
,d1."grp21_ZEPTO_Y_ORDERS_PERFUME"
,d1."grp21_ZEPTO_Y_ORDERS_NON_PERFUME"
,d1."ZEPTO_Y_ALL_ORDERS"
,d1."grp22_SWIGGY_Y_ORDERS_FRAGRANCE"
,d1."grp22_SWIGGY_Y_ORDERS_NON_FRAGRANCE"
,d1."grp23_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY"
,d1."grp23_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY"
,d1."SWIGGY_Y_ALL_ORDERS"
,d1."grp24_FLIPKART_Y_ORDERS_PERFUME"
,d1."grp24_FLIPKART_Y_ORDERS_NON_PERFUME"
,d1."FLIPKART_Y_ALL_ORDERS"
,d1."grp25_D2C_CALLS_NMD_ORDERS_PERFUME"
,d1."grp25_D2C_CALLS_NMD_ORDERS_NON_PERFUME"
,d1."D2C_CALLS_NMD_ALL"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_NEW"
,d1."grp43_D2C_DISCOUNT_NMD_FRAGRANCE_REPEAT"
,d1."grp43_D2C_DISCOUNT_NMD_NON_FRAGRANCE_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp44_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY_REPEAT"
,d1."grp26_D2C_DISCOUNT_NMD_FRAGRANCE"
,d1."grp26_D2C_DISCOUNT_NMD_NON_FRAGRANCE"
,d1."grp27_D2C_DISCOUNT_NMD_FRAGRANCE_BATH_AND_BODY"
,d1."grp27_D2C_DISCOUNT_NMD_NON_FRAGRANCE_BATH_AND_BODY"
,d1."grp45_D2C_DISCOUNT_NMD_NEW"
,d1."grp45_D2C_DISCOUNT_NMD_REPEAT"
,d1."D2C_DISCOUNT_NMD_ALL" ,

d1.amzn_ads_perfume                  AS "grp28_AMZN_MD_SPENDS_PERFUME_NATIONAL",
    d1.amzn_ads_non_perfume              AS "grp28_AMZN_MD_SPENDS_NON_PERFUME_NATIONAL",
    d1.amzn_all_spends                   AS "AMZN_MD_SPENDS_ALL_NATIONAL",

    -- FLIPKART ADS SPENDS
    d1.flipkart_ads_perfume              AS "grp29_FLIPKART_MD_SPENDS_PERFUME_NATIONAL",
    d1.flipkart_ads_non_perfume          AS "grp29_FLIPKART_MD_SPENDS_NON_PERFUME_NATIONAL",
    d1.flipkart_all_spends               AS "FLIPKART_MD_SPENDS_ALL_NATIONAL",

    -- OTHER PLATFORM SPENDS
    d1.meesho_spends                     AS "grp30_MEESHO_MD_SPENDS_NATIONAL",
    d1.swiggy_spends                     AS "grp31_SWIGGY_MD_SPENDS_NATIONAL",
    d1.blnk_spends                       AS "grp32_BLNK_MD_SPENDS_NATIONAL"
 from step30 d1
order by date;



