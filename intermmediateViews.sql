create view DS1 as (
WITH base AS (
  SELECT 
    campaign_date,
    campaign_name,objective,region,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Delhi'), 0) AS Delhi,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM(spend) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Jammu and Kashmir'), 0) AS JKashmir,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chandigarh', 'Punjab region')), 0) AS PbC,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM traya_fb_ads.traya_fb_cmp_geo_2023_2025
  WHERE campaign_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY campaign_date, campaign_name, objective, region
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_name,objective,region, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', campaign_name,objective,region, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', campaign_name,objective,region, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi', campaign_name,objective,region, Delhi FROM base
  UNION ALL SELECT campaign_date, 'UPUtk', campaign_name,objective,region, UPUtk FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_name,objective,region, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', campaign_name,objective,region, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'Haryana', campaign_name,objective,region, Haryana FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign_name,objective,region, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PbC', campaign_name,objective,region, PbC FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign_name,objective,region, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', campaign_name,objective,region, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', campaign_name,objective,region, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', campaign_name,objective,region, Odisha FROM base
  UNION ALL SELECT campaign_date, 'Himachal_Pradesh', campaign_name,objective,region, Himachal_Pradesh FROM base
  UNION ALL SELECT campaign_date, 'NE', campaign_name,objective,region, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', campaign_name,objective,region, BiharJ FROM base
  UNION ALL SELECT campaign_date, 'JKashmir', campaign_name,objective,region, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
	    when campaign_name ilike '%AAA%' and objective = 'APP_INSTALLS' THEN 'app_aaa_geo'
	    when campaign_name ilike '%ASC%' THEN 'ASC'
	    when campaign_name ilike '%remarket%' or campaign_name ilike '%retarget%' THEN 'remarketing'
	    when objective = 'OUTCOME_LEADS' or objective = 'LINK_CLICKS' or objective = 'OUTCOME_ENGAGEMENT' THEN 'others'
	    when objective = 'OUTCOME_AWARENESS'and objective != 'APP_INSTALLS' THEN 'awareness'
	else 'manual'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'ASC' THEN metric ELSE 0 END), 0) AS Meta_ASC,
  COALESCE(SUM(CASE WHEN campaign_group = 'manual' THEN metric ELSE 0 END), 0) AS Meta_MANUAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'app_aaa_geo' THEN metric ELSE 0 END), 0) AS Meta_App_geo,
  COALESCE(SUM(CASE WHEN campaign_group = 'remarketing' THEN metric ELSE 0 END), 0) AS Meta_remarketing,
  COALESCE(SUM(CASE WHEN campaign_group = 'awareness' THEN metric ELSE 0 END), 0) AS meta_awareness,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS meta_others
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);





create view DS2 as (
WITH base AS (
  SELECT 
    campaign_date,
    campaign_type,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Delhi'), 0) AS Delhi,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Gujarat', 'Dadra and Nagar Haveli and Daman and Diu', 'Daman and Diu')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Jammu and Kashmir'), 0) AS JKashmir,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Chandigarh', 'Punjab')), 0) AS PbC,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Nagaland', 'Sikkim', 'Mizoram')), 0) AS NE
  FROM traya_gads.traya_gads_cmp_geo_2023_2025
  WHERE campaign_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY campaign_date, campaign_type
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_type, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', campaign_type, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', campaign_type, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi', campaign_type, Delhi FROM base
  UNION ALL SELECT campaign_date, 'UPUtk', campaign_type, UPUtk FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_type, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', campaign_type, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'Haryana', campaign_type, Haryana FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign_type, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PbC', campaign_type, PbC FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign_type, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', campaign_type, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', campaign_type, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', campaign_type, Odisha FROM base
  UNION ALL SELECT campaign_date, 'Himachal_Pradesh', campaign_type, Himachal_Pradesh FROM base
  UNION ALL SELECT campaign_date, 'NE', campaign_type, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', campaign_type, BiharJ FROM base
  UNION ALL SELECT campaign_date, 'JKashmir', campaign_type, JKashmir FROM base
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
	  WHEN campaign_type = 'SEARCH' then 'G_SEARCH'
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
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS Google_others
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);




