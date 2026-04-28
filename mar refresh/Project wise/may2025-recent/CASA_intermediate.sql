-- Social Ads

DROP TABLE IF EXISTS public.DS_project_fb;
create table public.DS_project_fb as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(spend) FILTER (WHERE project = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project = 'other'), 0) AS other
    FROM casagrand_fb_ads.casagrand_fb_cmp_attr_2024_2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_date, 'promenade', promenade FROM base
      UNION ALL SELECT campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'belair', belair FROM base
      UNION ALL SELECT campaign_date, 'other', other FROM base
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
    sum(metric) as meta_all
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_google;
create table public.DS_project_google as (
  WITH base AS (
    SELECT 
      campaign_date,campaign_type,
      COALESCE(SUM(spend) FILTER (WHERE project = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project = 'suncity_ph2'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project = 'casamia'), 0) AS casamia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project = 'estancia'), 0) AS estancia, -- change
      COALESCE(SUM(spend) FILTER (WHERE project = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project = 'caladium'), 0) AS caladium, -- change
      COALESCE(SUM(spend) FILTER (WHERE project = 'reva'), 0) AS reva, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project = 'osaka'), 0) AS osaka, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'jarvis'), 0) AS jarvis,--change
      COALESCE(SUM(spend) FILTER (WHERE project = 'promenade'), 0) AS promenade, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'southbrooke'), 0) AS southbrooke, --change
      COALESCE(SUM(spend) FILTER (WHERE project = 'chn_cluster'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project in ('belair')), 0) AS belair,--cghnage
      COALESCE(SUM(spend) FILTER (WHERE project = 'other'), 0) AS other
    FROM casagrand_gads.casagrand_gads_cmp_attr_2024_2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15'
    GROUP BY campaign_date,campaign_type
  ),
  unpivoted AS (
    SELECT campaign_type, campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'promenade', promenade FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'belair', belair FROM base
      UNION ALL SELECT campaign_type, campaign_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      CASE 
        WHEN campaign_type = 'SEARCH' then 'SEARCH'
        WHEN campaign_type = 'VIDEO' then 'VIDEO'
        WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
        WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
        WHEN campaign_type = 'DISPLAY' then 'DISPLAY'
        WHEN campaign_type = 'SMART' then 'SMART'
        ELSE 'others'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS Google_Search,
    COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video,
    COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS Google_Perf_Max,
    COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS Google_Demand_gen,
    COALESCE(SUM(CASE WHEN campaign_group = 'DISPLAY' THEN metric ELSE 0 END), 0) AS Google_DISPLAY,
    COALESCE(SUM(CASE WHEN campaign_group = 'SMART' THEN metric ELSE 0 END), 0) AS Google_smart,
    sum(metric) as google_all
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_print_ads;
create table public.DS_project_print_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'reva'), 0) AS reva,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15' and media_grp = 'print'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_date, 'promenade', promenade FROM base

      UNION ALL SELECT campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'belair', belair FROM base

      UNION ALL SELECT campaign_date, 'other', other FROM base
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

DROP TABLE IF EXISTS public.DS_project_radio_ads;
create table public.DS_project_radio_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'reva'), 0) AS reva,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15' and media_grp = 'radio'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_date, 'promenade', promenade FROM base

      UNION ALL SELECT campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'belair', belair FROM base

      UNION ALL SELECT campaign_date, 'other', other FROM base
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
    sum(metric) as radio_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_tv_ads;
create table public.DS_project_tv_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'reva'), 0) AS reva,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15' and media_grp = 'tv'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_date, 'promenade', promenade FROM base

      UNION ALL SELECT campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'belair', belair FROM base

      UNION ALL SELECT campaign_date, 'other', other FROM base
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
    sum(metric) as tv_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_ott_ads;
create table public.DS_project_ott_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'reva'), 0) AS reva,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15' and media_grp = 'ott'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_date, 'promenade', promenade FROM base

      UNION ALL SELECT campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'belair', belair FROM base

      UNION ALL SELECT campaign_date, 'other', other FROM base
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
    sum(metric) as ott_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unkown_ads;
