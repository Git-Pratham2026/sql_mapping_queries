WITH step1 AS (
  SELECT 
    COALESCE(d1."Date", d2."Date") AS date,
    
    COALESCE(d1.Meta_other_objectives, 0) AS Meta_other_objectives,
    COALESCE(d1.Meta_product_catalog_sales, 0) AS Meta_product_catalog_sales,
    COALESCE(d1.Meta_conversions, 0) AS Meta_conversions,
    COALESCE(d1.Meta_outcome_sales_advantge_shopping, 0) AS Meta_outcome_sales_advantge_shopping,
    COALESCE(d1.Meta_outcome_sales_non_advshp, 0) AS Meta_outcome_sales_non_advshp,
    COALESCE(d2.Meta_outcome_sales_partnership, 0) AS Meta_outcome_sales_partnership,
    COALESCE(d2.Meta_outcome_sales_prshp, 0) AS Meta_outcome_sales_prshp,
    COALESCE(d2.Meta_all, 0) AS Meta_all
  FROM NATIONAL_DS_fb_obj1 d1
  FULL OUTER JOIN NATIONAL_DS_fb_obj2 d2 
    ON d1."Date" = d2."Date" 
),

step2 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
  FULL OUTER JOIN NATIONAL_DS_gads d2
    ON d1.date = d2."Date" 
),

step3 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
  FULL OUTER JOIN NATIONAL_DS_amzn d2
    ON d1.date = d2."Date" 
),

step4 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
  FULL OUTER JOIN NATIONAL_DS_blinkit d2
    ON d1.date = d2."Date" 
),

step5 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    COALESCE(d2.d2c_orders_fragrance, 0) AS d2c_orders_fragrance,
    COALESCE(d2.d2c_orders_non_fragrance, 0) AS d2c_orders_non_fragrance,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body, 0) AS d2c_orders_fragrance_bath_and_body,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body, 0) AS d2c_orders_non_fragrance_bath_and_body,
    COALESCE(d2.d2c_all, 0) AS d2c_all
  FROM step4 d1
  FULL OUTER JOIN NATIONAL_DS_d2c d2
    ON d1.date = d2."Date" 
),

step6 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
    COALESCE(d2.meesho_orders_perfume, 0) AS meesho_orders_perfume,
    COALESCE(d2.meesho_orders_non_perfume, 0) AS meesho_orders_non_perfume,
    COALESCE(d2.meesho_all_orders, 0) AS meesho_all_orders
  FROM step5 d1
  FULL OUTER JOIN NATIONAL_DS_meesho d2
    ON d1.date = d2."Date" 
),

step7 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
    d1.meesho_orders_perfume,
    d1.meesho_orders_non_perfume,
    d1.meesho_all_orders,
    COALESCE(d2.zepto_orders_perfume, 0) AS zepto_orders_perfume,
    COALESCE(d2.zepto_orders_non_perfume, 0) AS zepto_orders_non_perfume,
    COALESCE(d2.zepto_all_orders, 0) AS zepto_all_orders
  FROM step6 d1
  FULL OUTER JOIN NATIONAL_DS_zepto d2
    ON d1.date = d2."Date" 
),

step8 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_swiggy d2
    ON d1.date = d2."Date" 
),

step9 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_flipkart d2
    ON d1.date = d2."Date" 
),

step10 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_calls d2
    ON d1.date = d2."Date" 
),

step11 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_discounts d2
    ON d1.date = d2."Date"
),

step12 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_amzn_ads d2
    ON d1.date = d2."Date"
),

step13 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_flipkart_ads d2
    ON d1.date = d2."Date"
),

step14 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_meesho_spends d2
    ON d1.date = d2."Date"
),

step15 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_swiggy_spends d2
    ON d1.date = d2."Date"
),

step16 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
  FULL OUTER JOIN NATIONAL_DS_blnk_spends d2
    ON d1.date = d2."Date"
),

