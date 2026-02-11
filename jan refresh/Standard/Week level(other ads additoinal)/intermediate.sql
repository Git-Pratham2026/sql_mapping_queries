----------------- OTHER ADS DATA ----------------------------

DROP TABLE IF EXISTS DS_btl_spends_week;
create table DS_btl_spends_week as (
  WITH merged as (
    select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,btl_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(weeks, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,btl_ach_gross_value_cr as spend from casagrand_other_ads.casagrand_ads_20may2025_06jan2026
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2025-12-31' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT week_date, 'Chennai', Chennai FROM base
    UNION ALL SELECT week_date, 'Pune', Pune FROM base
    UNION ALL SELECT week_date, 'Hyderabad', Hyderabad FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    sum(metric) as btl_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_media_spends_week;
create table DS_media_spends_week as (
  with merged as (
    select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,media_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
    UNION ALL
    select (date_trunc('week', campaign_date - INTERVAL '1 days') + INTERVAL '1 days')::date as week_date,geo_location as region,net_price as spend from casagrand_other_ads.CASAGRAND_RADIO_ADS_30MAY2025_31JAN2026
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('BLR','BANGALORE')), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN','CHENNAI')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN','PUNE')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD','HYDERABAD')), 0) AS Hyderabad,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('DUBAI','ABU DHABI','SINGAPORE')), 0) AS NRI
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2025-12-31' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT week_date, 'Chennai', Chennai FROM base
    UNION ALL SELECT week_date, 'Pune', Pune FROM base
    UNION ALL SELECT week_date, 'Hyderabad', Hyderabad FROM base
    UNION ALL SELECT week_date, 'NRI', NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    sum(metric) as media_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


-- -- DO NOT ADD ONLINE AS MAY2024 TO MAY2025 CANNOT BE SEPERATED AS 'OM', ALL THE SPENDS ARE MERGED
-- DROP TABLE IF EXISTS DS_online_spends_week;
-- create table DS_online_spends_week as (
--   with merged as (
--     select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,online_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
--     UNION ALL
--     select (DATE '2025-05-20' + ((regexp_replace(weeks, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,online_ach_gross_value_cr as spend from casagrand_other_ads.casagrand_ads_20may2025_06jan2026
--   ),
--   base AS (
--     SELECT 
--       week_date,
--       COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
--       COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
--       COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
--       COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
--     FROM merged
--     WHERE week_date BETWEEN '2024-01-01' AND '2025-12-31' 
--     GROUP BY week_date
--   ),
--   unpivoted AS (
--     SELECT week_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
--     UNION ALL SELECT week_date, 'Chennai', Chennai FROM base
--     UNION ALL SELECT week_date, 'Pune', Pune FROM base
--     UNION ALL SELECT week_date, 'Hyderabad', Hyderabad FROM base
--   ),
--   categorized AS (
--     SELECT 
--       "Date",
--       "Geo",
--       metric
--     FROM unpivoted
--   )
--   SELECT 
--     "Date",
--     "Geo",
--     sum(metric) as online_spends
--   FROM categorized
--   GROUP BY "Date", "Geo"
--   ORDER BY "Date", "Geo"
-- );

DROP TABLE IF EXISTS DS_others_spends_week;
create table DS_others_spends_week as (
  with merged as (
    select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,others_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(weeks, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,others_ach_gross_value_cr as spend from casagrand_other_ads.casagrand_ads_20may2025_06jan2026
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2025-12-31' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT week_date, 'Chennai', Chennai FROM base
    UNION ALL SELECT week_date, 'Pune', Pune FROM base
    UNION ALL SELECT week_date, 'Hyderabad', Hyderabad FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    sum(metric) as others_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_print_spends_week;
create table DS_print_spends_week as (
  with merged as (
    select (date_trunc('week', campaign_date - INTERVAL '1 days') + INTERVAL '1 days')::date as week_date,geo_location as region,net_price as spend from casagrand_other_ads.casagrand_print_ads_15oct2024_26may2025
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(weeks, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,print_ad_ach_gross_value_cr as spend from casagrand_other_ads.casagrand_ads_20may2025_06jan2026
	where weeks not in ('WEEK 01','WEEK 02')
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('BLR','BANGALORE')), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN','CHENNAI','REST OF CHENNAI')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD','HYDERABAD')), 0) AS Hyderabad,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('DUBAI')), 0) AS NRI
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2025-12-31' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT week_date, 'Chennai', Chennai FROM base
    UNION ALL SELECT week_date, 'Pune', Pune FROM base
    UNION ALL SELECT week_date, 'Hyderabad', Hyderabad FROM base
    UNION ALL SELECT week_date, 'NRI', NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    sum(metric) as print_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_property_portal_spends_week;
create table DS_property_portal_spends_week as (
  with merged as (
    select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,property_portal_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(weeks, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,property_portal_ach_gross_value_cr as spend from casagrand_other_ads.casagrand_ads_20may2025_06jan2026
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2025-12-31' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT week_date, 'Chennai', Chennai FROM base
    UNION ALL SELECT week_date, 'Pune', Pune FROM base
    UNION ALL SELECT week_date, 'Hyderabad', Hyderabad FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    sum(metric) as property_portal_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);