create table public.DS_project_unkown_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'reva'), 0) AS reva,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(net_price) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,
      COALESCE(SUM(net_price) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15' and media_grp = 'unkown'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_date, 'promenade', promenade FROM base

      UNION ALL SELECT campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'belair', belair FROM base

      UNION ALL SELECT campaign_date, 'other', other FROM base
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
    sum(metric) as unkown_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS DS_online_ads;
create table DS_online_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casamia'), 0) AS casamia,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estancia'), 0) AS estancia,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'caladium'), 0) AS caladium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'reva'), 0) AS reva,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'osaka'), 0) AS osaka,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'jarvis'), 0) AS jarvis,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'promenade'), 0) AS promenade,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'southbrooke'), 0) AS southbrooke,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('belair')), 0) AS belair,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM casagrand_other_ads.casagrand_online_ads_20may2025_28jan2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15' and channel_source = 'OM'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casamia', casamia FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'estancia', estancia FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'caladium', caladium FROM base
      UNION ALL SELECT campaign_date, 'reva', reva FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'osaka', osaka FROM base
      UNION ALL SELECT campaign_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT campaign_date, 'promenade', promenade FROM base

      UNION ALL SELECT campaign_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'belair', belair FROM base

      UNION ALL SELECT campaign_date, 'other', other FROM base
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

DROP TABLE IF EXISTS public.DS_project_media_brand_ads;
create table public.DS_project_media_brand_ads as (
  WITH base AS (
    SELECT 
      campaign_date as "Date",media_grp,
      SUM(net_price) as metric
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026
    WHERE campaign_date BETWEEN '2025-05-20' AND '2026-03-15' and project_mapping = 'brand'
    GROUP BY campaign_date,media_grp
  ),
  categorized AS (
    SELECT 
      "Date",
      metric,media_grp
    FROM base
  )
  SELECT 
    "Date",
    COALESCE(SUM(CASE WHEN media_grp = 'print' THEN metric ELSE 0 END), 0) AS print_ads_brand,
    COALESCE(SUM(CASE WHEN media_grp = 'tv' THEN metric ELSE 0 END), 0) AS tv_ads_brand,
    COALESCE(SUM(CASE WHEN media_grp = 'ott' THEN metric ELSE 0 END), 0) AS ott_ads_brand,
    COALESCE(SUM(CASE WHEN media_grp = 'radio' THEN metric ELSE 0 END), 0) AS radio_ads_brand,
    COALESCE(SUM(CASE WHEN media_grp = 'unkown' THEN metric ELSE 0 END), 0) AS unkown_ads_brand
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);


-- Set1 Variables

DROP TABLE IF EXISTS public.DS_project_unique_leads;
create table public.DS_project_unique_leads as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15' and sf_lead_id != '-'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_leads
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_site_visit_leads;
CREATE table public.DS_project_unique_site_visit_leads AS(
  WITH ranked_visits AS (
      SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sf_lead_id, tl_project_mapping
            ORDER BY lead_gen_date
        ) AS rn
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE site_visit_status = 1
	  AND lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
      AND sf_lead_id <> '-'
  ),
  base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked_visits
      WHERE rn = 1       
      GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
      SUM(metric) AS unique_site_visit_leads
  FROM unpivoted
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_leads_active_inactive;
create table public.DS_project_unique_leads_active_inactive as (
  WITH ranked_visits AS (
      SELECT
          sf_lead_id,
          lead_gen_date,
          tl_project_mapping,lead_id_status,
          ROW_NUMBER() OVER (
              PARTITION BY sf_lead_id, tl_project_mapping
              ORDER BY lead_gen_date
          ) AS rn
      FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
      WHERE
          lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id <> '-'
  ),
  base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked_visits
    WHERE rn = 1
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_referral_leads;
create table public.DS_project_unique_referral_leads as (
  WITH ranked_visits AS (
      SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sf_lead_id, tl_project_mapping
            ORDER BY lead_gen_date
        ) AS rn
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE referral_status = 1 
	  AND lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
      AND sf_lead_id <> '-'
  ),
  base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_referral_leads
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);


-----------------------------------------############################ Truelift Definitions ###############################---------------------------------------------------

----------  New  ------------------

DROP TABLE IF EXISTS public.DS_project_unique_leads_TL_new;
create table public.DS_project_unique_leads_TL_new as (
    WITH ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
            ORDER BY 
                CASE 
                    WHEN lower(TL_new_lead_project_type_2) = 'new' THEN 1
                    ELSE 2
                END
        ) AS rn
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
      AND sf_lead_id != '-'
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lower(TL_new_lead_project_type_2) = 'new'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_leads_tl_new
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_site_visit_leads_TL_new;
create table public.DS_project_unique_site_visit_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15' AND sf_lead_id != '-' and site_visit_status = 1 and project_new_repeat_site_visit = 'new'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_site_visit_leads_tl_new
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_leads_active_inactive_TL_new;
create table public.DS_project_unique_leads_active_inactive_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15' AND sf_lead_id != '-' and project_new_repeat_site_visit = 'new'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS new_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS new_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_referral_leads_TL_new;
create table public.DS_project_unique_referral_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15' AND sf_lead_id != '-' and project_new_repeat_site_visit = 'new' and referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_referral_leads_tl_new
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

