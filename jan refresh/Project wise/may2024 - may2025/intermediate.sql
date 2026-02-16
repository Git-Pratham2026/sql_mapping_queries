-- Social Ads


create table DS_project_fb as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(spend) FILTER (WHERE project = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project = 'suncity'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project = 'casablanca'), 0) AS casablanca,
      COALESCE(SUM(spend) FILTER (WHERE project = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project = 'cloud9'), 0) AS cloud9,
      COALESCE(SUM(spend) FILTER (WHERE project = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project = 'selenia'), 0) AS selenia,
      COALESCE(SUM(spend) FILTER (WHERE project = 'flamingo'), 0) AS flamingo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project = 'amor'), 0) AS amor,
      COALESCE(SUM(spend) FILTER (WHERE project = 'estilo'), 0) AS estilo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'vivacity'), 0) AS vivacity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'laurels'), 0) AS laurels,
      COALESCE(SUM(spend) FILTER (WHERE project = 'linore'), 0) AS linore,
      COALESCE(SUM(spend) FILTER (WHERE project = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project = 'elinor'), 0) AS elinor,
      COALESCE(SUM(spend) FILTER (WHERE project = 'other'), 0) AS other
    FROM casagrand_fb_ads.casagrand_fb_cmp_attr_2024_2026
    WHERE campaign_date BETWEEN '2024-05-14' AND '2025-05-20'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'selenia', selenia FROM base
      UNION ALL SELECT campaign_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'amor', amor FROM base
      UNION ALL SELECT campaign_date, 'estilo', estilo FROM base
      UNION ALL SELECT campaign_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT campaign_date, 'laurels', laurels FROM base
      UNION ALL SELECT campaign_date, 'linore', linore FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'elinor', elinor FROM base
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