create view DS3 as (
WITH base AS (
  SELECT 
    order_date,
    gender,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'karnataka'), 0) AS Karnataka,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'delhi'), 0) AS Delhi,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('tamil nadu', 'pondicherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('gujarat', 'dadra and nagar haveli')), 0) AS Gujarat,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'haryana'), 0) AS Haryana,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'west bengal'), 0) AS West_Bengal,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'kerala'), 0) AS Kerala,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'odisha'), 0) AS Odisha,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'himachal pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(tele_orders) FILTER (WHERE province = 'jammu and kashmir'), 0) AS JKashmir,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('goa', 'maharashtra')), 0) AS Maha,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('telangana', 'andhra pradesh')), 0) AS APT,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('bihar', 'jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('chhattisgarh', 'madhya pradesh')), 0) AS MP,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('uttarakhand', 'uttar pradesh')), 0) AS UPUtk,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('chandigarh', 'punjab')), 0) AS PbC,
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('assam', 'meghalaya', 'tripura', 'arunachal pradesh', 'manipur', 'mizoram', 'sikkim', 'nagaland')), 0) AS NE
  FROM traya_orders.traya_tele_sales
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date, gender
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", gender, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', gender, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', gender, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi', gender, Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk', gender, UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', gender, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', gender, Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana', gender, Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal', gender, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC', gender, PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan', gender, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', gender, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', gender, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', gender, Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh', gender, Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE', gender, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', gender, BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir', gender, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'M' then 'tele_male'
	    WHEN gender = 'F' then 'tele_female'
      ELSE 'others'
    END AS campaign_group,
    metric
  FROM unpivoted
   
UNION ALL

  SELECT 
    "Date",
    "Geo",
    'tele_all' AS campaign_group,
    metric
  FROM unpivoted
)

SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'tele_male' THEN metric ELSE 0 END), 0) AS tele_male,
  COALESCE(SUM(CASE WHEN campaign_group = 'tele_female' THEN metric ELSE 0 END), 0) AS tele_female,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS Tele_Noinfo,
  COALESCE(SUM(CASE WHEN campaign_group = 'tele_all' THEN metric ELSE 0 END), 0) AS tele_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

create view DS4 as
(WITH base AS (
  SELECT 
    order_date,
	gender,
   COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI')), 0) AS Delhi,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HARYANA')), 0) AS Haryana,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

	COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR')), 0) AS JKashmir,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HIMACHAL PRADESH')), 0) AS Himachal_Pradesh,
    
    -- Grouped states
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS UPUtk,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('PUNJAB', 'CHANDIGARH')), 0) AS PbC,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM traya_orders.traya_d2c_orders_app_new
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'APT' AS "Geo",gender, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha',gender,  Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka',gender,  Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi',gender,  Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk',gender,  UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu',gender,  Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat',gender,  Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana',gender,  Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal',gender,  West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC',gender,  PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan',gender,  Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala',gender,  Kerala FROM base
  UNION ALL SELECT order_date, 'MP',gender,  MP FROM base
  UNION ALL SELECT order_date, 'Odisha',gender,  Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh',gender,  Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE',gender,  NE FROM base
  UNION ALL SELECT order_date, 'BiharJ',gender,  BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir',gender,  JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'F' then 'APP_FEMALE_NEW'
	    WHEN gender = 'M' then 'APP_MALE_NEW'
      else 'APP_others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'APP_MALE_NEW' THEN metric ELSE 0 END), 0) AS D2C_APP_NEW_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'APP_FEMALE_NEW' THEN metric ELSE 0 END), 0) AS D2C_APP_NEW_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'APP_others' THEN metric ELSE 0 END), 0) AS D2C_APP_NEW_Noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");

create view DS5 as
(WITH base AS (
  SELECT 
    order_date,
	gender,
   COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI')), 0) AS Delhi,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HARYANA')), 0) AS Haryana,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

	COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR')), 0) AS JKashmir,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HIMACHAL PRADESH')), 0) AS Himachal_Pradesh,
    
    -- Grouped states
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS UPUtk,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('PUNJAB', 'CHANDIGARH')), 0) AS PbC,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM traya_orders.traya_d2c_orders_app_repeat
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'APT' AS "Geo",gender, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha',gender,  Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka',gender,  Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi',gender,  Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk',gender,  UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu',gender,  Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat',gender,  Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana',gender,  Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal',gender,  West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC',gender,  PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan',gender,  Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala',gender,  Kerala FROM base
  UNION ALL SELECT order_date, 'MP',gender,  MP FROM base
  UNION ALL SELECT order_date, 'Odisha',gender,  Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh',gender,  Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE',gender,  NE FROM base
  UNION ALL SELECT order_date, 'BiharJ',gender,  BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir',gender,  JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'F' then 'APP_FEMALE_REPEAT'
	  WHEN gender = 'M' then 'APP_MALE_REPEAT'
      else 'APP_others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'APP_MALE_REPEAT' THEN metric ELSE 0 END), 0) AS D2C_APP_REPEAT_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'APP_FEMALE_REPEAT' THEN metric ELSE 0 END), 0) AS D2C_APP_REPEAT_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'APP_others' THEN metric ELSE 0 END), 0) AS D2C_APP_REPEAT_Noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");

