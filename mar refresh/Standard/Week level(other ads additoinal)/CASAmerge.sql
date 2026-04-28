create table weekly_ads_data as (with step1 AS (
  SELECT
    COALESCE(d1."Date", d2."Date") AS date,
    COALESCE(d1."Geo", d2."Geo") AS region,
    COALESCE(d2.btl_spends, 0) AS btl_spends,
    COALESCE(d1.media_spends, 0) AS media_spends
  FROM DS_media_spends_week d1
  FULL OUTER JOIN DS_btl_spends_week d2
    ON d1."Date" = d2."Date" AND d1."Geo" = d2."Geo"
),

step2 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.btl_spends,
    d1.media_spends,
    COALESCE(d2.online_spends, 0) AS online_spends
  FROM step1 d1
  FULL OUTER JOIN DS_online_spends_week d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step3 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.btl_spends,
    d1.media_spends,
    d1.online_spends,
    COALESCE(d2.others_spends, 0) AS others_spends
  FROM step2 d1
  FULL OUTER JOIN DS_others_spends_week d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step4 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.btl_spends,
    d1.media_spends,
    d1.online_spends,
    d1.others_spends,
    COALESCE(d2.print_spends, 0) AS print_spends
  FROM step3 d1
  FULL OUTER JOIN DS_print_spends_week d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step5 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.btl_spends,
    d1.media_spends,
    d1.online_spends,
    d1.others_spends,
    d1.print_spends,
    COALESCE(d2.property_portal_spends, 0) AS property_portal_spends
  FROM step4 d1
  FULL OUTER JOIN DS_property_portal_spends_week d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step6 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.btl_spends,
    d1.media_spends,
    d1.online_spends,
    d1.others_spends,
    d1.print_spends,
    d1.property_portal_spends,
    COALESCE(d2.referral_spends, 0) AS referral_spends
  FROM step5 d1
  FULL OUTER JOIN DS_referral_spends_week d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
)

SELECT 
	date,region as geo,
    btl_spends                            AS "grp6_BTL_ADS_Y_BTL_SPENDS",
     MEDIA_spends                          AS "grp7_MEDIA_ADS_Y_MEDIA_SPENDS",
     ONLINE_spends                         AS "grp8_ONLINE_ADS_Y_ONLINE_SPENDS",
    OTHERS_spends                         AS "grp9_OTHERS_ADS_Y_OTHERS_SPENDS",
     PRINT_spends                          AS "grp10_PRINT_ADS_Y_PRINT_SPENDS",
    PROPERTY_PORTAL_spends                AS "grp11_PROPERTY_PORTAL_ADS_Y_PROPERTY_PORTAL_SPENDS",
    referral_spends                AS "grp12_REFERRAL_ADS_Y_REFERRAL_SPENDS"
    
FROM step6
order by region,date);