create table DS_project_google as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(spend) FILTER (WHERE project = 'mercury'), 0) AS mercury,
      COALESCE(SUM(spend) FILTER (WHERE project = 'suncity'), 0) AS suncity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'holachennai'), 0) AS holachennai,
      COALESCE(SUM(spend) FILTER (WHERE project = 'flagship'), 0) AS flagship,
      COALESCE(SUM(spend) FILTER (WHERE project = 'majestica'), 0) AS majestica,
      COALESCE(SUM(spend) FILTER (WHERE project = 'casablanca'), 0) AS casablanca,
      COALESCE(SUM(spend) FILTER (WHERE project = 'primrose'), 0) AS primrose,
      COALESCE(SUM(spend) FILTER (WHERE project = 'elysium'), 0) AS elysium,
      COALESCE(SUM(spend) FILTER (WHERE project = 'firstcity'), 0) AS firstcity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'massimo'), 0) AS massimo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'frenchtown'), 0) AS frenchtown,
      COALESCE(SUM(spend) FILTER (WHERE project = 'aria'), 0) AS aria,
      COALESCE(SUM(spend) FILTER (WHERE project = 'cloud9'), 0) AS cloud9,
      COALESCE(SUM(spend) FILTER (WHERE project = 'evon'), 0) AS evon,
      COALESCE(SUM(spend) FILTER (WHERE project = 'selenia'), 0) AS selenia,
      COALESCE(SUM(spend) FILTER (WHERE project = 'flamingo'), 0) AS flamingo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'madelyn'), 0) AS madelyn,
      COALESCE(SUM(spend) FILTER (WHERE project = 'amor'), 0) AS amor,
      COALESCE(SUM(spend) FILTER (WHERE project = 'estilo'), 0) AS estilo,
      COALESCE(SUM(spend) FILTER (WHERE project = 'vivacity'), 0) AS vivacity,
      COALESCE(SUM(spend) FILTER (WHERE project = 'laurels'), 0) AS laurels,
      COALESCE(SUM(spend) FILTER (WHERE project = 'linore'), 0) AS linore,
      COALESCE(SUM(spend) FILTER (WHERE project = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(SUM(spend) FILTER (WHERE project = 'elinor'), 0) AS elinor,
      COALESCE(SUM(spend) FILTER (WHERE project = 'other'), 0) AS other
    FROM casagrand_gads.casagrand_gads_cmp_attr_2024_2026
    WHERE campaign_date BETWEEN '2024-05-14' AND '2025-05-20'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT campaign_date, 'suncity', suncity FROM base
      UNION ALL SELECT campaign_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT campaign_date, 'flagship', flagship FROM base
      UNION ALL SELECT campaign_date, 'majestica', majestica FROM base
      UNION ALL SELECT campaign_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT campaign_date, 'primrose', primrose FROM base
      UNION ALL SELECT campaign_date, 'elysium', elysium FROM base
      UNION ALL SELECT campaign_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT campaign_date, 'massimo', massimo FROM base
      UNION ALL SELECT campaign_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT campaign_date, 'aria', aria FROM base
      UNION ALL SELECT campaign_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT campaign_date, 'evon', evon FROM base
      UNION ALL SELECT campaign_date, 'selenia', selenia FROM base
      UNION ALL SELECT campaign_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT campaign_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT campaign_date, 'amor', amor FROM base
      UNION ALL SELECT campaign_date, 'estilo', estilo FROM base
      UNION ALL SELECT campaign_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT campaign_date, 'laurels', laurels FROM base
      UNION ALL SELECT campaign_date, 'linore', linore FROM base
      UNION ALL SELECT campaign_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT campaign_date, 'elinor', elinor FROM base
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
    sum(metric) as google_all
  FROM categorized
  GROUP BY "Date", "Project"
  ORDER BY "Date", "Project"
);

-- Set1 Variables

create table DS_project_unique_leads as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

CREATE table DS_project_unique_site_visit_leads AS(
  WITH ranked_visits AS (
      SELECT
          sf_lead_id,
          lead_gen_date,
          tl_project_mapping,
          ROW_NUMBER() OVER (
              PARTITION BY sf_lead_id
              ORDER BY lead_gen_date
          ) AS rn
      FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
      WHERE
          lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20'
          AND sf_lead_id <> '-'
          AND site_visit_date IS NOT NULL
  ),
  base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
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
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_leads_active_inactive as (
  WITH ranked_visits AS (
      SELECT
          sf_lead_id,
          lead_gen_date,
          tl_project_mapping,lead_id_status,
          ROW_NUMBER() OVER (
              PARTITION BY sf_lead_id
              ORDER BY lead_gen_date
          ) AS rn
      FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
      WHERE
          lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20'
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
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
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
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elinor', elinor FROM base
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


-----------------------------------------############################ Truelift Definitions ###############################---------------------------------------------------

----------  New  ------------------


create table DS_project_unique_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and TL_new_lead_type = 'new'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_site_visit_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and TL_new_lead_type = 'new' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_leads_active_inactive_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and TL_new_lead_type = 'new'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elinor', elinor FROM base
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

------------ Repeat -----------------


create table DS_project_unique_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and TL_new_lead_type = 'repeat'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_site_visit_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and TL_new_lead_type = 'repeat' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_leads_active_inactive_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and TL_new_lead_type = 'repeat'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elinor', elinor FROM base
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

-----------------------------------------############################ Client Definitions ###############################---------------------------------------------------

----------  New  ------------------


create table DS_project_unique_leads_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead')
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_site_visit_leads_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead') and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_leads_active_inactive_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead')
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elinor', elinor FROM base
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

----------- Repeat ------------------------------


create table DS_project_unique_leads_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%')
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_site_visit_leads_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%') and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_gen_date, 'elinor', elinor FROM base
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

create table DS_project_unique_leads_active_inactive_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'mercury'), 0) AS mercury,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'suncity'), 0) AS suncity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'holachennai'), 0) AS holachennai,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flagship'), 0) AS flagship,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'majestica'), 0) AS majestica,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'casablanca'), 0) AS casablanca,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'primrose'), 0) AS primrose,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elysium'), 0) AS elysium,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'firstcity'), 0) AS firstcity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'massimo'), 0) AS massimo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'frenchtown'), 0) AS frenchtown,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'aria'), 0) AS aria,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cloud9'), 0) AS cloud9,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'evon'), 0) AS evon,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'selenia'), 0) AS selenia,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'flamingo'), 0) AS flamingo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'madelyn'), 0) AS madelyn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'amor'), 0) AS amor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'estilo'), 0) AS estilo,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'vivacity'), 0) AS vivacity,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'laurels'), 0) AS laurels,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'linore'), 0) AS linore,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'cluster_chn'), 0) AS cluster_chn,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'elinor'), 0) AS elinor,
      COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE lower(tl_project_mapping) = 'other'), 0) AS other
    FROM casagrand_leads.casagrand_leads_jan2024_22dec2025
    WHERE lead_gen_date BETWEEN '2024-05-14' AND '2025-05-20' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%')
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'mercury' AS "Project", mercury AS metric FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'suncity', suncity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'holachennai', holachennai FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flagship', flagship FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'majestica', majestica FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'casablanca', casablanca FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'primrose', primrose FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elysium', elysium FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'firstcity', firstcity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'massimo', massimo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'frenchtown', frenchtown FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'aria', aria FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cloud9', cloud9 FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'evon', evon FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'selenia', selenia FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'flamingo', flamingo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'madelyn', madelyn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'amor', amor FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'estilo', estilo FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'vivacity', vivacity FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'laurels', laurels FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'linore', linore FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'cluster_chn', cluster_chn FROM base
      UNION ALL SELECT lead_id_status, lead_gen_date, 'elinor', elinor FROM base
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