create view DS6 as
(WITH base AS (
  SELECT 
    order_date,
	gender,
   COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI')), 0) AS Delhi,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HARYANA')), 0) AS Haryana,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

	COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR')), 0) AS JKashmir,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HIMACHAL PRADESH')), 0) AS Himachal_Pradesh,
    
    -- Grouped states
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS UPUtk,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('PUNJAB', 'CHANDIGARH')), 0) AS PbC,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM traya_orders.traya_d2c_orders_web_new
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'APT' AS "Geo",gender, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha',gender,  Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka',gender,  Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi',gender,  Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk',gender,  UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu',gender,  Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat',gender,  Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana',gender,  Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal',gender,  West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC',gender,  PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan',gender,  Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala',gender,  Kerala FROM base
  UNION ALL SELECT order_date, 'MP',gender,  MP FROM base
  UNION ALL SELECT order_date, 'Odisha',gender,  Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh',gender,  Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE',gender,  NE FROM base
  UNION ALL SELECT order_date, 'BiharJ',gender,  BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir',gender,  JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'F' then 'WEB_FEMALE_NEW'
	  WHEN gender = 'M' then 'WEB_MALE_NEW'
      else 'WEB_others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'WEB_MALE_NEW' THEN metric ELSE 0 END), 0) AS D2C_WEB_NEW_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'WEB_FEMALE_NEW' THEN metric ELSE 0 END), 0) AS D2C_WEB_NEW_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'WEB_others' THEN metric ELSE 0 END), 0) AS D2C_WEB_NEW_Noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");

create view DS7 as
(WITH base AS (
  SELECT 
    order_date,
	gender,
   COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI')), 0) AS Delhi,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HARYANA')), 0) AS Haryana,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KERALA')), 0) AS Kerala,

	COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('JAMMU AND KASHMIR')), 0) AS JKashmir,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('HIMACHAL PRADESH')), 0) AS Himachal_Pradesh,
    
    -- Grouped states
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS UPUtk,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('PUNJAB', 'CHANDIGARH')), 0) AS PbC,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM traya_orders.traya_d2c_orders_web_repeat
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'APT' AS "Geo",gender, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha',gender,  Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka',gender,  Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi',gender,  Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk',gender,  UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu',gender,  Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat',gender,  Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana',gender,  Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal',gender,  West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC',gender,  PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan',gender,  Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala',gender,  Kerala FROM base
  UNION ALL SELECT order_date, 'MP',gender,  MP FROM base
  UNION ALL SELECT order_date, 'Odisha',gender,  Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh',gender,  Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE',gender,  NE FROM base
  UNION ALL SELECT order_date, 'BiharJ',gender,  BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir',gender,  JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'F' then 'WEB_FEMALE_REPEAT'
	  WHEN gender = 'M' then 'WEB_MALE_REPEAT'
      else 'WEB_others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'WEB_MALE_REPEAT' THEN metric ELSE 0 END), 0) AS D2C_WEB_REPEAT_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'WEB_FEMALE_REPEAT' THEN metric ELSE 0 END), 0) AS D2C_WEB_REPEAT_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'WEB_others' THEN metric ELSE 0 END), 0) AS D2C_WEB_REPEAT_Noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");