step17 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    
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
    d1.d2c_orders_fragrance,
    d1.d2c_orders_non_fragrance,
    d1.d2c_orders_fragrance_bath_and_body,
    d1.d2c_orders_non_fragrance_bath_and_body,
    d1.d2c_all,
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
    COALESCE(d2.d2c_orders_fragrance_2, 0) AS d2c_orders_fragrance_orders,
    COALESCE(d2.d2c_orders_non_fragrance_2, 0) AS d2c_orders_non_fragrance_orders,
    COALESCE(d2.d2c_orders_fragrance_bath_and_body_2, 0) AS d2c_orders_fragrance_bath_and_body_orders,
    COALESCE(d2.d2c_orders_non_fragrance_bath_and_body_2, 0) AS d2c_orders_non_fragrance_bath_and_body_orders,
    COALESCE(d2.d2c_all_orders_2, 0) AS d2c_all_orders
  FROM step16 d1
  FULL OUTER JOIN NATIONAL_DS_d2c_orders d2
    ON d1.date = d2."Date" 
),

final AS (
  SELECT
    d1.date,
    
    -- META
    d1.Meta_other_objectives                 AS "grp1_ADVSHOP_META_MD_OTHER_OBJECTIVES",
    d1.Meta_product_catalog_sales            AS "grp1_ADVSHOP_META_MD_PRODUCT_CATALOG_SALES",
    d1.Meta_conversions                      AS "grp1_ADVSHOP_META_MD_CONVERSIONS",
    d1.Meta_outcome_sales_advantge_shopping  AS "grp1_ADVSHOP_META_MD_OUTCOME_SALES_ADVANTAGE_SHOPPING",
    d1.Meta_outcome_sales_non_advshp         AS "grp1_ADVSHOP_META_MD_OUTCOME_SALES_NON_ADVSHOP",

    d1.Meta_other_objectives              AS "grp17_PARTNERSHIP_META_MD_OTHER_OBJECTIVES",
    d1.Meta_product_catalog_sales         AS "grp17_PARTNERSHIP_META_MD_PRODUCT_CATALOG_SALES",
    d1.Meta_conversions                   AS "grp17_PARTNERSHIP_META_MD_CONVERSIONS",
    d1.Meta_outcome_sales_partnership     AS "grp17_PARTNERSHIP_META_MD_OUTCOME_SALES_PARTNERSHIP",
    d1.Meta_outcome_sales_prshp           AS "grp17_PARTNERSHIP_META_MD_OUTCOME_SALES_NON_PARTNERSHIP",


    d1.Meta_all                           AS "META_MD_ALL",

    -- GOOGLE
    d1.Google_Perf_Max                    AS "grp2_GOOGLE_MD_PERF_MAX",
    d1.Google_Search                      AS "grp2_GOOGLE_MD_SEARCH",
    d1.Google_Video                       AS "grp2_GOOGLE_MD_VIDEO",
    d1.Google_other_campaign_type         AS "grp2_GOOGLE_MD_OTHER_CAMPAIGN_TYPE",
    d1.Google_all                         AS "GOOGLE_MD_ALL",
    d1.Google_all_non_search              AS "GOOGLE_MD_NON_SEARCH_ALL",

    -- AMAZON ORDERS
    d1.amzn_orders_FRAGRANCE                AS "grp3_AMZN_Y_ORDERS_FRAGRANCE",
    d1.amzn_orders_non_FRAGRANCE            AS "grp3_AMZN_Y_ORDERS_NON_FRAGRANCE",
    d1.amzn_orders_FRAGRANCE_BATH_AND_BODY                AS "grp18_AMZN_Y_ORDERS_FRAGRANCE_BATH_AND_BODY",
    d1.amzn_orders_non_FRAGRANCE_BATH_AND_BODY            AS "grp18_AMZN_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY",
    d1.amzn_all_orders                    AS "AMZN_Y_ALL_ORDERS",

    -- BLINKIT ORDERS
    d1.blnk_orders_perfume                AS "grp4_BLNK_Y_ORDERS_PERFUME",
    d1.blnk_orders_non_perfume            AS "grp4_BLNK_Y_ORDERS_NON_PERFUME",
    d1.blnk_all_orders                    AS "BLNK_Y_ALL_ORDERS",

    -- D2C PRODUCTWISE
    d1.d2c_orders_FRAGRANCE                 AS "grp5_D2C_Y_PRODUCTWISE_FRAGRANCE",
    d1.d2c_orders_non_FRAGRANCE             AS "grp5_D2C_Y_PRODUCTWISE_NON_FRAGRANCE",
    d1.d2c_orders_FRAGRANCE_BATH_AND_BODY                 AS "grp19_D2C_Y_PRODUCTWISE_FRAGRANCE_BATH_AND_BODY",
    d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY             AS "grp19_D2C_Y_PRODUCTWISE_NON_FRAGRANCE_BATH_AND_BODY",
    d1.d2c_all                            AS "D2C_Y_ALL_PRODUCTWISE",

    -- D2C ORDERWISE
    d1.d2c_orders_FRAGRANCE_orders                    AS "grp21_D2C_Y_ORDERWISE_FRAGRANCE",
    d1.d2c_orders_non_FRAGRANCE_orders                AS "grp21_D2C_Y_ORDERWISE_NON_FRAGRANCE",
    d1.d2c_orders_FRAGRANCE_BATH_AND_BODY_orders      AS "grp22_D2C_Y_ORDERWISE_FRAGRANCE_BATH_AND_BODY",
    d1.d2c_orders_non_FRAGRANCE_BATH_AND_BODY_orders  AS "grp22_D2C_Y_ORDERWISE_NON_FRAGRANCE_BATH_AND_BODY",
    d1.d2c_all_orders                                AS "D2C_Y_ALL_ORDERWISE",

    -- MEESHO ORDERS
    d1.meesho_orders_perfume              AS "grp6_MEESHO_Y_ORDERS_PERFUME",
    d1.meesho_orders_non_perfume          AS "grp6_MEESHO_Y_ORDERS_NON_PERFUME",
    d1.meesho_all_orders                  AS "MEESHO_Y_ALL_ORDERS",

    -- ZEPTO ORDERS
    d1.zepto_orders_perfume               AS "grp7_ZEPTO_Y_ORDERS_PERFUME",
    d1.zepto_orders_non_perfume           AS "grp7_ZEPTO_Y_ORDERS_NON_PERFUME",
    d1.zepto_all_orders                   AS "ZEPTO_Y_ALL_ORDERS",

    -- SWIGGY ORDERS
    d1.swiggy_orders_FRAGRANCE              AS "grp8_SWIGGY_Y_ORDERS_FRAGRANCE",
    d1.swiggy_orders_non_FRAGRANCE          AS "grp8_SWIGGY_Y_ORDERS_NON_FRAGRANCE",
    d1.swiggy_orders_FRAGRANCE_BATH_AND_BODY              AS "grp20_SWIGGY_Y_ORDERS_FRAGRANCE_BATH_AND_BODY",
    d1.swiggy_orders_non_FRAGRANCE_BATH_AND_BODY          AS "grp20_SWIGGY_Y_ORDERS_NON_FRAGRANCE_BATH_AND_BODY",
    d1.swiggy_all_orders                  AS "SWIGGY_Y_ALL_ORDERS",

    -- FLIPKART ORDERS
    d1.flipkart_orders_perfume            AS "grp9_FLIPKART_Y_ORDERS_PERFUME",
    d1.flipkart_orders_non_perfume        AS "grp9_FLIPKART_Y_ORDERS_NON_PERFUME",
    d1.flipkart_all_orders                AS "FLIPKART_Y_ALL_ORDERS",

    -- D2C CALLS
    d1.d2c_calls_perfume                  AS "grp10_D2C_CALLS_NMD_ORDERS_PERFUME",
    d1.d2c_calls_non_perfume              AS "grp10_D2C_CALLS_NMD_ORDERS_NON_PERFUME",
    d1.d2c_all_calls                      AS "D2C_CALLS_NMD_ALL",

    -- DISCOUNTS
    d1.discounts                          AS "grp11_NMD_DISCOUNTS",

    -- AMAZON ADS SPENDS
    d1.amzn_ads_perfume                   AS "grp12_AMZN_MD_SPENDS_PERFUME",
    d1.amzn_ads_non_perfume               AS "grp12_AMZN_MD_SPENDS_NON_PERFUME",
    d1.amzn_all_spends                    AS "AMZN_MD_SPENDS_ALL",

    -- FLIPKART ADS SPENDS
    d1.flipkart_ads_perfume               AS "grp13_FLIPKART_MD_SPENDS_PERFUME",
    d1.flipkart_ads_non_perfume           AS "grp13_FLIPKART_MD_SPENDS_NON_PERFUME",
    d1.flipkart_all_spends                AS "FLIPKART_MD_SPENDS_ALL",

    -- OTHER PLATFORM SPENDS
    d1.meesho_spends                      AS "grp14_MEESHO_MD_SPENDS",
    d1.swiggy_spends                      AS "grp15_SWIGGY_MD_SPENDS",
    d1.blnk_spends                        AS "grp16_BLNK_MD_SPENDS"

  FROM step17 d1
)

select * from final
order by date;



