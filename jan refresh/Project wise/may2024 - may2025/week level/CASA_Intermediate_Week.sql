----------------- OTHER ADS DATA ----------------------------

DROP TABLE IF EXISTS DS_btl_spends_week;
create table DS_btl_spends_week as (
  WITH merged as (
    select project_mapping, (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,btl_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casablanca'), 0) AS casablanca,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cloud9'), 0) AS cloud9,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'selenia'), 0) AS selenia,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flamingo'), 0) AS flamingo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'amor'), 0) AS amor,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estilo'), 0) AS estilo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'vivacity'), 0) AS vivacity,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'linore'), 0) AS linore,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('trio')), 0) AS trio,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2024-05-14' AND '2025-05-19' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'selenia', selenia FROM base
      UNION ALL SELECT week_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'amor', amor FROM base
      UNION ALL SELECT week_date, 'estilo', estilo FROM base
      UNION ALL SELECT week_date, 'vivacity', vivacity FROM base

      UNION ALL SELECT week_date, 'linore', linore FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'trio', trio FROM base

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

DROP TABLE IF EXISTS DS_media_spends_week;
create table DS_media_spends_week as (
  with merged as (
    select project_mapping, (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,media_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025

  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casablanca'), 0) AS casablanca,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cloud9'), 0) AS cloud9,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'selenia'), 0) AS selenia,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flamingo'), 0) AS flamingo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'amor'), 0) AS amor,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estilo'), 0) AS estilo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'vivacity'), 0) AS vivacity,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'linore'), 0) AS linore,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('trio')), 0) AS trio,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2024-05-14' AND '2025-05-19' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'selenia', selenia FROM base
      UNION ALL SELECT week_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'amor', amor FROM base
      UNION ALL SELECT week_date, 'estilo', estilo FROM base
      UNION ALL SELECT week_date, 'vivacity', vivacity FROM base

      UNION ALL SELECT week_date, 'linore', linore FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'trio', trio FROM base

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

DROP TABLE IF EXISTS DS_others_spends_week;
create table DS_others_spends_week as (
  with merged as (
    select project_mapping, (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,others_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025

  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casablanca'), 0) AS casablanca,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cloud9'), 0) AS cloud9,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'selenia'), 0) AS selenia,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flamingo'), 0) AS flamingo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'amor'), 0) AS amor,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estilo'), 0) AS estilo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'vivacity'), 0) AS vivacity,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'linore'), 0) AS linore,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('trio')), 0) AS trio,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2024-05-14' AND '2025-05-19' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'selenia', selenia FROM base
      UNION ALL SELECT week_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'amor', amor FROM base
      UNION ALL SELECT week_date, 'estilo', estilo FROM base
      UNION ALL SELECT week_date, 'vivacity', vivacity FROM base

      UNION ALL SELECT week_date, 'linore', linore FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'trio', trio FROM base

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
    sum(metric) as others_spends
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);



DROP TABLE IF EXISTS DS_property_portal_spends_week;
create table DS_property_portal_spends_week as (
  with merged as (
    select project_mapping, (DATE '2024-05-14' + ((regexp_replace(week, '[^0-9]', '', 'g')::int - 1)* INTERVAL '7 days'))::date as week_date,region,property_portal_spends as spend from casagrand_other_ads.casagrand_ads_15may2024_20may2025
  ),
  base AS (
    SELECT 
      week_date,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'suncity'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'casablanca'), 0) AS casablanca,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cloud9'), 0) AS cloud9,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'selenia'), 0) AS selenia,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'flamingo'), 0) AS flamingo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'amor'), 0) AS amor,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'estilo'), 0) AS estilo,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'vivacity'), 0) AS vivacity,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'linore'), 0) AS linore,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'cluster_chn'), 0) AS cluster_chn,

      COALESCE(SUM(spend) FILTER (WHERE project_mapping in ('trio')), 0) AS trio,
      COALESCE(SUM(spend) FILTER (WHERE project_mapping = 'other'), 0) AS other
    FROM merged
    WHERE week_date BETWEEN '2024-05-14' AND '2025-05-19' 
    GROUP BY week_date
  ),
  unpivoted AS (
    SELECT week_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT week_date, 'suncity', suncity FROM base
      UNION ALL SELECT week_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT week_date, 'flagship', flagship FROM base
      UNION ALL SELECT week_date, 'majestica', majestica FROM base
      UNION ALL SELECT week_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT week_date, 'primrose', primrose FROM base
      UNION ALL SELECT week_date, 'elysium', elysium FROM base
      UNION ALL SELECT week_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT week_date, 'massimo', massimo FROM base
      UNION ALL SELECT week_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT week_date, 'aria', aria FROM base
      UNION ALL SELECT week_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT week_date, 'evon', evon FROM base
      UNION ALL SELECT week_date, 'selenia', selenia FROM base
      UNION ALL SELECT week_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT week_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT week_date, 'amor', amor FROM base
      UNION ALL SELECT week_date, 'estilo', estilo FROM base
      UNION ALL SELECT week_date, 'vivacity', vivacity FROM base

      UNION ALL SELECT week_date, 'linore', linore FROM base
      UNION ALL SELECT week_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT week_date, 'trio', trio FROM base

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