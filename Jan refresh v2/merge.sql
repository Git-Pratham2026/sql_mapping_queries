WITH step1 AS (
  SELECT 
    COALESCE(d1."Date", d2."Date") AS date,
    COALESCE(d1."Geo", d2."Geo") AS region,
    COALESCE(d1.meta_saleoffer, 0) AS meta_saleoffer,
    COALESCE(d1.meta_iphone, 0) AS meta_iphone,
    COALESCE(d1.meta_samsung, 0) AS meta_samsung,
    COALESCE(d1.meta_google, 0) AS meta_google,
    COALESCE(d1.meta_oneplus, 0) AS meta_oneplus,
    COALESCE(d1.meta_multi, 0) AS meta_multi,
    COALESCE(d1.meta_other, 0) AS meta_other,
    COALESCE(d1.meta_nothing, 0) AS meta_nothing,
    COALESCE(d1.meta_all, 0) AS meta_all,

    COALESCE(d2.google_iphone, 0) AS google_iphone,
    COALESCE(d2.google_samsung, 0) AS google_samsung,
    COALESCE(d2.google_other, 0) AS google_other,
    COALESCE(d2.google_oneplus, 0) AS google_oneplus,
    COALESCE(d2.google_multi, 0) AS google_multi,
    COALESCE(d2.google_nothing, 0) AS google_nothing,
    COALESCE(d2.SHOPPING, 0) AS SHOPPING,
    COALESCE(d2.Google_Search, 0) AS Google_Search,
    COALESCE(d2.Google_Perf_Max, 0) AS Google_Perf_Max,
    COALESCE(d2.Google_Demand_gen, 0) AS Google_Demand_gen,
    COALESCE(d2.Google_Video, 0) AS Google_Video,
    COALESCE(d2.Google_all, 0) AS Google_all
  FROM DS_meta d1
  FULL OUTER JOIN DS_google d2 
    ON d1."Date" = d2."Date" AND d1."Geo" = d2."Geo"
),

