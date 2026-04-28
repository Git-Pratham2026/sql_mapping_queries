-- Social Ads

DROP TABLE IF EXISTS DS_fb;
create table DS_fb as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('Tamil Nadu')), 0) AS Chennai,
      -- COALESCE(SUM(spend) FILTER (WHERE region = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('Maharashtra')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana')), 0) AS Hyderabad,
      COALESCE(SUM(spend) FILTER (WHERE country != 'IN'), 0) AS NRI
    FROM casagrand_fb_ads.casagrand_fb_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', NRI FROM base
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
    sum(metric) as meta_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_gads;
CREATE table DS_gads AS (
  WITH geo_data AS (
    SELECT 
      campaign_date,
      campaign_type,
      spend,
      geo_country,
      COALESCE(geo_state, geo_region) AS region
    FROM casagrand_gads.casagrand_gads_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15'
  ),
  base AS (
    SELECT 
      campaign_date,
      campaign_type,
      COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('Tamil Nadu')), 0) AS Chennai,
      -- COALESCE(SUM(spend) FILTER (WHERE region = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('Maharashtra')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana','Andhra Pradesh')), 0) AS Hyderabad,
      COALESCE(SUM(spend) FILTER (WHERE geo_country != 'India'), 0) AS NRI
    FROM geo_data
    GROUP BY campaign_date, campaign_type
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", campaign_type, Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', campaign_type, Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', campaign_type, Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', campaign_type, Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', campaign_type, Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', campaign_type, Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', campaign_type, NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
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
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS Google_Search,
    COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video,
    COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS Google_Perf_Max,
    COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS Google_Demand_gen,
    COALESCE(SUM(CASE WHEN campaign_group = 'DISPLAY' THEN metric ELSE 0 END), 0) AS Google_DISPLAY,
    COALESCE(SUM(CASE WHEN campaign_group = 'SMART' THEN metric ELSE 0 END), 0) AS Google_smart,
    sum(metric) as google_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_print_ads;
create table DS_print_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'BANGALORE'), 0) AS Karnataka,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('CHENNAI','REST OF CHENNAI')), 0) AS Chennai,
      -- COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('PUNE')), 0) AS Pune,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('HYDERABAD')), 0) AS Hyderabad,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('DUBAI', 'ABU DHABI', 'SINGAPORE')), 0) AS NRI
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15' and media_grp = 'print'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', NRI FROM base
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

DROP TABLE IF EXISTS DS_radio_ads;
create table DS_radio_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'BANGALORE'), 0) AS Karnataka,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('CHENNAI','REST OF CHENNAI')), 0) AS Chennai,
      -- COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('PUNE')), 0) AS Pune,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('HYDERABAD')), 0) AS Hyderabad,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('DUBAI', 'ABU DHABI', 'SINGAPORE')), 0) AS NRI
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026 
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15' and media_grp = 'radio'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', NRI FROM base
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
    sum(metric) as radio_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_tv_ads;
create table DS_tv_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'BANGALORE'), 0) AS Karnataka,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('CHENNAI','REST OF CHENNAI')), 0) AS Chennai,
      -- COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('PUNE')), 0) AS Pune,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('HYDERABAD')), 0) AS Hyderabad,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('DUBAI', 'ABU DHABI', 'SINGAPORE')), 0) AS NRI
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026 
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15' and media_grp = 'tv'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', NRI FROM base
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
    sum(metric) as tv_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_ott_ads;
create table DS_ott_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'BANGALORE'), 0) AS Karnataka,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('CHENNAI','REST OF CHENNAI')), 0) AS Chennai,
      -- COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('PUNE')), 0) AS Pune,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('HYDERABAD')), 0) AS Hyderabad,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('DUBAI', 'ABU DHABI', 'SINGAPORE')), 0) AS NRI
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026 
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15' and media_grp = 'ott'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', NRI FROM base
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
    sum(metric) as ott_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unkown_ads;