create view DS8 as
(WITH base AS (
  SELECT 
    order_date,
	gender,
   COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('DELHI', 'NEW DELHI', 'NATIONAL CAPITAL TERRITORY OF DELHI')), 0) AS Delhi,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('TAMIL NADU')), 0) AS Tamil_Nadu,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('GUJARAT', 'GUJRAT')), 0) AS Gujarat,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('HARYANA')), 0) AS Haryana,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('RAJASTHAN')), 0) AS Rajasthan,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('KERALA')), 0) AS Kerala,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('HIMACHAL PRADESH')), 0) AS Himachal_Pradesh,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('JAMMU', 'KASHMIR', 'JAMMU AND KASHMIR')), 0) AS JKashmir,
    
    -- Grouped states
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS UPUtk,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('PUNJAB', 'CHANDIGARH')), 0) AS PbC,
    
    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
  FROM traya_orders.traya_forms_orders_apr2024_jul2025
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'APT' AS "Geo",gender, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha',gender,  Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka',gender,  Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi',gender,  Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk',gender,  UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu',gender,  Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat',gender,  Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana',gender,  Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal',gender,  West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC',gender,  PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan',gender,  Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala',gender,  Kerala FROM base
  UNION ALL SELECT order_date, 'MP',gender,  MP FROM base
  UNION ALL SELECT order_date, 'Odisha',gender,  Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh',gender,  Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE',gender,  NE FROM base
  UNION ALL SELECT order_date, 'BiharJ',gender,  BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir',gender,  JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'M' then 'MALE'
	  WHEN gender = 'F' then 'FEMALE'
      ELSE 'others'
    END AS campaign_group,
    metric
  FROM unpivoted

  UNION ALL

  SELECT 
    "Date",
    "Geo",
    'forms_all' AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE' THEN metric ELSE 0 END), 0) AS F_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE' THEN metric ELSE 0 END), 0) AS F_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS F_Noinfo,
  COALESCE(SUM(CASE WHEN campaign_group = 'forms_all' THEN metric ELSE 0 END), 0) AS forms_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");