------------ Repeat -----------------

DROP TABLE IF EXISTS public.DS_project_unique_leads_TL_repeat;
create table public.DS_project_unique_leads_TL_repeat as (
    WITH ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
            ORDER BY 
                CASE 
                    WHEN lower(TL_repeat_lead_project_type_2) = 'repeat' THEN 1
                    ELSE 2
                END
        ) AS rn
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
      AND sf_lead_id != '-'
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lower(TL_repeat_lead_project_type_2) = 'repeat'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_leads_tl_repeat
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_site_visit_leads_TL_repeat;
create table public.DS_project_unique_site_visit_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15' AND sf_lead_id != '-' and site_visit_status = 1 and project_new_repeat_site_visit = 'repeat'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_site_visit_leads_tl_repeat
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_leads_active_inactive_TL_repeat;
create table public.DS_project_unique_leads_active_inactive_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15' AND sf_lead_id != '-' and project_new_repeat_site_visit = 'repeat'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS repeat_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS repeat_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_referral_leads_TL_repeat;
create table public.DS_project_unique_referral_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15' AND sf_lead_id != '-' and project_new_repeat_site_visit = 'repeat' and referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_referral_leads_tl_repeat
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

-----------------------------------------############################ Client Definitions ###############################---------------------------------------------------

----------  New  ------------------

DROP TABLE IF EXISTS public.DS_project_unique_leads_CASA_new;
create table public.DS_project_unique_leads_CASA_new as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'new'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_leads_CASA_new
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_site_visit_leads_CASA_new;
create table public.DS_project_unique_site_visit_leads_CASA_new as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'new' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_site_visit_leads_CASA_new
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_leads_active_inactive_CASA_new;
create table public.DS_project_unique_leads_active_inactive_CASA_new as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'new'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS casa_new_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS casa_new_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_referral_leads_CASA_new;
create table public.DS_project_unique_referral_leads_CASA_new as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'new' and referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_referral_leads_CASA_new
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

----------- Repeat ------------------------------

DROP TABLE IF EXISTS public.DS_project_unique_leads_CASA_repeat;
create table public.DS_project_unique_leads_CASA_repeat as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping)in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'repeat'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_leads_CASA_repeat
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_site_visit_leads_CASA_repeat;
create table public.DS_project_unique_site_visit_leads_CASA_repeat as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'repeat' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_site_visit_leads_CASA_repeat
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_leads_active_inactive_CASA_repeat;
create table public.DS_project_unique_leads_active_inactive_CASA_repeat as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'repeat'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_id_status, lead_gen_date, 'other', other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Project",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Project",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS casa_repeat_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS casa_repeat_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

DROP TABLE IF EXISTS public.DS_project_unique_referral_leads_CASA_repeat;
create table public.DS_project_unique_referral_leads_CASA_repeat as (
  WITH mapped AS (
        SELECT *,
            CASE 
                WHEN lead_type ilike '%new%' 
                     OR lead_type = 'Sell.do Allocated Lead' THEN 'new'
                ELSE 'repeat'
            END AS lead_bucket
        FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
        WHERE lead_gen_date BETWEEN '2025-05-20' AND '2026-03-15'
          AND sf_lead_id != '-'
    ),
    ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY sf_lead_id, lead_gen_date, tl_project_mapping
                ORDER BY 
                    CASE WHEN lead_bucket = 'new' THEN 1 ELSE 2 END
            ) AS rn
        FROM mapped
    ),
    base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casamia'), 0) AS casamia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estancia'), 0) AS estancia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'caladium'), 0) AS caladium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'reva'), 0) AS reva,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'osaka'), 0) AS osaka,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'jarvis'), 0) AS jarvis,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'promenade'), 0) AS promenade,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'southbrooke'), 0) AS southbrooke,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping)in ('belair')), 0) AS belair,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM ranked
    WHERE rn = 1 and lead_bucket = 'repeat' and referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casamia', casamia FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'estancia', estancia FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'caladium', caladium FROM base
      UNION ALL SELECT lead_gen_date, 'reva', reva FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'osaka', osaka FROM base
      UNION ALL SELECT lead_gen_date, 'jarvis', jarvis FROM base
      UNION ALL SELECT lead_gen_date, 'promenade', promenade FROM base

      UNION ALL SELECT lead_gen_date, 'southbrooke', southbrooke FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'belair', belair FROM base

      UNION ALL SELECT lead_gen_date, 'other', other FROM base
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
    sum(metric) as unique_referral_leads_CASA_repeat
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);