create table DS_unkown_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'BANGALORE'), 0) AS Karnataka,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('CHENNAI','REST OF CHENNAI')), 0) AS Chennai,
      -- COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('PUNE')), 0) AS Pune,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('HYDERABAD')), 0) AS Hyderabad,
      COALESCE(SUM(net_price) FILTER (WHERE UPPER(TRIM(geo_location)) IN ('DUBAI', 'ABU DHABI', 'SINGAPORE')), 0) AS NRI
    FROM casagrand_other_ads.casagrand_media_spends_15oct2024_jan2026 
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15' and media_grp = 'unkown'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', NRI FROM base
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
    sum(metric) as unkown_spends
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_online_ads;
create table DS_online_ads as (
  WITH base AS (
    SELECT 
      campaign_date,
      COALESCE(SUM(spend) FILTER (WHERE UPPER(TRIM(REGION)) = 'BLR'), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE UPPER(TRIM(REGION)) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(SUM(spend) FILTER (WHERE UPPER(TRIM(REGION)) = 'Kerala'), 0) AS Coimbatore,
      COALESCE(SUM(spend) FILTER (WHERE UPPER(TRIM(REGION)) IN ('PUN')), 0) AS Pune,
      COALESCE(SUM(spend) FILTER (WHERE UPPER(TRIM(REGION)) IN ('HYD')), 0) AS Hyderabad,
      COALESCE(SUM(spend) FILTER (WHERE UPPER(TRIM(REGION)) IN ('DUBAI')), 0) AS NRI
    FROM casagrand_other_ads.casagrand_online_ads_20may2025_28jan2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-03-15' and channel_source = 'OM'
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
    UNION ALL SELECT campaign_date, 'Chennai', Chennai FROM base
    -- UNION ALL SELECT campaign_date, 'Coimbatore', Coimbatore FROM base
    UNION ALL SELECT campaign_date, 'Pune', Pune FROM base
    UNION ALL SELECT campaign_date, 'Hyderabad', Hyderabad FROM base
    -- UNION ALL SELECT campaign_date, 'Dubai', Dubai FROM base
    UNION ALL SELECT campaign_date, 'NRI', NRI FROM base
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

-- Set1 Variables

DROP TABLE IF EXISTS DS_unique_leads;
create table DS_unique_leads as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_project;
create table DS_unique_leads_project as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,lead_gen_date,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,lead_gen_date,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,lead_gen_date,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,lead_gen_date,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,lead_gen_date,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,lead_gen_date,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,lead_gen_date,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as enquired_project_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_site_visit_leads;
CREATE TABLE DS_unique_site_visit_leads AS(
  WITH ranked_visits AS (
      SELECT
          sf_lead_id,
          lead_gen_date,
          region,
          ROW_NUMBER() OVER (
              PARTITION BY sf_lead_id
              ORDER BY lead_gen_date
          ) AS rn
      FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
      WHERE
          lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15'
          AND sf_lead_id <> '-'
          AND site_visit_status = 1
  ),
  base AS (
      SELECT 
          lead_gen_date,
          COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
          COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE UPPER(region) = 'CHN'), 0) AS Chennai,
          COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE UPPER(region) = 'PUNE'), 0) AS Pune,
          COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE UPPER(region) = 'HYD'), 0) AS Hyderabad,
          COALESCE(COUNT(DISTINCT sf_lead_id) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
      FROM ranked_visits
      WHERE rn = 1       
      GROUP BY lead_gen_date
  ),
  unpivoted AS (
      SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'Chennai', Chennai FROM base
      UNION ALL SELECT lead_gen_date, 'Pune', Pune FROM base
      UNION ALL SELECT lead_gen_date, 'Hyderabad', Hyderabad FROM base
      UNION ALL SELECT lead_gen_date, 'NRI', NRI FROM base
  )
  SELECT
      "Date",
      "Geo",
      SUM(metric) AS unique_site_visit_leads
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_project_site_visit_leads;
CREATE TABLE DS_unique_project_site_visit_leads AS(
  WITH ranked_visits AS (
      SELECT
          sf_lead_id,
          lead_gen_date,
          region,
          enquired_project,
          ROW_NUMBER() OVER (
              PARTITION BY sf_lead_id,enquired_project
              ORDER BY lead_gen_date
          ) AS rn
      FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
      WHERE
          lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15'
          AND sf_lead_id <> '-'
          AND site_visit_status = 1
  ),
  base AS (
      SELECT 
          lead_gen_date,
          COALESCE(COUNT(DISTINCT (sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
          COALESCE(COUNT(DISTINCT (sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CHN'), 0) AS Chennai,
          COALESCE(COUNT(DISTINCT (sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'PUNE'), 0) AS Pune,
          COALESCE(COUNT(DISTINCT (sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'HYD'), 0) AS Hyderabad,
          COALESCE(COUNT(DISTINCT (sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
      FROM ranked_visits
      WHERE rn = 1       
      GROUP BY lead_gen_date
  ),
  unpivoted AS (
      SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo", Karnataka AS metric FROM base
      UNION ALL SELECT lead_gen_date, 'Chennai', Chennai FROM base
      UNION ALL SELECT lead_gen_date, 'Pune', Pune FROM base
      UNION ALL SELECT lead_gen_date, 'Hyderabad', Hyderabad FROM base
      UNION ALL SELECT lead_gen_date, 'NRI', NRI FROM base
  )
  SELECT
      "Date",
      "Geo",
      SUM(metric) AS unique_project_site_visit_leads
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_active_inactive;
create table DS_unique_leads_active_inactive as (
  WITH ranked_visits AS (
      SELECT
          sf_lead_id,
          lead_gen_date,
          region,lead_id_status,
          ROW_NUMBER() OVER (
              PARTITION BY sf_lead_id
              ORDER BY lead_gen_date
          ) AS rn
      FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
      WHERE
          lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15'
          AND sf_lead_id <> '-'
  ),
  base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM ranked_visits
    WHERE rn = 1
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'NRI',  NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_referral_leads;
create table DS_unique_referral_leads as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' AND referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_referral_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


-----------------------------------------############################ Truelift Definitions ###############################---------------------------------------------------

----------  New  ------------------

DROP TABLE IF EXISTS DS_unique_leads_TL_new;
create table DS_unique_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'new'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_leads_tl_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_project_tl_new;
create table DS_unique_leads_project_tl_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead__project_type = 'new'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as tl_new_enquired_project_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_site_visit_leads_TL_new;
create table DS_unique_site_visit_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'new' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_site_visit_leads_tl_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_project_site_visit_leads_TL_new;
create table DS_unique_project_site_visit_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead__project_type = 'new' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_project_site_visit_leads_tl_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_active_inactive_TL_new;
create table DS_unique_leads_active_inactive_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'new'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'NRI',  NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS new_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS new_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_referral_leads_TL_new;
create table DS_unique_referral_leads_TL_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'new' AND referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_referral_leads_tl_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

------------ Repeat -----------------

DROP TABLE IF EXISTS DS_unique_leads_TL_repeat;
create table DS_unique_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'repeat'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_leads_tl_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_project_tl_repeat;
create table DS_unique_leads_project_tl_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead__project_type = 'repeat'
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as tl_repeat_enquired_project_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_site_visit_leads_TL_repeat;
create table DS_unique_site_visit_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'repeat' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_site_visit_leads_tl_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_project_site_visit_leads_TL_repeat;
create table DS_unique_project_site_visit_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead__project_type = 'repeat' and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_project_site_visit_leads_tl_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_repeat_leads_active_inactive;
create table DS_unique_repeat_leads_active_inactive as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'repeat'
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'NRI',  NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS repeat_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS repeat_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_referral_leads_TL_repeat;
create table DS_unique_referral_leads_TL_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and TL_new_lead_type = 'repeat' and referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_referral_leads_tl_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

-----------------------------------------############################ Client Definitions ###############################---------------------------------------------------

----------  New  ------------------

DROP TABLE IF EXISTS DS_unique_leads_CASA_new;
create table DS_unique_leads_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead')
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_leads_CASA_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_project_CASA_new;
create table DS_unique_leads_project_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead')
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as CASA_new_enquired_project_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_site_visit_leads_CASA_new;
create table DS_unique_site_visit_leads_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead') and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_site_visit_leads_CASA_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_project_site_visit_leads_CASA_new;
create table DS_unique_project_site_visit_leads_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead') and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_project_site_visit_leads_CASA_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_active_inactive_CASA_new;
create table DS_unique_leads_active_inactive_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead')
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'NRI',  NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS casa_new_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS casa_new_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_referral_leads_CASA_new;
create table DS_unique_referral_leads_CASA_new as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type ilike '%new%' or lead_type = 'Sell.do Allocated Lead') and referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_referral_leads_CASA_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

----------- Repeat ------------------------------

DROP TABLE IF EXISTS DS_unique_leads_CASA_repeat;
create table DS_unique_leads_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%')
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_leads_CASA_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_leads_project_CASA_repeat;
create table DS_unique_leads_project_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%')
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as CASA_repeat_enquired_project_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_site_visit_leads_CASA_repeat;
create table DS_unique_site_visit_leads_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%') and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_site_visit_leads_CASA_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_project_site_visit_leads_CASA_repeat;
create table DS_unique_project_site_visit_leads_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id,enquired_project)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%') and site_visit_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_project_site_visit_leads_CASA_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_repeat_leads_active_inactive_CASA;
create table DS_unique_repeat_leads_active_inactive_CASA as (
  WITH base AS (
    SELECT 
      lead_gen_date,lead_id_status,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%')
    GROUP BY lead_gen_date,lead_id_status
  ),
  unpivoted AS (
    SELECT lead_id_status, lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_id_status, lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_id_status, lead_gen_date, 'NRI',  NRI FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      lead_id_status,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN lead_id_status = 'active' THEN metric ELSE 0 END), 0) AS casa_repeat_active_unique_leads,
    COALESCE(SUM(CASE WHEN lead_id_status = 'inactive' THEN metric ELSE 0 END), 0) AS casa_repeat_inactive_unique_leads
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS DS_unique_referral_leads_CASA_repeat;
create table DS_unique_referral_leads_CASA_repeat as (
  WITH base AS (
    SELECT 
      lead_gen_date,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'BLR'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('CHN')), 0) AS Chennai,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) = 'CBE'), 0) AS Coimbatore,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('PUNE')), 0) AS Pune,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('HYD')), 0) AS Hyderabad,
      -- COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('DUBAI')), 0) AS Dubai,
      COALESCE(COUNT(DISTINCT(sf_lead_id)) FILTER (WHERE UPPER(region) IN ('NRI','DUBAI')), 0) AS NRI
    FROM casagrand_leads.casagrand_leads_jan2024_16mar2026
    WHERE lead_gen_date BETWEEN '2024-01-01' AND '2026-03-15' and sf_lead_id != '-' and (lead_type not ilike '%new%' or lead_type != 'Sell.do Allocated Lead' or lead_type not ilike '%lost%') and referral_status = 1
    GROUP BY lead_gen_date
  ),
  unpivoted AS (
    SELECT lead_gen_date AS "Date", 'Karnataka' AS "Geo",  Karnataka AS metric FROM base
    UNION ALL SELECT lead_gen_date, 'Chennai',  Chennai FROM base
    -- UNION ALL SELECT lead_gen_date, 'Coimbatore',  Coimbatore FROM base
    UNION ALL SELECT lead_gen_date, 'Pune',  Pune FROM base
    UNION ALL SELECT lead_gen_date, 'Hyderabad',  Hyderabad FROM base
    -- UNION ALL SELECT lead_gen_date, 'Dubai',  Dubai FROM base
    UNION ALL SELECT lead_gen_date, 'NRI',  NRI FROM base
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
    sum(metric) as unique_referral_leads_CASA_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