create view DS9 as
(WITH base AS (
  SELECT 
    campaign_date,
    campaign,
    city,
    revenue,
    CASE 
      -- Karnataka region
      WHEN UPPER(TRIM(city)) LIKE '%KARNATAKA%' OR UPPER(TRIM(city)) LIKE '%BANGALORE%' OR UPPER(TRIM(city)) LIKE '%BENGALURU%' OR UPPER(TRIM(city)) LIKE '%MYSORE%' OR UPPER(TRIM(city)) LIKE '%BELGAUM%' OR UPPER(TRIM(city)) LIKE '%MANGALORE%' OR UPPER(TRIM(city)) LIKE '%SHIMOGA%' THEN 'Karnataka'
      
      -- Delhi region  
      WHEN UPPER(TRIM(city)) LIKE '%DELHI%' OR UPPER(TRIM(city)) LIKE '%GURGAON%' OR UPPER(TRIM(city)) LIKE '%GURUGRAM%' OR UPPER(TRIM(city)) LIKE '%NOIDA%' OR UPPER(TRIM(city)) LIKE '%FARIDABAD%' THEN 'Delhi'
      
      -- Tamil Nadu region
      WHEN UPPER(TRIM(city)) LIKE '%TAMIL NADU%'  OR  UPPER(TRIM(city)) LIKE 'PUDUCHERRY' OR UPPER(TRIM(city)) LIKE '%CHENNAI%' OR UPPER(TRIM(city)) LIKE '%COIMBATORE%' OR UPPER(TRIM(city)) LIKE '%MADURAI%' OR UPPER(TRIM(city)) LIKE '%VELLORE%' OR UPPER(TRIM(city)) LIKE '%THANJAVUR%' OR UPPER(TRIM(city)) LIKE '%ERODE%' OR UPPER(TRIM(city)) LIKE '%SIVAKASI%' THEN 'Tamil_Nadu'
      
      -- Gujarat region
      WHEN UPPER(TRIM(city)) LIKE '%GUJARAT%' OR UPPER(TRIM(city)) LIKE '%GUJRAT%' OR UPPER(TRIM(city)) LIKE '%AHMEDABAD%' OR UPPER(TRIM(city)) LIKE '%SURAT%' OR UPPER(TRIM(city)) LIKE '%VADODARA%' OR UPPER(TRIM(city)) LIKE '%RAJKOT%' OR UPPER(TRIM(city)) LIKE '%JAMNAGAR%' OR UPPER(TRIM(city)) LIKE '%GANDHINAGAR%' OR UPPER(TRIM(city)) LIKE '%ANAND%' OR UPPER(TRIM(city)) LIKE '%BHARUCH%' OR UPPER(TRIM(city)) LIKE '%VALSAD%' THEN 'Gujarat'
      
      -- Haryana region
      WHEN UPPER(TRIM(city)) LIKE '%HARYANA%' OR UPPER(TRIM(city)) LIKE '%PANIPAT%' THEN 'Haryana'
      
      -- West Bengal region
      WHEN UPPER(TRIM(city)) LIKE '%WEST BENGAL%' OR UPPER(TRIM(city)) LIKE '%WESTBENGAL%' OR UPPER(TRIM(city)) LIKE '%KOLKATA%' OR UPPER(TRIM(city)) LIKE '%CALCUTTA%' OR UPPER(TRIM(city)) LIKE '%KHARAGPUR%' THEN 'West_Bengal'
      
      -- Rajasthan region
      WHEN UPPER(TRIM(city)) LIKE '%RAJASTHAN%' OR UPPER(TRIM(city)) LIKE '%JAIPUR%' OR UPPER(TRIM(city)) LIKE '%JODHPUR%' OR UPPER(TRIM(city)) LIKE '%KOTA%' OR UPPER(TRIM(city)) LIKE '%UDAIPUR%' THEN 'Rajasthan'
      
      -- Kerala region
      WHEN UPPER(TRIM(city)) LIKE '%KERALA%' OR UPPER(TRIM(city)) LIKE '%KOCHI%' OR UPPER(TRIM(city)) LIKE '%THIRUVANANTHAPURAM%' OR UPPER(TRIM(city)) LIKE '%KOZHIKODE%' OR UPPER(TRIM(city)) LIKE '%KOTTAYAM%' THEN 'Kerala'
      
      -- Odisha region
      WHEN UPPER(TRIM(city)) LIKE '%ODISHA%' OR UPPER(TRIM(city)) LIKE '%ORISSA%' OR UPPER(TRIM(city)) LIKE '%ORRISA%' OR UPPER(TRIM(city)) LIKE '%ODHISA%' OR UPPER(TRIM(city)) LIKE '%BHUBANESWAR%' OR UPPER(TRIM(city)) LIKE '%BHUBANESHWAR%' THEN 'Odisha'
      
      -- Himachal Pradesh region
      WHEN UPPER(TRIM(city)) LIKE '%HIMACHAL PRADESH%' OR UPPER(TRIM(city)) LIKE '%SHIMLA%' THEN 'Himachal_Pradesh'
      
      -- Jammu & Kashmir region
      WHEN UPPER(TRIM(city)) LIKE '%JAMMU%' OR UPPER(TRIM(city)) LIKE '%KASHMIR%' OR UPPER(TRIM(city)) LIKE '%SRINAGAR%' THEN 'JKashmir'
      
      -- Maharashtra & Goa region
      WHEN UPPER(TRIM(city)) LIKE '%NAGPUR%' OR UPPER(TRIM(city)) LIKE '%MAHARASHTRA%' OR UPPER(TRIM(city)) LIKE '%MAHARASTRA%' OR UPPER(TRIM(city)) LIKE '%MAHRASHTRA%' OR UPPER(TRIM(city)) LIKE '%MAHARASTHRA%' OR UPPER(TRIM(city)) LIKE '%MUMBAI%' OR UPPER(TRIM(city)) LIKE '%PUNE%' OR UPPER(TRIM(city)) LIKE '%GOA%' OR UPPER(TRIM(city)) LIKE '%NASHIK%' OR UPPER(TRIM(city)) LIKE '%KOLHAPUR%' OR UPPER(TRIM(city)) LIKE '%SOLAPUR%' OR UPPER(TRIM(city)) LIKE '%AURANGABAD%' OR UPPER(TRIM(city)) LIKE '%NANDED%' THEN 'Maha'
      
      -- Telangana & Andhra Pradesh region
      WHEN UPPER(TRIM(city)) LIKE '%TELANGANA%' OR UPPER(TRIM(city)) LIKE '%TELENGANA%' OR UPPER(TRIM(city)) LIKE '%ANDHRA PRADESH%' OR UPPER(TRIM(city)) LIKE '%HYDERABAD%' OR UPPER(TRIM(city)) LIKE '%VIJAYAWADA%' OR UPPER(TRIM(city)) LIKE '%NELLORE%' OR UPPER(TRIM(city)) LIKE '%WARANGAL%' THEN 'APT'
      
      -- Bihar & Jharkhand region
      WHEN UPPER(TRIM(city)) LIKE '%BIHAR%' OR UPPER(TRIM(city)) LIKE '%JHARKHAND%' OR UPPER(TRIM(city)) LIKE '%PATNA%' OR UPPER(TRIM(city)) LIKE '%RANCHI%' OR UPPER(TRIM(city)) LIKE '%JAMSHEDPUR%' OR UPPER(TRIM(city)) LIKE '%DHANBAD%' THEN 'BiharJ'
      
      -- Madhya Pradesh & Chhattisgarh region
      WHEN UPPER(TRIM(city)) LIKE '%BHOPAL%' OR UPPER(TRIM(city)) LIKE '%MADHYA PRADESH%' OR UPPER(TRIM(city)) LIKE '%MADHYAPRADESH%' OR UPPER(TRIM(city)) LIKE '%CHHATTISGARH%' OR UPPER(TRIM(city)) LIKE '%CHATTISGARH%' OR UPPER(TRIM(city)) LIKE '%INDORE%' OR UPPER(TRIM(city)) LIKE '%RAIPUR%' OR UPPER(TRIM(city)) LIKE '%JABALPUR%' OR UPPER(TRIM(city)) LIKE '%GWALIOR%' THEN 'MP'
      
      -- Uttar Pradesh & Uttarakhand region
      WHEN UPPER(TRIM(city)) LIKE '%VARANASI%' OR UPPER(TRIM(city)) LIKE 'HALDWANI' OR UPPER(TRIM(city)) LIKE '%GHAZIABAD%' OR UPPER(TRIM(city)) LIKE '%UTTAR PRADESH%' OR UPPER(TRIM(city)) LIKE '%UTTARPRADESH%' OR UPPER(TRIM(city)) LIKE '%UTTAR PARDESH%' OR UPPER(TRIM(city)) LIKE '%UTTER PRADESH%' OR UPPER(TRIM(city)) LIKE '%UTTARAKHAND%' OR UPPER(TRIM(city)) LIKE '%UTTRAKHAND%' OR UPPER(TRIM(city)) LIKE '%LUCKNOW%' OR UPPER(TRIM(city)) LIKE '%KANPUR%' OR UPPER(TRIM(city)) LIKE '%AGRA%' OR UPPER(TRIM(city)) LIKE '%DEHRADUN%' OR UPPER(TRIM(city)) LIKE '%ALLAHABAD%' OR UPPER(TRIM(city)) LIKE '%HARIDWAR%' OR UPPER(TRIM(city)) LIKE '%MATHURA%' THEN 'UPUtk'
      
      -- Punjab & Chandigarh region
      WHEN UPPER(TRIM(city)) LIKE '%PUNJAB%' OR UPPER(TRIM(city)) LIKE '%CHANDIGARH%' OR UPPER(TRIM(city)) LIKE '%LUDHIANA%' OR UPPER(TRIM(city)) LIKE '%AMRITSAR%' OR UPPER(TRIM(city)) LIKE '%SANGRUR%' THEN 'PbC'
      
      -- North East region
      WHEN UPPER(TRIM(city)) LIKE '%ASSAM%' OR UPPER(TRIM(city)) LIKE '%MEGHALAYA%' OR UPPER(TRIM(city)) LIKE '%TRIPURA%' OR UPPER(TRIM(city)) LIKE '%ARUNACHAL PRADESH%' OR UPPER(TRIM(city)) LIKE '%NAGALAND%' OR UPPER(TRIM(city)) LIKE '%MANIPUR%' OR UPPER(TRIM(city)) LIKE '%MIZORAM%' OR UPPER(TRIM(city)) LIKE '%SIKKIM%' OR UPPER(TRIM(city)) LIKE '%GUWAHATI%' OR UPPER(TRIM(city)) LIKE '%AGARTALA%' OR UPPER(TRIM(city)) LIKE '%SHILLONG%' OR UPPER(TRIM(city)) LIKE '%SILCHAR%' THEN 'NE'
      
      ELSE 'UNMAPPED'
    END AS geo_region
  FROM traya_other_ads.traya_google_dv
  WHERE campaign_date BETWEEN '2023-01-01' AND '2025-07-14'
),
aggregated AS (
  SELECT 
    campaign_date,
    campaign,
    SUM(CASE WHEN geo_region = 'Karnataka' THEN revenue ELSE 0 END) AS Karnataka,
    SUM(CASE WHEN geo_region = 'Delhi' THEN revenue ELSE 0 END) AS Delhi,
    SUM(CASE WHEN geo_region = 'Tamil_Nadu' THEN revenue ELSE 0 END) AS Tamil_Nadu,
    SUM(CASE WHEN geo_region = 'Gujarat' THEN revenue ELSE 0 END) AS Gujarat,
    SUM(CASE WHEN geo_region = 'Haryana' THEN revenue ELSE 0 END) AS Haryana,
    SUM(CASE WHEN geo_region = 'West_Bengal' THEN revenue ELSE 0 END) AS West_Bengal,
    SUM(CASE WHEN geo_region = 'Rajasthan' THEN revenue ELSE 0 END) AS Rajasthan,
    SUM(CASE WHEN geo_region = 'Kerala' THEN revenue ELSE 0 END) AS Kerala,
    SUM(CASE WHEN geo_region = 'Odisha' THEN revenue ELSE 0 END) AS Odisha,
    SUM(CASE WHEN geo_region = 'Himachal_Pradesh' THEN revenue ELSE 0 END) AS Himachal_Pradesh,
    SUM(CASE WHEN geo_region = 'JKashmir' THEN revenue ELSE 0 END) AS JKashmir,
    SUM(CASE WHEN geo_region = 'Maha' THEN revenue ELSE 0 END) AS Maha,
    SUM(CASE WHEN geo_region = 'APT' THEN revenue ELSE 0 END) AS APT,
    SUM(CASE WHEN geo_region = 'BiharJ' THEN revenue ELSE 0 END) AS BiharJ,
    SUM(CASE WHEN geo_region = 'MP' THEN revenue ELSE 0 END) AS MP,
    SUM(CASE WHEN geo_region = 'UPUtk' THEN revenue ELSE 0 END) AS UPUtk,
    SUM(CASE WHEN geo_region = 'PbC' THEN revenue ELSE 0 END) AS PbC,
    SUM(CASE WHEN geo_region = 'NE' THEN revenue ELSE 0 END) AS NE
  FROM base
  GROUP BY campaign_date, campaign
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign, APT AS metric FROM aggregated
  UNION ALL SELECT campaign_date, 'Maha', campaign, Maha FROM aggregated
  UNION ALL SELECT campaign_date, 'Karnataka', campaign, Karnataka FROM aggregated
  UNION ALL SELECT campaign_date, 'Delhi', campaign, Delhi FROM aggregated
  UNION ALL SELECT campaign_date, 'UPUtk', campaign, UPUtk FROM aggregated
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign, Tamil_Nadu FROM aggregated
  UNION ALL SELECT campaign_date, 'Gujarat', campaign, Gujarat FROM aggregated
  UNION ALL SELECT campaign_date, 'Haryana', campaign, Haryana FROM aggregated
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign, West_Bengal FROM aggregated
  UNION ALL SELECT campaign_date, 'PbC', campaign, PbC FROM aggregated
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign, Rajasthan FROM aggregated
  UNION ALL SELECT campaign_date, 'Kerala', campaign, Kerala FROM aggregated
  UNION ALL SELECT campaign_date, 'MP', campaign, MP FROM aggregated
  UNION ALL SELECT campaign_date, 'Odisha', campaign, Odisha FROM aggregated
  UNION ALL SELECT campaign_date, 'Himachal_Pradesh', campaign, Himachal_Pradesh FROM aggregated
  UNION ALL SELECT campaign_date, 'NE', campaign, NE FROM aggregated
  UNION ALL SELECT campaign_date, 'BiharJ', campaign, BiharJ FROM aggregated
  UNION ALL SELECT campaign_date, 'JKashmir', campaign, JKashmir FROM aggregated
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN campaign ILIKE '%sale%' THEN 'DV_SALES'
      WHEN campaign ILIKE '%retarget%' OR campaign ILIKE '%remarket%' THEN 'DV_RETARGET'
      ELSE 'DV_BRAND'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'DV_SALES' THEN metric ELSE 0 END), 0) AS DV_SALES,
  COALESCE(SUM(CASE WHEN campaign_group = 'DV_RETARGET' THEN metric ELSE 0 END), 0) AS DV_RETARGET,
  COALESCE(SUM(CASE WHEN campaign_group = 'DV_BRAND' THEN metric ELSE 0 END), 0) AS DV_BRAND
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");






