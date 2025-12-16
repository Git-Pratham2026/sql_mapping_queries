create table DS_fb_vid as (
WITH base AS (
  SELECT 
    campaign_date,
    ad_name,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM bewakoof_fb_ads.bewakoof_fb_ad_dims_measures_2024_sep2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY campaign_date, ad_name
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", ad_name, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', ad_name, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', ad_name, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi_UP_H', ad_name, Delhi_UP_H FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', ad_name, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', ad_name, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', ad_name, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PB_HP_JK', ad_name, PB_HP_JK FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', ad_name, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', ad_name, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', ad_name, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', ad_name, Odisha FROM base
  UNION ALL SELECT campaign_date, 'NE', ad_name, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', ad_name, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    case
      when ad_name ilike '%BCA%' or ad_name ilike '%video%' then 'video'
      else 'non_video'
    end as campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'video' THEN metric ELSE 0 END), 0) AS meta_video,
  COALESCE(SUM(CASE WHEN campaign_group = 'non_video' THEN metric ELSE 0 END), 0) AS meta_non_video
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

create table DS_fb as (
WITH base AS (
  SELECT 
    campaign_date,
    ad_name,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM bewakoof_fb_ads.bewakoof_fb_ad_dims_measures_2024_sep2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY campaign_date, ad_name
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", ad_name, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', ad_name, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', ad_name, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi_UP_H', ad_name, Delhi_UP_H FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', ad_name, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', ad_name, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', ad_name, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PB_HP_JK', ad_name, PB_HP_JK FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', ad_name, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', ad_name, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', ad_name, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', ad_name, Odisha FROM base
  UNION ALL SELECT campaign_date, 'NE', ad_name, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', ad_name, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    case
      when ad_name ilike '%denim%' and ad_name ilike '%women%' then 'denim'
      when ad_name ilike '%denim%' and ad_name not ilike '%women%' then 'pant_and_cargos'
      when ad_name ilike '%joggers%' and ad_name not ilike '%plus size%' then 'joggers'
      when ad_name ilike '%pant%' and ad_name not ilike '%joggers%' then 'pant_and_cargos'
      when ad_name ilike '%plus size%' then 'plus_size'
      when ad_name ilike '%t-shirt%' then 'tshirt'
      when ad_name ilike '%tshirt%' and ad_name not ilike '%winterwear%' and ad_name not ilike '%plus size%' then 'tshirt'
      when ad_name ilike '%winter%' or ad_name ilike '%hoodie%' or ad_name ilike '%sweater%' then 'winter'
      when ad_name ilike '%pyjama%' or ad_name ilike '%coord%' then 'other'
      when ad_name ilike '%shirt%' then 'shirt'
      else 'other_unmapped'
    end as campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS meta_denim,
  COALESCE(SUM(CASE WHEN campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS meta_pant_and_cargos,
  COALESCE(SUM(CASE WHEN campaign_group = 'joggers' THEN metric ELSE 0 END), 0) AS meta_joggers,
  COALESCE(SUM(CASE WHEN campaign_group = 'plus_size' THEN metric ELSE 0 END), 0) AS meta_plus_size,
  COALESCE(SUM(CASE WHEN campaign_group = 'tshirt' THEN metric ELSE 0 END), 0) AS meta_tshirt,
  COALESCE(SUM(CASE WHEN campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS meta_shirt,
  COALESCE(SUM(CASE WHEN campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS meta_winter,
  COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS meta_other,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS meta_other_unmapped
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create table DS_fb_obj as (
WITH base AS (
  SELECT 
    campaign_date,
    campaign_name,objective,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM bewakoof_fb_ads.bewakoof_fb_cmp_geo_2024_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY campaign_date, campaign_name, objective
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_name,objective, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', campaign_name,objective, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', campaign_name,objective, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi_UP_H', campaign_name,objective, Delhi_UP_H FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_name,objective, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', campaign_name,objective, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign_name,objective, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PB_HP_JK', campaign_name,objective, PB_HP_JK FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign_name,objective, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', campaign_name,objective, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', campaign_name,objective, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', campaign_name,objective, Odisha FROM base
  UNION ALL SELECT campaign_date, 'NE', campaign_name,objective, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', campaign_name,objective, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    case
      when objective IN ('OUTCOME_LEADS') then 'outcome_leads'
      when objective IN ('LINK_CLICKS') then 'link_clicks'
      when objective IN ('OUTCOME_AWARENESS') then 'outcome_awareness'
      when objective = 'CONVERSIONS' then 'conversions'
      when objective = 'APP_INSTALLS' and campaign_name ILIKE '%aaa%' then 'app_installs_aaa'
      when objective = 'APP_INSTALLS' and campaign_name NOT ILIKE '%aaa%' then 'app_installs_non_aaa'
      when objective = 'OUTCOME_ENGAGEMENT' then 'engagement'
      when objective = 'PRODUCT_CATALOG_SALES' then 'catalog'
      when objective = 'OUTCOME_SALES' and campaign_name ilike '%prospect%' and campaign_name not ilike '%catalog%' then 'prospecting'
      when objective = 'OUTCOME_SALES' and campaign_name ilike '%catalog%' and campaign_name not ilike '%prospect%' then 'catalog'
      when objective = 'OUTCOME_SALES' and campaign_name ilike '%retarget%' and campaign_name not ilike '%engage%' then 'retargeting'
      when objective = 'OUTCOME_SALES' and campaign_name ilike '%engage%' and campaign_name not ilike '%retarget%' then 'engagement'
      when objective = 'OUTCOME_SALES' and campaign_name ilike '%brand%' then 'outcome_sales_brand'
      else 'outcome_sales_non_brand'
    end as campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'outcome_leads' THEN metric ELSE 0 END), 0) AS meta_outcome_leads,
  COALESCE(SUM(CASE WHEN campaign_group = 'link_clicks' THEN metric ELSE 0 END), 0) AS meta_link_clicks,
  COALESCE(SUM(CASE WHEN campaign_group = 'outcome_awareness' THEN metric ELSE 0 END), 0) AS meta_outcome_awareness,
  COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS meta_conversions,
  COALESCE(SUM(CASE WHEN campaign_group = 'app_installs_aaa' THEN metric ELSE 0 END), 0) AS meta_app_installs_aaa,
  COALESCE(SUM(CASE WHEN campaign_group = 'app_installs_non_aaa' THEN metric ELSE 0 END), 0) AS meta_app_installs_non_aaa,
  COALESCE(SUM(CASE WHEN campaign_group = 'engagement' THEN metric ELSE 0 END), 0) AS meta_engagement,
  COALESCE(SUM(CASE WHEN campaign_group = 'catalog' THEN metric ELSE 0 END), 0) AS meta_catalog,
  COALESCE(SUM(CASE WHEN campaign_group = 'prospecting' THEN metric ELSE 0 END), 0) AS meta_prospecting,
  COALESCE(SUM(CASE WHEN campaign_group = 'retargeting' THEN metric ELSE 0 END), 0) AS meta_retargeting,
  COALESCE(SUM(CASE WHEN campaign_group = 'outcome_sales_brand' THEN metric ELSE 0 END), 0) AS meta_outcome_sales_brand,
  COALESCE(SUM(CASE WHEN campaign_group = 'outcome_sales_non_brand' THEN metric ELSE 0 END), 0) AS meta_outcome_sales_non_brand,
  sum(metric) as meta_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


CREATE table DS_gads AS (
WITH geo_data AS (
  SELECT 
    campaign_date,
    campaign_type,
    spend,
    COALESCE(geo_state, geo_region) AS geo
  FROM bewakoof_gads.bewakoof_gads_cmp_geo_2024_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-09-30'
),
base AS (
  SELECT 
    campaign_date,
    campaign_type,
    COALESCE(SUM(spend) FILTER (WHERE geo = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Uttarakhand', 'Uttar Pradesh', 'Delhi', 'Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Chandigarh', 'Punjab', 'Jammu and Kashmir', 'Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Gujarat', 'Dadra and Nagar Haveli and Daman and Diu', 'Daman and Diu')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE geo = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE geo = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE geo = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE geo = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Nagaland', 'Sikkim', 'Mizoram')), 0) AS NE
  FROM geo_data
  GROUP BY campaign_date, campaign_type
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_type, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', campaign_type, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', campaign_type, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi_UP_H', campaign_type, Delhi_UP_H FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_type, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', campaign_type, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign_type, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PB_HP_JK', campaign_type, PB_HP_JK FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign_type, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', campaign_type, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', campaign_type, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', campaign_type, Odisha FROM base
  UNION ALL SELECT campaign_date, 'NE', campaign_type, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', campaign_type, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
      WHEN campaign_type = 'DISPLAY' then 'DISPLAY'
      WHEN campaign_type = 'MULTI_CHANNEL' then 'MULTI_CHANNEL'
      WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
      WHEN campaign_type = 'SEARCH' then 'SEARCH'
      WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
      WHEN campaign_type = 'VIDEO' then 'VIDEO'
      ELSE 'others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS Google_Demand_gen,
  COALESCE(SUM(CASE WHEN campaign_group = 'DISPLAY' THEN metric ELSE 0 END), 0) AS Google_DISPLAY,
  COALESCE(SUM(CASE WHEN campaign_group = 'MULTI_CHANNEL' THEN metric ELSE 0 END), 0) AS Google_UAC,
  COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS Google_Perf_Max,
  COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS Google_Search,
  COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS SHOPPING,
  COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS Google_others,
  sum(metric) as Google_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create table DS_d2c as
(WITH base AS (
  SELECT 
    order_date,
    category_name,
    subclass,
   COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI',
        'HARYANA', 'UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS Delhi_UP_H,

	COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR', 'PUNJAB', 'CHANDIGARH', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,

    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,

    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,

    -- Grouped states
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,

    COALESCE(SUM(orders_placed) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM bewakoof_orders.bewakoof_d2c_orders_01jan2024_09oct2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date,subclass, category_name
),
unpivoted as (
SELECT category_name,order_date AS "Date", 'APT' AS "Geo",subclass, APT AS metric FROM base
  UNION ALL SELECT category_name,order_date, 'Maha',subclass,  Maha FROM base
  UNION ALL SELECT category_name,order_date, 'Karnataka',subclass,  Karnataka FROM base
  UNION ALL SELECT category_name,order_date, 'Delhi_UP_H',subclass,  Delhi_UP_H FROM base
  UNION ALL SELECT category_name,order_date, 'Tamil_Nadu',subclass,  Tamil_Nadu FROM base
  UNION ALL SELECT category_name,order_date, 'Gujarat',subclass,  Gujarat FROM base
  UNION ALL SELECT category_name,order_date, 'West_Bengal',subclass,  West_Bengal FROM base
  UNION ALL SELECT category_name,order_date, 'PB_HP_JK',subclass,  PB_HP_JK FROM base
  UNION ALL SELECT category_name,order_date, 'Rajasthan',subclass,  Rajasthan FROM base
  UNION ALL SELECT category_name,order_date, 'Kerala',subclass,  Kerala FROM base
  UNION ALL SELECT category_name,order_date, 'MP',subclass,  MP FROM base
  UNION ALL SELECT category_name,order_date, 'Odisha',subclass,  Odisha FROM base
  UNION ALL SELECT category_name,order_date, 'NE',subclass,  NE FROM base
  UNION ALL SELECT category_name,order_date, 'BiharJ',subclass,  BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE
      when category_name ilike '%women%' then 'female'
      when category_name ilike '%men%' and category_name not ilike '%women%' then 'male'
      when category_name ilike '%unisex%' then 'unisex'
      else 'NA'
    END as gender_group,
    CASE 
      when subclass in ('Denim','Jeans') then 'denim'
      when subclass in ('Casual Pants','Joggers','Pant','Track Pant','Trousers') then 'pant_and_cargos'
      when subclass in ('Shirt') then 'shirt'
      when subclass in ('T-Shirt') then 't-shirt'
      when subclass in ('Hoodies','Sweater','Sweatshirt') then 'winter'
      when LOWER(subclass) in ( 'backpack', 'bodysuit', 'boxer', 'boxer shorts', 'bra', 'brief', 'caps', 'cloth mask', 'co-ordinates', 'dress', 'fanny bag',
       'hat', 'jacket', 'laptop bag', 'mobile card holders', 'mobile covers', 'mobile skins', 'n95', 'nehru jacket', 'protective outdoor mask',
        'pyjama', 'sandals', 'shorts', 'skirts', 'sliders', 'sling bag', 'slippers & flip flops', 'sunglasses', 'thermometer', 'top', 'top & pyjama set',
         'top & shorts set', 'vest' ) then 'other'
      else 'other_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_denim_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_denim_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_denim_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_denim,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_pant_and_cargos_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_pant_and_cargos,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_shirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_shirt_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_shirt_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_shirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_tshirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_tshirt_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_tshirt_na,
  COALESCE(SUM(CASE WHEN campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_tshirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_winter_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_winter_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_winter_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_winter,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_other_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_other_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_other_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_other,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_other_unmapped_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_other_unmapped_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_other_unmapped_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_other_unmapped,

  COALESCE(SUM(CASE WHEN gender_group = 'male' THEN metric ELSE 0 END), 0) AS d2c_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' THEN metric ELSE 0 END), 0) AS d2c_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') THEN metric ELSE 0 END), 0) AS d2c_na,
  sum(metric) as d2c_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");


create table DS_all_mp_orders as (
WITH base AS (
  SELECT 
    order_date,
    subclass,gender,
	channel,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Uttarakhand', 'Uttar Pradesh', 'Delhi', 'Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Chandigarh', 'Punjab', 'Jammu & Kashmir', 'Himachal Pradesh', 'JK')), 0) AS PB_HP_JK,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli and Daman and Diu')), 0) AS Gujarat,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Odisha','Orissa')), 0) AS Odisha,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh', 'TS')), 0) AS APT,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(sum_of_quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM bewakoof_orders.bewakoof_marketplace_orders_01jan2024_30sept2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date, subclass, channel, gender
),
unpivoted AS (
  SELECT gender,channel,subclass,order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Maha',  Maha FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Karnataka',  Karnataka FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Delhi_UP_H',  Delhi_UP_H FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Gujarat',  Gujarat FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'West_Bengal',  West_Bengal FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'PB_HP_JK',  PB_HP_JK FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Rajasthan',  Rajasthan FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Kerala',  Kerala FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'MP',  MP FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'Odisha',  Odisha FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'NE',  NE FROM base
  UNION ALL SELECT gender,channel,subclass,order_date, 'BiharJ',  BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
	channel,
    CASE
      when gender like '%Men%' and gender not ilike '%women%' then 'male'
      when gender = 'Women' then 'female'
      when gender = 'Unisex' then 'unisex'
      else 'NA'
    end as gender_group,
    CASE
      when subclass in ('Denim','Jeans') then 'denim'
      when subclass in ('Casual Pants','Joggers','Pant','Track Pant','Trousers') then 'pant_and_cargos'
      when subclass in ('Shirt') then 'shirt'
      when subclass in ('T-Shirt') then 't-shirt'
      when subclass in ('Hoodies','Sweater','Sweatshirt') then 'winter'
      when LOWER(subclass) in ( 'backpack', 'bodysuit', 'boxer', 'boxer,pyjama and shorts', 'boxer shorts', 'bra', 'brief', 'caps', 'cloth mask',
       'co-ordinates', 'dress', 'fanny bag', 'flip flops & sliders', 'hat', 'jacket', 'mobile covers', 'momo grip', 'n95', 'nehru jacket', 'protective outdoor mask',
        'pyjama', 'sandals', 'shorts', 'sliders', 'sling bag', 'tank top', 'top', 'vest' ) then 'other'
      else 'other_unmapped'
    end as campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Myntra' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_denim_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Myntra' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_denim_female,
  COALESCE(SUM(CASE WHEN channel = 'Myntra' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_denim,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Myntra' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Myntra' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN gender_group = 'unisex' and channel = 'Myntra' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_pant_and_cargos_unisex,
  COALESCE(SUM(CASE WHEN channel = 'Myntra' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_pant_and_cargos,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Myntra' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_shirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Myntra' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_shirt_female,
  COALESCE(SUM(CASE WHEN channel = 'Myntra' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_shirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Myntra' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_tshirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Myntra' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_tshirt_female,
  COALESCE(SUM(CASE WHEN gender_group = 'unisex' and channel = 'Myntra' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_tshirt_unisex,
  COALESCE(SUM(CASE WHEN channel = 'Myntra' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_tshirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Myntra' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_winter_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Myntra' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_winter_female,
  COALESCE(SUM(CASE WHEN channel = 'Myntra' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_winter,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Myntra' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_other_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Myntra' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_other_female,
  COALESCE(SUM(CASE WHEN gender_group = 'unisex' and channel = 'Myntra' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_other_unisex,
  COALESCE(SUM(CASE WHEN channel = 'Myntra' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_other,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Myntra' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_other_unmapped_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Myntra' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_other_unmapped_female,
  COALESCE(SUM(CASE WHEN gender_group = 'NA' and channel = 'Myntra' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN channel = 'Myntra' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Myntra'  THEN metric ELSE 0 END), 0) AS Myntra_all,
  
  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Flipkart' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Flipkart_denim_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Flipkart' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Flipkart_denim_female,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Flipkart_denim,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Flipkart' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Flipkart_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Flipkart' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Flipkart_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Flipkart_pant_and_cargos,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Flipkart' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Flipkart_shirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Flipkart' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Flipkart_shirt_female,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Flipkart_shirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Flipkart' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Flipkart_tshirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Flipkart' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Flipkart_tshirt_female,
  COALESCE(SUM(CASE WHEN gender_group = 'unisex' and channel = 'Flipkart' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Flipkart_tshirt_unisex,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Flipkart_tshirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Flipkart' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Flipkart_winter_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Flipkart' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Flipkart_winter_female,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Flipkart_winter,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Flipkart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Flipkart_other_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Flipkart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Flipkart_other_female,
  COALESCE(SUM(CASE WHEN gender_group = 'unisex' and channel = 'Flipkart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Flipkart_other_unisex,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Flipkart_other,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and channel = 'Flipkart' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Flipkart_other_unmapped_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and channel = 'Flipkart' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Flipkart_other_unmapped_female,
  COALESCE(SUM(CASE WHEN gender_group = 'NA' and channel = 'Flipkart' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Flipkart_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Flipkart_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Flipkart'  THEN metric ELSE 0 END), 0) AS Flipkart_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Nykaa_denim,
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Nykaa_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Nykaa_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Nykaa_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Nykaa_winter,
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Nykaa_other,
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Nykaa_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Nykaa' THEN metric ELSE 0 END), 0) AS Nykaa_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Pant' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Pant_denim,
  COALESCE(SUM(CASE WHEN channel = 'Pant' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Pant_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Pant' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Pant_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Pant' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Pant_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Pant' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Pant_winter,
  COALESCE(SUM(CASE WHEN channel = 'Pant' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Pant_other,
  COALESCE(SUM(CASE WHEN channel = 'Pant' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Pant_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Pant' THEN metric ELSE 0 END), 0) AS Pant_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Amazon' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_denim,
  COALESCE(SUM(CASE WHEN channel = 'Amazon' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Amazon' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Amazon' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Amazon' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_winter,
  COALESCE(SUM(CASE WHEN channel = 'Amazon' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_other,
  COALESCE(SUM(CASE WHEN channel = 'Amazon' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Amazon'  THEN metric ELSE 0 END), 0) AS Amazon_all,
  
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS TataCliq_denim,
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS TataCliq_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS TataCliq_shirt,
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS TataCliq_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS TataCliq_winter,
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS TataCliq_other,
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS TataCliq_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'TataCliq' THEN metric ELSE 0 END), 0) AS TataCliq_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Ajio' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Ajio_denim,
  COALESCE(SUM(CASE WHEN channel = 'Ajio' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Ajio_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Ajio' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Ajio_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Ajio' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Ajio_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Ajio' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Ajio_winter,
  COALESCE(SUM(CASE WHEN channel = 'Ajio' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Ajio_other,
  COALESCE(SUM(CASE WHEN channel = 'Ajio' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Ajio_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Ajio' THEN metric ELSE 0 END), 0) AS Ajio_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Cred' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Cred_denim,
  COALESCE(SUM(CASE WHEN channel = 'Cred' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Cred_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Cred' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Cred_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Cred' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Cred_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Cred' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Cred_winter,
  COALESCE(SUM(CASE WHEN channel = 'Cred' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Cred_other,
  COALESCE(SUM(CASE WHEN channel = 'Cred' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Cred_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Cred' THEN metric ELSE 0 END), 0) AS Cred_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Pop' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Pop_denim,
  COALESCE(SUM(CASE WHEN channel = 'Pop' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Pop_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Pop' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Pop_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Pop' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Pop_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Pop' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Pop_winter,
  COALESCE(SUM(CASE WHEN channel = 'Pop' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Pop_other,
  COALESCE(SUM(CASE WHEN channel = 'Pop' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Pop_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Pop' THEN metric ELSE 0 END), 0) AS Pop_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Zepto' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Zepto_denim,
  COALESCE(SUM(CASE WHEN channel = 'Zepto' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Zepto_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Zepto' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Zepto_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Zepto' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Zepto_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Zepto' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Zepto_winter,
  COALESCE(SUM(CASE WHEN channel = 'Zepto' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Zepto_other,
  COALESCE(SUM(CASE WHEN channel = 'Zepto' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Zepto_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Zepto' THEN metric ELSE 0 END), 0) AS Zepto_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Shop' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Shop_denim,
  COALESCE(SUM(CASE WHEN channel = 'Shop' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Shop_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Shop' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Shop_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Shop' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Shop_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Shop' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Shop_winter,
  COALESCE(SUM(CASE WHEN channel = 'Shop' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Shop_other,
  COALESCE(SUM(CASE WHEN channel = 'Shop' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Shop_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Shop' THEN metric ELSE 0 END), 0) AS Shop_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Snapdeal_denim,
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Snapdeal_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Snapdeal_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Snapdeal_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Snapdeal_winter,
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Snapdeal_other,
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Snapdeal_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Snapdeal' THEN metric ELSE 0 END), 0) AS Snapdeal_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Slik' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Slik_denim,
  COALESCE(SUM(CASE WHEN channel = 'Slik' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Slik_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Slik' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Slik_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Slik' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Slik_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Slik' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Slik_winter,
  COALESCE(SUM(CASE WHEN channel = 'Slik' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Slik_other,
  COALESCE(SUM(CASE WHEN channel = 'Slik' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Slik_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Slik' THEN metric ELSE 0 END), 0) AS Slik_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Qual' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Qual_denim,
  COALESCE(SUM(CASE WHEN channel = 'Qual' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Qual_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Qual' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Qual_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Qual' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Qual_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Qual' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Qual_winter,
  COALESCE(SUM(CASE WHEN channel = 'Qual' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Qual_other,
  COALESCE(SUM(CASE WHEN channel = 'Qual' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Qual_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Qual' THEN metric ELSE 0 END), 0) AS Qual_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Cust' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Cust_denim,
  COALESCE(SUM(CASE WHEN channel = 'Cust' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Cust_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Cust' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Cust_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Cust' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Cust_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Cust' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Cust_winter,
  COALESCE(SUM(CASE WHEN channel = 'Cust' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Cust_other,
  COALESCE(SUM(CASE WHEN channel = 'Cust' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Cust_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Cust' THEN metric ELSE 0 END), 0) AS Cust_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Meesho' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Meesho_denim,
  COALESCE(SUM(CASE WHEN channel = 'Meesho' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Meesho_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Meesho' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Meesho_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Meesho' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Meesho_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Meesho' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Meesho_winter,
  COALESCE(SUM(CASE WHEN channel = 'Meesho' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Meesho_other,
  COALESCE(SUM(CASE WHEN channel = 'Meesho' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Meesho_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Meesho' THEN metric ELSE 0 END), 0) AS Meesho_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Phot' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Phot_denim,
  COALESCE(SUM(CASE WHEN channel = 'Phot' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Phot_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Phot' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Phot_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Phot' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Phot_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Phot' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Phot_winter,
  COALESCE(SUM(CASE WHEN channel = 'Phot' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Phot_other,
  COALESCE(SUM(CASE WHEN channel = 'Phot' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Phot_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Phot' THEN metric ELSE 0 END), 0) AS Phot_all,
  
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Jiomart_denim,
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Jiomart_pant_and_cargos,
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Jiomart_shirt,
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Jiomart_tshirt,
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Jiomart_winter,
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Jiomart_other,
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Jiomart_other_unmapped,
  COALESCE(SUM(CASE WHEN channel = 'Jiomart' THEN metric ELSE 0 END), 0) AS Jiomart_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create table DS_crm_spends as (SELECT 
    campaign_date as "Date",
    sum(sms) as sms_spends,
    sum(whatsapp) as whatsapp_spends,
    sum(journey_spends) as journey_spends
  FROM bewakoof_other_ads.bewakoof_dod_crm_spends_01jan2024_16oct2025
  where campaign_date between '2024-01-01' and '2025-09-30'
  group by "Date");


create table DS_all_mp_spends as (with categorized as(SELECT 
    campaign_date,
    CASE
      when gender = 'Men' then 'male'
      when gender = 'Women' then 'female'
      when gender = 'Unisex' then 'unisex'
      else 'NA'
    end as gender_group,
    CASE 
      WHEN lower(new_mapped_category) in ('denims', 'women''s denims') then 'denim'
      WHEN lower(new_mapped_category) in ('women''s joggers') then 'joggers'

      WHEN lower(new_mapped_category) in ('accessories and sliders', 'boxer and pyjama', 'boxer,pyjama and shorts', 'co-ord', 'discontinued', 'joggers', 'men''s boxer and pyjama'
      ,'tops and dresses', 'vest', 'vest and shorts', 'women''s boxer and pyjama') then 'other'

      WHEN lower(new_mapped_category) in ('men''s cargo pants', 'men''s denims', 'men''s joggers', 'men''s pants', 'men''s pants and cargo', 'pants and cargo',
       'pants,cargo and parachute', 'women''s cargo pants', 'women''s pants', 'women''s pants and cargo' ) then 'pant_and_cargos'

      WHEN lower(new_mapped_category) in ('plus size') then 'plus_size'
      WHEN lower(new_mapped_category) in ('shirts') then 'shirt'
      WHEN lower(new_mapped_category) in ('mens tshirt', 'mto/custom/combo', 'womens tshirt') then 'tshirt'
      WHEN lower(new_mapped_category) in ('winterwear') then 'winter'

      -- Amazon
      WHEN lower(new_mapped_category) in ('men''s tshirt - oversize', 'men''s tshirt - regular', 'women''s tshirt - oversize', 'women''s tshirt - regular') then 'tshirt'
      WHEN lower(child_category) in ('men''s plain t-shirts', 'men''s printed full sleeve t-shirt', 'men''s printed t-shirts', 'new core - mens - plain oversized fit',
       'new core - mens - printed oversized fit', 'tshirtfashion - men - oversize' ) then 'tshirt'
      ELSE 'others_n'
    END AS campaign_group,
    platform,
    ad_spend as metric
  FROM bewakoof_other_ads.bewakoof_marketplace_ads_01jan2024_12oct2025
  where  campaign_date between '2024-01-01' and '2025-09-30')
SELECT 
  campaign_date as "Date",
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_denim,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'joggers' THEN metric ELSE 0 END), 0) AS Myntra_joggers,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_other,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_pant_and_cargos,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'plus_size' THEN metric ELSE 0 END), 0) AS Myntra_plus_size,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_shirt,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'tshirt' THEN metric ELSE 0 END), 0) AS Myntra_tshirt,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_winter,
  COALESCE(SUM(CASE WHEN platform = 'Myntra' THEN metric ELSE 0 END), 0) AS Myntra_all,

  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_denim,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'joggers' THEN metric ELSE 0 END), 0) AS Amazon_joggers,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_other,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_pant_and_cargos,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'plus_size' THEN metric ELSE 0 END), 0) AS Amazon_plus_size,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_shirt,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'tshirt' THEN metric ELSE 0 END), 0) AS Amazon_tshirt,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_winter,
  COALESCE(SUM(CASE WHEN platform = 'Amazon' THEN metric ELSE 0 END), 0) AS Amazon_all,

  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Flipkart_denim,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'joggers' THEN metric ELSE 0 END), 0) AS Flipkart_joggers,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Flipkart_other,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Flipkart_pant_and_cargos,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'plus_size' THEN metric ELSE 0 END), 0) AS Flipkart_plus_size,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Flipkart_shirt,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'tshirt' THEN metric ELSE 0 END), 0) AS Flipkart_tshirt,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Flipkart_winter,
  COALESCE(SUM(CASE WHEN platform = 'Flipkart' THEN metric ELSE 0 END), 0) AS Flipkart_all
FROM categorized
GROUP BY "Date"
ORDER BY "Date");

create table DS_bulk_Sales as
(WITH base AS (
  SELECT 
    order_date,
    gender,
    subclass,
    channel_clean,
   COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI',
        'HARYANA', 'UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS Delhi_UP_H,

	COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR', 'JAMMU & KASHMIR', 'JK', 'PUNJAB', 'CHANDIGARH', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,

    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY', 'PUDUCHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,

    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,

    -- Grouped states
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD', 'TS')), 0) AS APT,
    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,

    COALESCE(SUM(quantity) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM bewakoof_orders.bewakoof_bulk_sales_apr2024_oct2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date,subclass, gender, channel_clean
),
unpivoted as (
SELECT channel_clean,gender,order_date AS "Date", 'APT' AS "Geo",subclass, APT AS metric FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Maha',subclass,  Maha FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Karnataka',subclass,  Karnataka FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Delhi_UP_H',subclass,  Delhi_UP_H FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Tamil_Nadu',subclass,  Tamil_Nadu FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Gujarat',subclass,  Gujarat FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'West_Bengal',subclass,  West_Bengal FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'PB_HP_JK',subclass,  PB_HP_JK FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Rajasthan',subclass,  Rajasthan FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Kerala',subclass,  Kerala FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'MP',subclass,  MP FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'Odisha',subclass,  Odisha FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'NE',subclass,  NE FROM base
  UNION ALL SELECT channel_clean,gender,order_date, 'BiharJ',subclass,  BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      when subclass in ('Denim','Jeans') then 'denim'
      when subclass in ('Casual Pants','Joggers','Pant','Track Pant','Trousers') then 'pant_and_cargos'
      when subclass in ('Shirt') then 'shirt'
      when subclass in ('T-Shirt') then 't-shirt'
      when subclass in ('Hoodies','Sweater','Sweatshirt') then 'winter'
      when LOWER(subclass) in ( 'backpack', 'bodysuit', 'boxer', 'boxer shorts', 'bra', 'brief', 'caps', 'cloth mask', 'co-ordinates', 'dress', 'fanny bag',
       'hat', 'jacket', 'laptop bag', 'mobile card holders', 'mobile covers', 'mobile skins', 'n95', 'nehru jacket', 'protective outdoor mask',
        'pyjama', 'sandals', 'shorts', 'skirts', 'sliders', 'sling bag', 'slippers & flip flops', 'sunglasses', 'thermometer', 'top', 'top & pyjama set',
         'top & shorts set', 'vest' ) then 'other'
      else 'other_unmapped'
    END AS campaign_group,
    metric,gender,channel_clean
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_shirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_shirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_shirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_winter_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_winter_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_winter,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_unisex,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof'  THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_shirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_shirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_shirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_winter_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_winter_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_winter,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_unisex,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra'  THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_shirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_shirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_shirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_winter_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_winter_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_winter,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_unisex,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon'  THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_shirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_shirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_shirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_winter_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_winter_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_winter,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_male,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_female,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_unisex,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart'  THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim_unisex,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos_unisex,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_shirt_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_shirt_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_shirt,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt_unisex,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_winter_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_winter_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_winter,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unisex,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_male,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_female,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_unisex,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart')  THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim_female,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim_unisex,
  COALESCE(SUM(CASE WHEN campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos_unisex,
  COALESCE(SUM(CASE WHEN campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_shirt_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_shirt_female,
  COALESCE(SUM(CASE WHEN campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_shirt,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt_female,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt_unisex,
  COALESCE(SUM(CASE WHEN campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bulk_sales_winter_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bulk_sales_winter_female,
  COALESCE(SUM(CASE WHEN campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bulk_sales_winter,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other_female,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unisex,
  COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped_female,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped_unisex,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped,

  COALESCE(SUM(CASE WHEN gender = 'Men' THEN metric ELSE 0 END), 0) AS bulk_sales_male,
  COALESCE(SUM(CASE WHEN gender = 'Women' THEN metric ELSE 0 END), 0) AS bulk_sales_female,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS bulk_sales_unisex,

  sum(metric) as bulk_sales_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");

create table DS_d2c_new as
(WITH base AS (
  SELECT 
    order_date,
    parent_category_name,
    subclass,
   COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI',
        'HARYANA', 'UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS Delhi_UP_H,

	COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR', 'PUNJAB', 'CHANDIGARH', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,

    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,

    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,

    -- Grouped states
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,

    COALESCE(SUM(new_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM bewakoof_orders.bewakoof_d2c_orders_new_repeat_jan2024_09oct2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date,subclass, parent_category_name
),
unpivoted as (
SELECT parent_category_name,order_date AS "Date", 'APT' AS "Geo",subclass, APT AS metric FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Maha',subclass,  Maha FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Karnataka',subclass,  Karnataka FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Delhi_UP_H',subclass,  Delhi_UP_H FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Tamil_Nadu',subclass,  Tamil_Nadu FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Gujarat',subclass,  Gujarat FROM base
  UNION ALL SELECT parent_category_name,order_date, 'West_Bengal',subclass,  West_Bengal FROM base
  UNION ALL SELECT parent_category_name,order_date, 'PB_HP_JK',subclass,  PB_HP_JK FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Rajasthan',subclass,  Rajasthan FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Kerala',subclass,  Kerala FROM base
  UNION ALL SELECT parent_category_name,order_date, 'MP',subclass,  MP FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Odisha',subclass,  Odisha FROM base
  UNION ALL SELECT parent_category_name,order_date, 'NE',subclass,  NE FROM base
  UNION ALL SELECT parent_category_name,order_date, 'BiharJ',subclass,  BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE
      when parent_category_name ilike '%women%' then 'female'
      when parent_category_name ilike '%men%' and parent_category_name not ilike '%women%' then 'male'
      when parent_category_name ilike '%unisex%' then 'unisex'
      else 'NA'
    END as gender_group,
    CASE 
      when subclass in ('Denim','Jeans') then 'denim'
      when subclass in ('Casual Pants','Joggers','Pant','Track Pant','Trousers') then 'pant_and_cargos'
      when subclass in ('Shirt') then 'shirt'
      when subclass in ('T-Shirt') then 't-shirt'
      when subclass in ('Hoodies','Sweater','Sweatshirt') then 'winter'
      when LOWER(subclass) in ( 'backpack', 'bodysuit', 'boxer', 'boxer shorts', 'bra', 'brief', 'caps', 'cloth mask', 'co-ordinates', 'dress', 'fanny bag',
       'hat', 'jacket', 'laptop bag', 'mobile card holders', 'mobile covers', 'mobile skins', 'n95', 'nehru jacket', 'protective outdoor mask',
        'pyjama', 'sandals', 'shorts', 'skirts', 'sliders', 'sling bag', 'slippers & flip flops', 'sunglasses', 'thermometer', 'top', 'top & pyjama set',
         'top & shorts set', 'vest' ) then 'other'
      else 'other_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_new_denim_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_new_denim_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_new_denim_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_new_denim,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_new_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_new_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_new_pant_and_cargos_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_new_pant_and_cargos,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_new_shirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_new_shirt_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_new_shirt_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_new_shirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_new_tshirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_new_tshirt_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_new_tshirt_na,
  COALESCE(SUM(CASE WHEN campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_new_tshirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_new_winter_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_new_winter_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_new_winter_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_new_winter,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_new_other_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_new_other_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_new_other_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_new_other,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_new_other_unmapped_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_new_other_unmapped_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_new_other_unmapped_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_new_other_unmapped,

  COALESCE(SUM(CASE WHEN gender_group = 'male' THEN metric ELSE 0 END), 0) AS d2c_new_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' THEN metric ELSE 0 END), 0) AS d2c_new_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') THEN metric ELSE 0 END), 0) AS d2c_new_na,
  sum(metric) as d2c_new_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");

create table DS_d2c_repeat as
(WITH base AS (
  SELECT 
    order_date,
    parent_category_name,
    subclass,
   COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI',
        'HARYANA', 'UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS Delhi_UP_H,

	COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR', 'PUNJAB', 'CHANDIGARH', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,

    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,

    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,

    -- Grouped states
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,

    COALESCE(SUM(repeat_customers) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM bewakoof_orders.bewakoof_d2c_orders_new_repeat_jan2024_09oct2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30'
  GROUP BY order_date,subclass, parent_category_name
),
unpivoted as (
SELECT parent_category_name,order_date AS "Date", 'APT' AS "Geo",subclass, APT AS metric FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Maha',subclass,  Maha FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Karnataka',subclass,  Karnataka FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Delhi_UP_H',subclass,  Delhi_UP_H FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Tamil_Nadu',subclass,  Tamil_Nadu FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Gujarat',subclass,  Gujarat FROM base
  UNION ALL SELECT parent_category_name,order_date, 'West_Bengal',subclass,  West_Bengal FROM base
  UNION ALL SELECT parent_category_name,order_date, 'PB_HP_JK',subclass,  PB_HP_JK FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Rajasthan',subclass,  Rajasthan FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Kerala',subclass,  Kerala FROM base
  UNION ALL SELECT parent_category_name,order_date, 'MP',subclass,  MP FROM base
  UNION ALL SELECT parent_category_name,order_date, 'Odisha',subclass,  Odisha FROM base
  UNION ALL SELECT parent_category_name,order_date, 'NE',subclass,  NE FROM base
  UNION ALL SELECT parent_category_name,order_date, 'BiharJ',subclass,  BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE
      when parent_category_name ilike '%women%' then 'female'
      when parent_category_name ilike '%men%' and parent_category_name not ilike '%women%' then 'male'
      when parent_category_name ilike '%unisex%' then 'unisex'
      else 'NA'
    END as gender_group,
    CASE 
      when subclass in ('Denim','Jeans') then 'denim'
      when subclass in ('Casual Pants','Joggers','Pant','Track Pant','Trousers') then 'pant_and_cargos'
      when subclass in ('Shirt') then 'shirt'
      when subclass in ('T-Shirt') then 't-shirt'
      when subclass in ('Hoodies','Sweater','Sweatshirt') then 'winter'
      when LOWER(subclass) in ( 'backpack', 'bodysuit', 'boxer', 'boxer shorts', 'bra', 'brief', 'caps', 'cloth mask', 'co-ordinates', 'dress', 'fanny bag',
       'hat', 'jacket', 'laptop bag', 'mobile card holders', 'mobile covers', 'mobile skins', 'n95', 'nehru jacket', 'protective outdoor mask',
        'pyjama', 'sandals', 'shorts', 'skirts', 'sliders', 'sling bag', 'slippers & flip flops', 'sunglasses', 'thermometer', 'top', 'top & pyjama set',
         'top & shorts set', 'vest' ) then 'other'
      else 'other_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_repeat_denim_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_repeat_denim_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_repeat_denim_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS d2c_repeat_denim,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_repeat_pant_and_cargos_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_repeat_pant_and_cargos_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_repeat_pant_and_cargos_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS d2c_repeat_pant_and_cargos,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_shirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_shirt_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_shirt_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_shirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_tshirt_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_tshirt_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_tshirt_na,
  COALESCE(SUM(CASE WHEN campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS d2c_repeat_tshirt,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_repeat_winter_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_repeat_winter_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_repeat_winter_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS d2c_repeat_winter,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_repeat_other_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_repeat_other_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_repeat_other_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_repeat_other,

  COALESCE(SUM(CASE WHEN gender_group = 'male' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_repeat_other_unmapped_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_repeat_other_unmapped_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_repeat_other_unmapped_na,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS d2c_repeat_other_unmapped,

  COALESCE(SUM(CASE WHEN gender_group = 'male' THEN metric ELSE 0 END), 0) AS d2c_repeat_male,
  COALESCE(SUM(CASE WHEN gender_group = 'female' THEN metric ELSE 0 END), 0) AS d2c_repeat_female,
  COALESCE(SUM(CASE WHEN gender_group not in ('male','female') THEN metric ELSE 0 END), 0) AS d2c_repeat_na,
  sum(metric) as d2c_repeat_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");


create table DS_bulk_Sales_nogeo as
(WITH categorized AS (
  SELECT 
    order_date as "Date",
    CASE 
      when subclass in ('Denim','Jeans') then 'denim'
      when subclass in ('Casual Pants','Joggers','Pant','Track Pant','Trousers') then 'pant_and_cargos'
      when subclass in ('Shirt') then 'shirt'
      when subclass in ('T-Shirt') then 't-shirt'
      when subclass in ('Hoodies','Sweater','Sweatshirt') then 'winter'
      when LOWER(subclass) in ( 'backpack', 'bodysuit', 'boxer', 'boxer shorts', 'bra', 'brief', 'caps', 'cloth mask', 'co-ordinates', 'dress', 'fanny bag',
       'hat', 'jacket', 'laptop bag', 'mobile card holders', 'mobile covers', 'mobile skins', 'n95', 'nehru jacket', 'protective outdoor mask',
        'pyjama', 'sandals', 'shorts', 'skirts', 'sliders', 'sling bag', 'slippers & flip flops', 'sunglasses', 'thermometer', 'top', 'top & pyjama set',
         'top & shorts set', 'vest' ) then 'other'
      else 'other_unmapped'
    END AS campaign_group,
    quantity as metric,
    gender,channel_clean
  FROM bewakoof_orders.bewakoof_bulk_sales_apr2024_oct2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-09-30' and state is null
)
SELECT 
  "Date",
  
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_denim_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_pant_and_cargos_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_shirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_shirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_shirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_tshirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_winter_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_winter_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_winter_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_other_unmapped_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_unisex_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Bewakoof'  THEN metric ELSE 0 END), 0) AS bewakoof_bulk_sales_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_denim_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_pant_and_cargos_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_shirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_shirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_shirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_tshirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_winter_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_winter_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_winter_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_other_unmapped_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_unisex_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Myntra'  THEN metric ELSE 0 END), 0) AS Myntra_bulk_sales_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_denim_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_pant_and_cargos_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_shirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_shirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_shirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_tshirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_winter_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_winter_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_winter_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_other_unmapped_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_unisex_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Amazon'  THEN metric ELSE 0 END), 0) AS Amazon_bulk_sales_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_denim_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_pant_and_cargos_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_shirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_shirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_shirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_tshirt_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_winter_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_winter_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_winter_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_other_unmapped_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Men' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_male_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender = 'Women' THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_female_national,
  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_unisex_national,

  COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart'  THEN metric ELSE 0 END), 0) AS flipkart_bulk_sales_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_denim_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_pant_and_cargos_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_shirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_shirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_shirt_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_tshirt_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_winter_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_winter_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_winter_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped_unisex_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_other_unmapped_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Men' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_male_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender = 'Women' THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_female_national,
  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart') AND gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_unisex_national,

  COALESCE(SUM(CASE WHEN channel_clean NOT IN ('Bewakoof','Myntra','Amazon','Flipkart')  THEN metric ELSE 0 END), 0) AS other_channel_bulk_sales_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim_female_national,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim_unisex_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'denim' THEN metric ELSE 0 END), 0) AS bulk_sales_denim_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos_female_national,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos_unisex_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'pant_and_cargos' THEN metric ELSE 0 END), 0) AS bulk_sales_pant_and_cargos_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_shirt_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_shirt_female_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_shirt_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt_female_national,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt_unisex_national,
  COALESCE(SUM(CASE WHEN campaign_group = 't-shirt' THEN metric ELSE 0 END), 0) AS bulk_sales_tshirt_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bulk_sales_winter_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bulk_sales_winter_female_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'winter' THEN metric ELSE 0 END), 0) AS bulk_sales_winter_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other_female_national,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unisex_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS bulk_sales_other_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped_female_national,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') and campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped_unisex_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'other_unmapped' THEN metric ELSE 0 END), 0) AS bulk_sales_other_unmapped_national,

  COALESCE(SUM(CASE WHEN gender = 'Men' THEN metric ELSE 0 END), 0) AS bulk_sales_male_national,
  COALESCE(SUM(CASE WHEN gender = 'Women' THEN metric ELSE 0 END), 0) AS bulk_sales_female_national,
  COALESCE(SUM(CASE WHEN gender not in ('Men','Women') THEN metric ELSE 0 END), 0) AS bulk_sales_unisex_national,

  sum(metric) as bulk_sales_all_national
FROM categorized
GROUP BY "Date"
ORDER BY "Date");
