create table public.weekly_ads_data as (with step1 AS (
  SELECT
    COALESCE(d1."Date", d2."Date") AS date,
    COALESCE(d1."Project", d2."Project") AS "Project",
    COALESCE(d2.btl_spends, 0) AS btl_spends,
    COALESCE(d1.media_spends, 0) AS media_spends
  FROM DS_media_spends_week d1
  FULL OUTER JOIN DS_btl_spends_week d2
    ON d1."Date" = d2."Date" AND d1."Project" = d2."Project"
),

step2 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1."Project", d2."Project") AS "Project",
    d1.btl_spends,
    d1.media_spends,
    COALESCE(d2.other_spends, 0) AS other_spends
  FROM step1 d1
  FULL OUTER JOIN DS_other_spends_week d2
    ON d1.date = d2."Date" AND d1."Project" = d2."Project"
),

step3 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1."Project", d2."Project") AS "Project",
    d1.btl_spends,
    d1.media_spends,
    d1.other_spends,
    COALESCE(d2.property_portal_spends, 0) AS property_portal_spends,
    COALESCE(d3.print_spends, 0) AS print_spends,
    COALESCE(d4.online_spends, 0) AS online_spends,
    COALESCE(d5.referral_spends, 0) AS referral_spends,
    COALESCE(d6.channel_partner_spends, 0) AS channel_partner_spends
  FROM step2 d1
  FULL OUTER JOIN DS_property_portal_spends_week d2
    ON d1.date = d2."Date" AND d1."Project" = d2."Project"
  FULL OUTER JOIN DS_print_spends_week d3
    ON d1.date = d3."Date" AND d1."Project" = d3."Project"
  FULL OUTER JOIN DS_online_spends_week d4
    ON d1.date = d4."Date" AND d1."Project" = d4."Project"
  FULL OUTER JOIN DS_referral_spends_week d5
    ON d1.date = d5."Date" AND d1."Project" = d5."Project"
  FULL OUTER JOIN DS_channel_partner_spends_week d6
    ON d1.date = d6."Date" AND d1."Project" = d6."Project"
)

SELECT 
	date,"Project" as "Project",
    btl_spends                            AS "grp6_BTL_ADS_Y_BTL_SPENDS",
    MEDIA_spends                          AS "grp7_MEDIA_ADS_Y_MEDIA_SPENDS",
    OTHER_spends                         AS "grp8_OTHER_ADS_Y_OTHER_SPENDS",
    PROPERTY_PORTAL_spends                AS "grp9_PROPERTY_PORTAL_ADS_Y_PROPERTY_PORTAL_SPENDS",
    PRINT_spends                         AS "grp10_PRINT_ADS_Y_PRINT_SPENDS",
    ONLINE_spends                         AS "grp11_ONLINE_ADS_Y_ONLINE_SPENDS",
    REFERRAL_spends                         AS "grp12_REFERRAL_ADS_Y_REFERRAL_SPENDS",
    CHANNEL_PARTNER_spends                         AS "grp12_CHANNEL_PARTNER_ADS_Y_CHANNEL_PARTNER_SPENDS"
FROM step3
order by "Project",date)