create view DS10 as (
WITH base AS (
  SELECT 
    order_date,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Delhi'), 0) AS Delhi,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Jammu and Kashmir'), 0) AS JKashmir,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Chandigarh', 'Punjab region')), 0) AS PbC,
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM traya_other_ads.traya_ctv_23may25_2july25
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha',  Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka',  Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi',  Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk',  UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat',  Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana',  Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal',  West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC',  PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan',  Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala',  Kerala FROM base
  UNION ALL SELECT order_date, 'MP',  MP FROM base
  UNION ALL SELECT order_date, 'Odisha',  Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh',  Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE',  NE FROM base
  UNION ALL SELECT order_date, 'BiharJ',  BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir',  JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    'ctv' AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'ctv' THEN metric ELSE 0 END), 0) AS ctv
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);



create view DS11 as (
WITH base AS (
  SELECT 
    order_date,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Delhi'), 0) AS Delhi,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Jammu and Kashmir'), 0) AS JKashmir,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Chandigarh', 'Punjab region')), 0) AS PbC,
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM traya_other_ads.traya_ytb_tv_23may25_2july25
  WHERE order_date BETWEEN '2023-01-01' AND '2025-07-14'
  GROUP BY order_date
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha',  Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka',  Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi',  Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk',  UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat',  Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana',  Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal',  West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC',  PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan',  Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala',  Kerala FROM base
  UNION ALL SELECT order_date, 'MP',  MP FROM base
  UNION ALL SELECT order_date, 'Odisha',  Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh',  Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE',  NE FROM base
  UNION ALL SELECT order_date, 'BiharJ',  BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir',  JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    'yt' AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'yt' THEN metric ELSE 0 END), 0) AS yt
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);




