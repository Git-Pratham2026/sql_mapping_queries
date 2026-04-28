DROP TABLE IF EXISTS DS_btl_spends_week;
create table DS_btl_spends_week as (
  WITH merged as (
    select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,btl_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'BTL'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2026-03-15' 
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
    select (date_trunc('week', campaign_date - INTERVAL '1 days') + INTERVAL '1 days')::date as week_date,geo_location as region,net_price as spend from casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026 where media_grp in ('radio','tv') and campaign_date < '2025-05-20'
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'MEDIA'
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
    WHERE week_date BETWEEN '2024-01-01' AND '2026-03-15' 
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

DROP TABLE IF EXISTS DS_others_spends_week;
create table DS_others_spends_week as (
  with merged as (
    select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,others_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'OTHERS'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2026-03-15' 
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
    select (date_trunc('week', campaign_date - INTERVAL '1 days') + INTERVAL '1 days')::date as week_date,geo_location as region,net_price as spend from casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026 where media_grp = 'print' and campaign_date < '2025-05-20'
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'PRINT AD'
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
    WHERE week_date BETWEEN '2024-01-01' AND '2026-03-15' 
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
    select (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'PROPERTY PORTAL'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2026-03-15' 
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

DROP TABLE IF EXISTS DS_referral_spends_week;
create table DS_referral_spends_week as (
  WITH merged as (
    select (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,referral_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
    UNION ALL
    select (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'REFERRAL'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2026-03-15' 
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
    sum(metric) as referral_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_online_spends_week;
create table DS_online_spends_week as (
  WITH merged as (
    select (date_trunc('week', campaign_date - INTERVAL '1 days') + INTERVAL '1 days')::date as week_date,region as region,spend as spend from casagrand_other_ads.casagrand_online_ads_20may2025_28jan2026 where channel_source = 'OM' and campaign_date < '2025-05-20'
    union all
    select (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where sub_source = 'OM'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('CHN')), 0) AS Chennai,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('HYD')), 0) AS Hyderabad
    FROM merged
    WHERE week_date BETWEEN '2024-01-01' AND '2026-03-15' 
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
    sum(metric) as online_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);