step2 AS (
  SELECT 
    COALESCE(d2."Date", d1.date) AS date,
    COALESCE(d2."Geo", d1.region) AS region,
    d1.meta_saleoffer,
    d1.meta_iphone,
    d1.meta_samsung,
    d1.meta_google,
    d1.meta_oneplus,
    d1.meta_multi,
    d1.meta_other,
    d1.meta_nothing,
    d1.meta_all,

    d1.google_iphone,
    d1.google_samsung,
    d1.google_other,
    d1.google_oneplus,
    d1.google_multi,
    d1.google_nothing,
    d1.SHOPPING,
    d1.Google_Search,
    d1.Google_Perf_Max,
    d1.Google_Demand_gen,
    d1.Google_Video,
    d1.Google_all,

    COALESCE(d2.d2c_orders_iphone_new, 0) AS d2c_orders_iphone_new,
    COALESCE(d2.d2c_orders_samsung_new, 0) AS d2c_orders_samsung_new,
    COALESCE(d2.d2c_orders_other_new, 0) AS d2c_orders_other_new,
    COALESCE(d2.d2c_orders_oneplus_new, 0) AS d2c_orders_oneplus_new,
    COALESCE(d2.d2c_orders_google_new, 0) AS d2c_orders_google_new,
    COALESCE(d2.d2c_orders_nothing_new, 0) AS d2c_orders_nothing_new,

    COALESCE(d2.d2c_orders_iphone_repeat, 0) AS d2c_orders_iphone_repeat,
    COALESCE(d2.d2c_orders_samsung_repeat, 0) AS d2c_orders_samsung_repeat,
    COALESCE(d2.d2c_orders_other_repeat, 0) AS d2c_orders_other_repeat,
    COALESCE(d2.d2c_orders_oneplus_repeat, 0) AS d2c_orders_oneplus_repeat,
    COALESCE(d2.d2c_orders_google_repeat, 0) AS d2c_orders_google_repeat,
    COALESCE(d2.d2c_orders_nothing_repeat, 0) AS d2c_orders_nothing_repeat,

    COALESCE(d2.d2c_orders_iphone, 0) AS d2c_orders_iphone,
    COALESCE(d2.d2c_orders_samsung, 0) AS d2c_orders_samsung,
    COALESCE(d2.d2c_orders_other, 0) AS d2c_orders_other,
    COALESCE(d2.d2c_orders_oneplus, 0) AS d2c_orders_oneplus,
    COALESCE(d2.d2c_orders_google, 0) AS d2c_orders_google,
    COALESCE(d2.d2c_orders_nothing, 0) AS d2c_orders_nothing,

    COALESCE(d2.d2c_orders_new, 0) AS d2c_orders_new,
    COALESCE(d2.d2c_orders_repeat, 0) AS d2c_orders_repeat,
    COALESCE(d2.d2c_orders_all, 0) AS d2c_orders_all
  FROM step1 d1
  FULL OUTER JOIN DS_d2c_orders_single_orders d2 
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step3 AS (
  SELECT 
    COALESCE(d2."Date", d1.date) AS date,
    COALESCE(d2."Geo", d1.region) AS region,
    d1.meta_saleoffer,
    d1.meta_iphone,
    d1.meta_samsung,
    d1.meta_google,
    d1.meta_oneplus,
    d1.meta_multi,
    d1.meta_other,
    d1.meta_nothing,
    d1.meta_all,

    d1.google_iphone,
    d1.google_samsung,
    d1.google_other,
    d1.google_oneplus,
    d1.google_multi,
    d1.google_nothing,
    d1.SHOPPING,
    d1.Google_Search,
    d1.Google_Perf_Max,
    d1.Google_Demand_gen,
    d1.Google_Video,
    d1.Google_all,

    d1.d2c_orders_iphone_new,
    d1.d2c_orders_samsung_new,
    d1.d2c_orders_other_new,
    d1.d2c_orders_oneplus_new,
    d1.d2c_orders_google_new,
    d1.d2c_orders_nothing_new,

    d1.d2c_orders_iphone_repeat,
    d1.d2c_orders_samsung_repeat,
    d1.d2c_orders_other_repeat,
    d1.d2c_orders_oneplus_repeat,
    d1.d2c_orders_google_repeat,
    d1.d2c_orders_nothing_repeat,

    d1.d2c_orders_iphone,
    d1.d2c_orders_samsung,
    d1.d2c_orders_other,
    d1.d2c_orders_oneplus,
    d1.d2c_orders_google,
    d1.d2c_orders_nothing,

    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_orders_all,

    COALESCE(d2.d2c_products_iphone_new, 0) AS d2c_products_iphone_new,
    COALESCE(d2.d2c_products_samsung_new, 0) AS d2c_products_samsung_new,
    COALESCE(d2.d2c_products_other_new, 0) AS d2c_products_other_new,
    COALESCE(d2.d2c_products_oneplus_new, 0) AS d2c_products_oneplus_new,
    COALESCE(d2.d2c_products_google_new, 0) AS d2c_products_google_new,
    COALESCE(d2.d2c_products_nothing_new, 0) AS d2c_products_nothing_new,

    COALESCE(d2.d2c_products_iphone_repeat, 0) AS d2c_products_iphone_repeat,
    COALESCE(d2.d2c_products_samsung_repeat, 0) AS d2c_products_samsung_repeat,
    COALESCE(d2.d2c_products_other_repeat, 0) AS d2c_products_other_repeat,
    COALESCE(d2.d2c_products_oneplus_repeat, 0) AS d2c_products_oneplus_repeat,
    COALESCE(d2.d2c_products_google_repeat, 0) AS d2c_products_google_repeat,
    COALESCE(d2.d2c_products_nothing_repeat, 0) AS d2c_products_nothing_repeat,

    COALESCE(d2.d2c_products_iphone, 0) AS d2c_products_iphone,
    COALESCE(d2.d2c_products_samsung, 0) AS d2c_products_samsung,
    COALESCE(d2.d2c_products_other, 0) AS d2c_products_other,
    COALESCE(d2.d2c_products_oneplus, 0) AS d2c_products_oneplus,
    COALESCE(d2.d2c_products_google, 0) AS d2c_products_google,
    COALESCE(d2.d2c_products_nothing, 0) AS d2c_products_nothing,

    COALESCE(d2.d2c_products_new, 0) AS d2c_products_new,
    COALESCE(d2.d2c_products_repeat, 0) AS d2c_products_repeat,
    COALESCE(d2.d2c_products_all, 0) AS d2c_products_all
  FROM step2 d1
  FULL OUTER JOIN DS_d2c_products d2 
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step4 AS (
  SELECT 
    COALESCE(d2."Date", d1.date) AS date,
    COALESCE(d2."Geo", d1.region) AS region,
    d1.meta_saleoffer,
    d1.meta_iphone,
    d1.meta_samsung,
    d1.meta_google,
    d1.meta_oneplus,
    d1.meta_multi,
    d1.meta_other,
    d1.meta_nothing,
    d1.meta_all,

    d1.google_iphone,
    d1.google_samsung,
    d1.google_other,
    d1.google_oneplus,
    d1.google_multi,
    d1.google_nothing,
    d1.SHOPPING,
    d1.Google_Search,
    d1.Google_Perf_Max,
    d1.Google_Demand_gen,
    d1.Google_Video,
    d1.Google_all,

    d1.d2c_orders_iphone_new,
    d1.d2c_orders_samsung_new,
    d1.d2c_orders_other_new,
    d1.d2c_orders_oneplus_new,
    d1.d2c_orders_google_new,
    d1.d2c_orders_nothing_new,

    d1.d2c_orders_iphone_repeat,
    d1.d2c_orders_samsung_repeat,
    d1.d2c_orders_other_repeat,
    d1.d2c_orders_oneplus_repeat,
    d1.d2c_orders_google_repeat,
    d1.d2c_orders_nothing_repeat,

    d1.d2c_orders_iphone,
    d1.d2c_orders_samsung,
    d1.d2c_orders_other,
    d1.d2c_orders_oneplus,
    d1.d2c_orders_google,
    d1.d2c_orders_nothing,

    d1.d2c_orders_new,
    d1.d2c_orders_repeat,
    d1.d2c_orders_all,

    d1.d2c_products_iphone_new,
    d1.d2c_products_samsung_new,
    d1.d2c_products_other_new,
    d1.d2c_products_oneplus_new,
    d1.d2c_products_google_new,
    d1.d2c_products_nothing_new,

    d1.d2c_products_iphone_repeat,
    d1.d2c_products_samsung_repeat,
    d1.d2c_products_other_repeat,
    d1.d2c_products_oneplus_repeat,
    d1.d2c_products_google_repeat,
    d1.d2c_products_nothing_repeat,

    d1.d2c_products_iphone,
    d1.d2c_products_samsung,
    d1.d2c_products_other,
    d1.d2c_products_oneplus,
    d1.d2c_products_google,
    d1.d2c_products_nothing,

    d1.d2c_products_new,
    d1.d2c_products_repeat,
    d1.d2c_products_all,

    COALESCE(d2.d2c_orders_multiproduct_new, 0) AS d2c_orders_multiproduct_new,
    COALESCE(d2.d2c_orders_multiproduct_repeat, 0) AS d2c_orders_multiproduct_repeat,
    COALESCE(d2.d2c_orders_multiproduct_all, 0) AS d2c_orders_multiproduct_all

  FROM step3 d1
  FULL OUTER JOIN DS_d2c_orders_multiproduct_orders d2 
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
)

select 
d1.date,d1.region,

    d1.meta_samsung                AS "grp1_META_MD_PRODUCT_SAMSUNG",
    d1.meta_multi                  AS "grp1_META_MD_PRODUCT_MULTIBRAND",
    d1.meta_iphone                 AS "grp1_META_MD_PRODUCT_IPHONE",
    d1.meta_other                  AS "grp1_META_MD_PRODUCT_OTHER",
    d1.meta_saleoffer              AS "grp1_META_MD_PRODUCT_SALE_OFFER",
    d1.meta_oneplus                AS "grp1_META_MD_PRODUCT_ONEPLLUS",
    d1.meta_google                 AS "grp1_META_MD_PRODUCT_GOOGLE_PIXEL",
    d1.meta_nothing                AS "grp1_META_MD_PRODUCT_NOTHING_PHONE",
    d1.meta_all                    AS "META_MD_ALL",

    d1.google_iphone               AS "grp2_GOOGLE_MD_PRODUCT_IPHONE",
    d1.google_samsung              AS "grp2_GOOGLE_MD_PRODUCT_SAMSUNG",
    d1.google_other                AS "grp2_GOOGLE_MD_PRODUCT_OTHER",
    d1.google_oneplus              AS "grp2_GOOGLE_MD_PRODUCT_ONEPLUS",
    d1.google_multi                AS "grp2_GOOGLE_MD_PRODUCT_MULTIBRAND",
    d1.google_nothing                AS "grp2_GOOGLE_MD_PRODUCT_NOTHING_PHONE",

    d1.SHOPPING                    AS "grp9_GOOGLE_MD_CMP_TYPE_SHOPPING",
    d1.Google_Search               AS "grp9_GOOGLE_MD_CMP_TYPE_SEARCH",
    d1.Google_Perf_Max             AS "grp9_GOOGLE_MD_CMP_TYPE_PERF_MAX",
    d1.Google_Demand_gen           AS "grp9_GOOGLE_MD_CMP_TYPE_DEMAND_GEN",
    d1.Google_Video                AS "grp9_GOOGLE_MD_CMP_TYPE_VIDEO",
    
    d1.Google_all                  AS "GOOGLE_MD_ALL",

    d1.d2c_orders_iphone_new         AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_IPHONE_NEW",
    d1.d2c_orders_samsung_new        AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_SAMSUNG_NEW",
    d1.d2c_orders_other_new          AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_OTHER_NEW",
    d1.d2c_orders_oneplus_new        AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_ONEPLUS_NEW",
    d1.d2c_orders_google_new         AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_GOOGLE_PIXEL_NEW",
    d1.d2c_orders_nothing_new        AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_NOTHING_PHONE_NEW",

    d1.d2c_orders_iphone_repeat         AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_IPHONE_REPEAT",
    d1.d2c_orders_samsung_repeat        AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_SAMSUNG_REPEAT",
    d1.d2c_orders_other_repeat          AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_OTHER_REPEAT",
    d1.d2c_orders_oneplus_repeat        AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_ONEPLUS_REPEAT",
    d1.d2c_orders_google_repeat         AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_GOOGLE_PIXEL_REPEAT",
    d1.d2c_orders_nothing_repeat        AS "grp3_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_TYPE_NOTHING_PHONE_REPEAT",

    d1.d2c_orders_iphone         AS "grp4_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_IPHONE",
    d1.d2c_orders_samsung        AS "grp4_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_SAMSUNG",
    d1.d2c_orders_other          AS "grp4_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_OTHER",
    d1.d2c_orders_oneplus        AS "grp4_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_ONEPLUS",
    d1.d2c_orders_google         AS "grp4_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_GOOGLE_PIXEL",
    d1.d2c_orders_nothing        AS "grp4_D2C_ORDERSWISE_SINGLE_Y_PRODUCT_NOTHING_PHONE",

    d1.d2c_orders_new          AS "grp5_D2C_ORDERSWISE_SINGLE_Y_TYPE_NEW",
    d1.d2c_orders_repeat       AS "grp5_D2C_ORDERSWISE_SINGLE_Y_TYPE_REPEAT",
    d1.d2c_orders_all          AS "D2C_ORDERSWISE_SINGLE_Y_ALL",

    d1.d2c_orders_multiproduct_new          AS "grp10_D2C_ORDERSWISE_MULTIPRODUCT_Y_TYPE_NEW",
    d1.d2c_orders_multiproduct_repeat       AS "grp10_D2C_ORDERSWISE_MULTIPRODUCT_Y_TYPE_REPEAT",
    d1.d2c_orders_multiproduct_all          AS "D2C_ORDERSWISE_MULTIPRODUCT_Y_ALL",

    (d1.d2c_orders_multiproduct_all + d1.d2c_orders_all)   AS "D2C_ORDERSWISE_Y_ALL",

    d1.d2c_products_iphone_new         AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_IPHONE_NEW",
    d1.d2c_products_samsung_new        AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_SAMSUNG_NEW",
    d1.d2c_products_other_new          AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_OTHER_NEW",
    d1.d2c_products_oneplus_new        AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_ONEPLUS_NEW",
    d1.d2c_products_google_new         AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_GOOGLE_PIXEL_NEW",
    d1.d2c_products_nothing_new        AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_NOTHING_PHONE_NEW",

    d1.d2c_products_iphone_repeat         AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_IPHONE_REPEAT",
    d1.d2c_products_samsung_repeat        AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_SAMSUNG_REPEAT",
    d1.d2c_products_other_repeat          AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_OTHER_REPEAT",
    d1.d2c_products_oneplus_repeat        AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_ONEPLUS_REPEAT",
    d1.d2c_products_google_repeat         AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_GOOGLE_PIXEL_REPEAT",
    d1.d2c_products_nothing_repeat        AS "grp6_D2C_PRODUCTWISE_Y_PRODUCT_TYPE_NOTHING_PHONE_REPEAT",

    d1.d2c_products_iphone         AS "grp7_D2C_PRODUCTWISE_Y_PRODUCT_IPHONE",
    d1.d2c_products_samsung        AS "grp7_D2C_PRODUCTWISE_Y_PRODUCT_SAMSUNG",
    d1.d2c_products_other          AS "grp7_D2C_PRODUCTWISE_Y_PRODUCT_OTHER",
    d1.d2c_products_oneplus        AS "grp7_D2C_PRODUCTWISE_Y_PRODUCT_ONEPLUS",
    d1.d2c_products_google         AS "grp7_D2C_PRODUCTWISE_Y_PRODUCT_GOOGLE_PIXEL",
    d1.d2c_products_nothing        AS "grp7_D2C_PRODUCTWISE_Y_PRODUCT_NOTHING_PHONE",

    d1.d2c_products_new          AS "grp8_D2C_PRODUCTWISE_Y_TYPE_NEW",
    d1.d2c_products_repeat       AS "grp8_D2C_PRODUCTWISE_Y_TYPE_REPEAT",
    d1.d2c_products_all          AS "D2C_PRODUCTWISE_Y_ALL"

   
from step4 d1
order by date,region;