create view DS_meta_nogeo as (with categorized as(SELECT 
    campaign_date,
    CASE 
	    when campaign_name ilike '%AAA%' and objective = 'APP_INSTALLS' THEN 'app_aaa_n'
	    when campaign_name ilike '%ASC%' THEN 'ASC_n'
	    when campaign_name ilike '%remarket%' or campaign_name ilike '%retarget%' THEN 'remarketing_n'
	    when objective = 'OUTCOME_LEADS' or objective = 'LINK_CLICKS' or objective = 'OUTCOME_ENGAGEMENT' THEN 'others_n'
	    when objective = 'OUTCOME_AWARENESS'and objective != 'APP_INSTALLS' THEN 'awareness_n'
	else 'manual_n'
	END AS campaign_group,
    spend
  FROM traya_fb_ads.traya_fb_cmp_geo_2023_2025
  where (region = 'All (Automated App Ads)' or region is null) and campaign_date between '2023-01-01' and '2025-07-14')
SELECT 
  campaign_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'app_aaa_n' THEN spend ELSE 0 END), 0) AS app_aaa_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'ASC_n' THEN spend ELSE 0 END), 0) AS ASC_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_n' THEN spend ELSE 0 END), 0) AS others_meta_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'remarketing_n' THEN spend ELSE 0 END), 0) AS remarketing_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'awareness_n' THEN spend ELSE 0 END), 0) AS awareness_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'manual_n' THEN spend ELSE 0 END), 0) AS manual_NATIONAL
