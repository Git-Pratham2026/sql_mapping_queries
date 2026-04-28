----------------- OTHER ADS DATA ----------------------------

DROP TABLE IF EXISTS DS_channel_partner_spends_week;
create table DS_channel_partner_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db/100 as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'CHANNEL PARTNER'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base
      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base
      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as channel_partner_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_referral_spends_week;
create table DS_referral_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db/100 as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'REFERRAL'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base

      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base

      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as referral_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_online_spends_week;
create table DS_online_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_spend_without_gst_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where sub_source = 'OM'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base

      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base

      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as online_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_print_spends_week;
create table DS_print_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db/12 as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'PRINT AD'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base

      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base

      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as print_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_other_spends_week;
create table DS_other_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db/100 as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'OTHERS'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base

      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base

      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as other_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_property_portal_spends_week;
create table DS_property_portal_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db/100 as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'PROPERTY PORTAL'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base

      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base

      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as property_portal_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_media_spends_week;
create table DS_media_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_spend_without_gst_db as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'MEDIA'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base

      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base

      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as media_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_btl_spends_week;
create table DS_btl_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2025-05-20' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,ach_gross_value_db/100 as spend from casagrand_other_ads.casagrand_ads_20may2025_30mar2026 where source = 'BTL'
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2025-05-20' AND '2026-03-15' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casamia', casamia FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'estancia', estancia FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'caladium', caladium FROM base
      UNION ALL SELECT week_date, 'reva', reva FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'osaka', osaka FROM base
      UNION ALL SELECT week_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT week_date, 'promenade', promenade FROM base

      UNION ALL SELECT week_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'belair', belair FROM base

      UNION ALL SELECT week_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    sum(metric) as btl_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);