FROM categorized
GROUP BY campaign_date
ORDER BY campaign_date);

create view DS_gdv_nogeo as (with categorized as(SELECT 
    campaign_Date,
    CASE 
      WHEN campaign ILIKE '%sale%' THEN 'DV_SALES_n'
      WHEN campaign ILIKE '%retarget%' OR campaign ILIKE '%remarket%' THEN 'DV_RETARGET_n'
      ELSE 'DV_BRAND_n'
    END AS campaign_group,
    revenue
  FROM traya_other_ads.traya_google_dv
  where (city = 'Unknown' or city is null) and campaign_date between '2023-01-01' and '2025-07-14')
SELECT 
  campaign_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'DV_SALES_n' THEN revenue ELSE 0 END), 0) AS DV_SALES_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'DV_RETARGET_n' THEN revenue ELSE 0 END), 0) AS DV_RETARGET_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'DV_BRAND_n' THEN revenue ELSE 0 END), 0) AS DV_BRAND_NATIONAL
FROM categorized
GROUP BY campaign_date
ORDER BY campaign_date);

create view DS_forms_nogeo as (with categorized as(SELECT 
    order_date,
    CASE 
      WHEN gender = 'M' then 'MALE_n'
	  WHEN gender = 'F' then 'FEMALE_n'
      ELSE 'others_n'
    END AS campaign_group,
    total_form_filled
  FROM traya_orders.traya_forms_orders_apr2024_jul2025
  where (region = 'NA' or region is null) and order_date between '2023-01-01' and '2025-07-14')
SELECT 
  order_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE_n' THEN total_form_filled ELSE 0 END), 0) AS FORMS_MALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE_n' THEN total_form_filled ELSE 0 END), 0) AS FORMS_FEMALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_n' THEN total_form_filled ELSE 0 END), 0) AS forms_noinfo_NATIONAL
FROM categorized
GROUP BY order_date
ORDER BY order_date);