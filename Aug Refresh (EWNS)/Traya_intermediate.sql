create view DS1 as (
WITH base AS (
  SELECT 
    campaign_date,
    campaign_name,objective,region,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Goa', 'Maharashtra','Gujarat', 'Dadra and Nagar Haveli','Rajasthan')), 0) AS West,

    COALESCE(SUM(spend) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Chandigarh', 'Punjab region','Delhi','Haryana','Jammu and Kashmir','Himachal Pradesh')), 0) AS North,

    COALESCE(SUM(spend) FILTER (WHERE region IN ('Bihar', 'Jharkhand','West Bengal','Chhattisgarh', 'Madhya Pradesh','Odisha','Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS EAST,

    COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh','Karnataka','Tamil Nadu', 'Puducherry','Kerala')), 0) AS SOUTH

  FROM traya_fb_ads.traya_fb_cmp_geo_2023_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY campaign_date, campaign_name, objective, region
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'West' AS "Geo", campaign_name,objective,region, West AS metric FROM base
  UNION ALL SELECT campaign_date, 'North', campaign_name,objective,region, North FROM base
  UNION ALL SELECT campaign_date, 'East', campaign_name,objective,region, East FROM base
  UNION ALL SELECT campaign_date, 'South', campaign_name,objective,region, South FROM base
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





CREATE VIEW DS2 AS (
WITH geo_data AS (
  SELECT 
    campaign_date,
    campaign_type,
    spend,
    COALESCE(geo_state, geo_region) AS geo
  FROM traya_gads.traya_gads_cmp_geo_2023_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-08-31'
),
base AS (
  SELECT 
    campaign_date,
    campaign_type,
    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Goa', 'Maharashtra','Gujarat', 'Dadra and Nagar Haveli and Daman and Diu', 'Daman and Diu','Rajasthan')), 0) AS West,

    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Uttarakhand', 'Uttar Pradesh','Chandigarh', 'Punjab','Delhi','Haryana','Jammu and Kashmir','Himachal Pradesh')), 0) AS North,

    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Bihar', 'Jharkhand','West Bengal','Chhattisgarh', 'Madhya Pradesh','Odisha','Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS EAST,

    COALESCE(SUM(spend) FILTER (WHERE geo IN ('Telangana', 'Andhra Pradesh','Karnataka','Tamil Nadu', 'Puducherry','Kerala')), 0) AS South

  FROM geo_data
  GROUP BY campaign_date, campaign_type
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'West' AS "Geo", campaign_type, West AS metric FROM base
  UNION ALL SELECT campaign_date, 'North', campaign_type, North FROM base
  UNION ALL SELECT campaign_date, 'East', campaign_type, East FROM base
  UNION ALL SELECT campaign_date, 'South', campaign_type, South FROM base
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
    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('goa', 'maharashtra','gujarat', 'dadra and nagar haveli','rajasthan')), 0) AS West,

    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('uttarakhand', 'uttar pradesh','delhi','chandigarh', 'punjab','haryana','jammu and kashmir','himachal pradesh')), 0) AS North,

    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('bihar', 'jharkhand','west bengal','chhattisgarh', 'madhya pradesh','odisha','assam', 'meghalaya', 'tripura', 'arunachal pradesh', 'manipur', 'mizoram', 'sikkim', 'nagaland')), 0) AS East,

    COALESCE(SUM(tele_orders) FILTER (WHERE province IN ('tamil nadu', 'pondicherry','karnataka','kerala','telangana', 'andhra pradesh')), 0) AS South

  FROM traya_orders.traya_tele_sales_feb2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date, gender
),
unpivoted AS (
  SELECT order_date AS "Date", 'West' AS "Geo", gender, West AS metric FROM base
  UNION ALL SELECT order_date, 'North', gender, North FROM base
  UNION ALL SELECT order_date, 'East', gender, East FROM base
  UNION ALL SELECT order_date, 'South', gender, South FROM base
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
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA','GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI','RAJASTHAN')), 0) AS West,

    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI','UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND',
        'PUNJAB', 'CHANDIGARH','HARYANA','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS North,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL','ODISHA', 'ORISSA', 'ORRISA', 'ODHISA','BIHAR', 'JHARKHAND','MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH',
        'ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS EAST,

   COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE','TAMIL NADU', 'PONDICHERRY','KERALA','TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS South   
    
  FROM traya_orders.traya_d2c_orders_new_jan2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_source = 'app'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'West' AS "Geo",gender, West AS metric FROM base
  UNION ALL SELECT order_date, 'North',gender,  North FROM base
  UNION ALL SELECT order_date, 'East',gender,  East FROM base
  UNION ALL SELECT order_date, 'South',gender,  South FROM base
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
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA','GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI','RAJASTHAN')), 0) AS West,

    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI','UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND',
        'PUNJAB', 'CHANDIGARH','HARYANA','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS North,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL','ODISHA', 'ORISSA', 'ORRISA', 'ODHISA','BIHAR', 'JHARKHAND','MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH',
        'ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS EAST,

   COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE','TAMIL NADU', 'PONDICHERRY','KERALA','TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS South

  FROM traya_orders.traya_d2c_orders_repeat_jan2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_source = 'app'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'West' AS "Geo",gender, West AS metric FROM base
  UNION ALL SELECT order_date, 'North',gender,  North FROM base
  UNION ALL SELECT order_date, 'East',gender,  East FROM base
  UNION ALL SELECT order_date, 'South',gender,  South FROM base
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
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA','GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI','RAJASTHAN')), 0) AS West,

    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI','UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND',
        'PUNJAB', 'CHANDIGARH','HARYANA','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS North,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL','ODISHA', 'ORISSA', 'ORRISA', 'ODHISA','BIHAR', 'JHARKHAND','MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH',
        'ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS EAST,

   COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE','TAMIL NADU', 'PONDICHERRY','KERALA','TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS South
    
  FROM traya_orders.traya_d2c_orders_new_jan2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_source IN ('web_native','web_shopify')
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'West' AS "Geo",gender, West AS metric FROM base
  UNION ALL SELECT order_date, 'North',gender,  North FROM base
  UNION ALL SELECT order_date, 'East',gender,  East FROM base
  UNION ALL SELECT order_date, 'South',gender,  South FROM base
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
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA','GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI','RAJASTHAN')), 0) AS West,

    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI','UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND',
        'PUNJAB', 'CHANDIGARH','HARYANA','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS North,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL','ODISHA', 'ORISSA', 'ORRISA', 'ODHISA','BIHAR', 'JHARKHAND','MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH',
        'ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS EAST,

   COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE','TAMIL NADU', 'PONDICHERRY','KERALA','TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS South    
    
  FROM traya_orders.traya_d2c_orders_repeat_jan2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_source IN ('web_native','web_shopify')
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'West' AS "Geo",gender, West AS metric FROM base
  UNION ALL SELECT order_date, 'North',gender,  North FROM base
  UNION ALL SELECT order_date, 'East',gender,  East FROM base
  UNION ALL SELECT order_date, 'South',gender,  South FROM base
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
        UPPER(TRIM(region)) IN ('GUJARAT', 'GUJRAT','MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA','RAJASTHAN')), 0) AS West,

    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('DELHI', 'NEW DELHI', 'NATIONAL CAPITAL TERRITORY OF DELHI','HARYANA','HIMACHAL PRADESH','JAMMU', 'KASHMIR', 'JAMMU AND KASHMIR',
        'UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND','PUNJAB', 'CHANDIGARH')), 0) AS North,

    COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('WEST BENGAL', 'WESTBENGAL','ODISHA', 'ORISSA', 'ORRISA', 'ODHISA','BIHAR', 'JHARKHAND','MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH',
        'ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS East,

   COALESCE(SUM(total_form_filled) FILTER (WHERE 
        UPPER(TRIM(region)) IN ('KARNATAKA', 'BANGALORE','TAMIL NADU','KERALA','TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS South
    
  FROM traya_orders.traya_forms_orders_apr2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT order_date AS "Date", 'West' AS "Geo",gender, West AS metric FROM base
  UNION ALL SELECT order_date, 'North',gender,  North FROM base
  UNION ALL SELECT order_date, 'East',gender,  East FROM base
  UNION ALL SELECT order_date, 'South',gender,  South FROM base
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




-- see this
create view DS9 as
(WITH base AS (
  SELECT 
    campaign_date,
    campaign,
    city,
    revenue,
    CASE 
      -- Maharashtra & Goa region
      WHEN UPPER(TRIM(city)) LIKE '%NAGPUR%' OR UPPER(TRIM(city)) LIKE '%MAHARASHTRA%' OR UPPER(TRIM(city)) LIKE '%MAHARASTRA%' OR UPPER(TRIM(city)) LIKE '%MAHRASHTRA%' OR UPPER(TRIM(city)) LIKE '%MAHARASTHRA%' OR UPPER(TRIM(city)) LIKE '%MUMBAI%' OR UPPER(TRIM(city)) LIKE '%PUNE%' OR UPPER(TRIM(city)) LIKE '%GOA%' OR UPPER(TRIM(city)) LIKE '%NASHIK%' OR UPPER(TRIM(city)) LIKE '%KOLHAPUR%' OR UPPER(TRIM(city)) LIKE '%SOLAPUR%' OR UPPER(TRIM(city)) LIKE '%AURANGABAD%' OR UPPER(TRIM(city)) LIKE '%NANDED%' OR
      -- Gujarat region
         UPPER(TRIM(city)) LIKE '%GUJARAT%' OR UPPER(TRIM(city)) LIKE '%GUJRAT%' OR UPPER(TRIM(city)) LIKE '%AHMEDABAD%' OR UPPER(TRIM(city)) LIKE '%SURAT%' OR UPPER(TRIM(city)) LIKE '%VADODARA%' OR UPPER(TRIM(city)) LIKE '%RAJKOT%' OR UPPER(TRIM(city)) LIKE '%JAMNAGAR%' OR UPPER(TRIM(city)) LIKE '%GANDHINAGAR%' OR UPPER(TRIM(city)) LIKE '%ANAND%' OR UPPER(TRIM(city)) LIKE '%BHARUCH%' OR UPPER(TRIM(city)) LIKE '%VALSAD%' OR
      -- Rajasthan region
         UPPER(TRIM(city)) LIKE '%RAJASTHAN%' OR UPPER(TRIM(city)) LIKE '%JAIPUR%' OR UPPER(TRIM(city)) LIKE '%JODHPUR%' OR UPPER(TRIM(city)) LIKE '%KOTA%' OR UPPER(TRIM(city)) LIKE '%UDAIPUR%' THEN 'West'
      
      -- Delhi region  
      WHEN UPPER(TRIM(city)) LIKE '%DELHI%' OR UPPER(TRIM(city)) LIKE '%GURGAON%' OR UPPER(TRIM(city)) LIKE '%GURUGRAM%' OR UPPER(TRIM(city)) LIKE '%NOIDA%' OR UPPER(TRIM(city)) LIKE '%FARIDABAD%' OR
      -- Haryana region
         UPPER(TRIM(city)) LIKE '%HARYANA%' OR UPPER(TRIM(city)) LIKE '%PANIPAT%' OR
      -- Himachal Pradesh region
         UPPER(TRIM(city)) LIKE '%HIMACHAL PRADESH%' OR UPPER(TRIM(city)) LIKE '%SHIMLA%' OR
      -- Jammu & Kashmir region
         UPPER(TRIM(city)) LIKE '%JAMMU%' OR UPPER(TRIM(city)) LIKE '%KASHMIR%' OR UPPER(TRIM(city)) LIKE '%SRINAGAR%' OR
      -- Uttar Pradesh & Uttarakhand region
         UPPER(TRIM(city)) LIKE '%VARANASI%' OR UPPER(TRIM(city)) LIKE 'HALDWANI' OR UPPER(TRIM(city)) LIKE '%GHAZIABAD%' OR UPPER(TRIM(city)) LIKE '%UTTAR PRADESH%' OR UPPER(TRIM(city)) LIKE '%UTTARPRADESH%' OR UPPER(TRIM(city)) LIKE '%UTTAR PARDESH%' OR UPPER(TRIM(city)) LIKE '%UTTER PRADESH%' OR UPPER(TRIM(city)) LIKE '%UTTARAKHAND%' OR UPPER(TRIM(city)) LIKE '%UTTRAKHAND%' OR UPPER(TRIM(city)) LIKE '%LUCKNOW%' OR UPPER(TRIM(city)) LIKE '%KANPUR%' OR UPPER(TRIM(city)) LIKE '%AGRA%' OR UPPER(TRIM(city)) LIKE '%DEHRADUN%' OR UPPER(TRIM(city)) LIKE '%ALLAHABAD%' OR UPPER(TRIM(city)) LIKE '%HARIDWAR%' OR UPPER(TRIM(city)) LIKE '%MATHURA%' OR
      -- Punjab & Chandigarh region
         UPPER(TRIM(city)) LIKE '%PUNJAB%' OR UPPER(TRIM(city)) LIKE '%CHANDIGARH%' OR UPPER(TRIM(city)) LIKE '%LUDHIANA%' OR UPPER(TRIM(city)) LIKE '%AMRITSAR%' OR UPPER(TRIM(city)) LIKE '%SANGRUR%' THEN 'North'
      
      -- West Bengal region
      WHEN UPPER(TRIM(city)) LIKE '%WEST BENGAL%' OR UPPER(TRIM(city)) LIKE '%WESTBENGAL%' OR UPPER(TRIM(city)) LIKE '%KOLKATA%' OR UPPER(TRIM(city)) LIKE '%CALCUTTA%' OR UPPER(TRIM(city)) LIKE '%KHARAGPUR%' OR
      -- Odisha region
        UPPER(TRIM(city)) LIKE '%ODISHA%' OR UPPER(TRIM(city)) LIKE '%ORISSA%' OR UPPER(TRIM(city)) LIKE '%ORRISA%' OR UPPER(TRIM(city)) LIKE '%ODHISA%' OR UPPER(TRIM(city)) LIKE '%BHUBANESWAR%' OR UPPER(TRIM(city)) LIKE '%BHUBANESHWAR%' or
      -- Bihar & Jharkhand region
        UPPER(TRIM(city)) LIKE '%BIHAR%' OR UPPER(TRIM(city)) LIKE '%JHARKHAND%' OR UPPER(TRIM(city)) LIKE '%PATNA%' OR UPPER(TRIM(city)) LIKE '%RANCHI%' OR UPPER(TRIM(city)) LIKE '%JAMSHEDPUR%' OR UPPER(TRIM(city)) LIKE '%DHANBAD%' or
      -- Madhya Pradesh & Chhattisgarh region
        UPPER(TRIM(city)) LIKE '%BHOPAL%' OR UPPER(TRIM(city)) LIKE '%MADHYA PRADESH%' OR UPPER(TRIM(city)) LIKE '%MADHYAPRADESH%' OR UPPER(TRIM(city)) LIKE '%CHHATTISGARH%' OR UPPER(TRIM(city)) LIKE '%CHATTISGARH%' OR UPPER(TRIM(city)) LIKE '%INDORE%' OR UPPER(TRIM(city)) LIKE '%RAIPUR%' OR UPPER(TRIM(city)) LIKE '%JABALPUR%' OR UPPER(TRIM(city)) LIKE '%GWALIOR%' or
      -- North East region
        UPPER(TRIM(city)) LIKE '%ASSAM%' OR UPPER(TRIM(city)) LIKE '%MEGHALAYA%' OR UPPER(TRIM(city)) LIKE '%TRIPURA%' OR UPPER(TRIM(city)) LIKE '%ARUNACHAL PRADESH%' OR UPPER(TRIM(city)) LIKE '%NAGALAND%' OR UPPER(TRIM(city)) LIKE '%MANIPUR%' OR UPPER(TRIM(city)) LIKE '%MIZORAM%' OR UPPER(TRIM(city)) LIKE '%SIKKIM%' OR UPPER(TRIM(city)) LIKE '%GUWAHATI%' OR UPPER(TRIM(city)) LIKE '%AGARTALA%' OR UPPER(TRIM(city)) LIKE '%SHILLONG%' OR UPPER(TRIM(city)) LIKE '%SILCHAR%' THEN 'East'
      
      -- Karnataka region
      WHEN UPPER(TRIM(city)) LIKE '%KARNATAKA%' OR UPPER(TRIM(city)) LIKE '%BANGALORE%' OR UPPER(TRIM(city)) LIKE '%BENGALURU%' OR UPPER(TRIM(city)) LIKE '%MYSORE%' OR UPPER(TRIM(city)) LIKE '%BELGAUM%' OR UPPER(TRIM(city)) LIKE '%MANGALORE%' OR UPPER(TRIM(city)) LIKE '%SHIMOGA%' or
      -- Tamil Nadu region
        UPPER(TRIM(city)) LIKE '%TAMIL NADU%'  OR  UPPER(TRIM(city)) LIKE 'PUDUCHERRY' OR UPPER(TRIM(city)) LIKE '%CHENNAI%' OR UPPER(TRIM(city)) LIKE '%COIMBATORE%' OR UPPER(TRIM(city)) LIKE '%MADURAI%' OR UPPER(TRIM(city)) LIKE '%VELLORE%' OR UPPER(TRIM(city)) LIKE '%THANJAVUR%' OR UPPER(TRIM(city)) LIKE '%ERODE%' OR UPPER(TRIM(city)) LIKE '%SIVAKASI%' or
      -- Kerala region
        UPPER(TRIM(city)) LIKE '%KERALA%' OR UPPER(TRIM(city)) LIKE '%KOCHI%' OR UPPER(TRIM(city)) LIKE '%THIRUVANANTHAPURAM%' OR UPPER(TRIM(city)) LIKE '%KOZHIKODE%' OR UPPER(TRIM(city)) LIKE '%KOTTAYAM%' or
      -- Telangana & Andhra Pradesh region
        UPPER(TRIM(city)) LIKE '%TELANGANA%' OR UPPER(TRIM(city)) LIKE '%TELENGANA%' OR UPPER(TRIM(city)) LIKE '%ANDHRA PRADESH%' OR UPPER(TRIM(city)) LIKE '%HYDERABAD%' OR UPPER(TRIM(city)) LIKE '%VIJAYAWADA%' OR UPPER(TRIM(city)) LIKE '%NELLORE%' OR UPPER(TRIM(city)) LIKE '%WARANGAL%' THEN 'South'
      
      ELSE 'UNMAPPED'
    END AS geo_region
  FROM traya_other_ads.traya_google_dv
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-08-31'
),
aggregated AS (
  SELECT 
    campaign_date,
    campaign,
    SUM(CASE WHEN geo_region = 'West' THEN revenue ELSE 0 END) AS West,
    SUM(CASE WHEN geo_region = 'North' THEN revenue ELSE 0 END) AS North,
    SUM(CASE WHEN geo_region = 'East' THEN revenue ELSE 0 END) AS East,
    SUM(CASE WHEN geo_region = 'South' THEN revenue ELSE 0 END) AS South
  FROM base
  GROUP BY campaign_date, campaign
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'West' AS "Geo", campaign, West AS metric FROM aggregated
  UNION ALL SELECT campaign_date, 'North', campaign, North FROM aggregated
  UNION ALL SELECT campaign_date, 'East', campaign, East FROM aggregated
  UNION ALL SELECT campaign_date, 'South', campaign, South FROM aggregated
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
    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Goa', 'Maharashtra','Gujarat', 'Dadra and Nagar Haveli', 'Daman and Diu','Rajasthan')), 0) AS West,

    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Chandigarh', 'Punjab', 'National Capital Territory of Delhi','Haryana','Jammu and Kashmir','Himachal Pradesh')), 0) AS North,

    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Bihar', 'Jharkhand','West Bengal','Chhattisgarh', 'Madhya Pradesh','Odisha','Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS EAST,

    COALESCE(SUM("Spends(INR)") FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh','Karnataka','Tamil Nadu', 'Puducherry','Kerala')), 0) AS SOUTH

  FROM traya_other_ads.traya_ctv_23may25_2july25
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date
),
unpivoted AS (
  SELECT order_date AS "Date", 'West' AS "Geo",  West AS metric FROM base
  UNION ALL SELECT order_date, 'North',  North FROM base
  UNION ALL SELECT order_date, 'East',  East FROM base
  UNION ALL SELECT order_date, 'South',  South FROM base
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
    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Goa', 'Maharashtra','Gujarat', 'Dadra and Nagar Haveli', 'Daman and Diu','Rajasthan')), 0) AS West,

    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Chandigarh', 'Punjab', 'National Capital Territory of Delhi','Haryana','Jammu and Kashmir','Himachal Pradesh')), 0) AS North,

    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Bihar', 'Jharkhand','West Bengal','Chhattisgarh', 'Madhya Pradesh','Odisha','Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS EAST,

    COALESCE(SUM("Spend(INR)") FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh','Karnataka','Tamil Nadu', 'Puducherry','Kerala')), 0) AS SOUTH

  FROM traya_other_ads.traya_ytb_tv_23may25_2july25
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date
),
unpivoted AS (
  SELECT order_date AS "Date", 'West' AS "Geo",  West AS metric FROM base
  UNION ALL SELECT order_date, 'North',  North FROM base
  UNION ALL SELECT order_date, 'East',  East FROM base
  UNION ALL SELECT order_date, 'South',  South FROM base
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


create view DS12 as (
WITH base AS (
  SELECT 
    install_date,gender,
    COALESCE(SUM(signup) FILTER (WHERE region IN ('Goa', 'Maharashtra','Gujarat', 'Dadra and Nagar Haveli', 'Daman and Diu','Rajasthan')), 0) AS West,

    COALESCE(SUM(signup) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Chandigarh', 'Punjab', 'National Capital Territory of Delhi','Haryana','Jammu and Kashmir','Himachal Pradesh')), 0) AS North,

    COALESCE(SUM(signup) FILTER (WHERE region IN ('Bihar', 'Jharkhand','West Bengal','Chhattisgarh', 'Madhya Pradesh','Odisha','Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS EAST,

    COALESCE(SUM(signup) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh','Karnataka','Tamil Nadu', 'Puducherry','Kerala')), 0) AS SOUTH

  FROM traya_orders.traya_app_signups_geolift_feb2024_aug2025
  WHERE install_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY install_date,gender
),
unpivoted AS (
  SELECT gender, install_date AS "Date", 'West' AS "Geo", West AS metric FROM base
  UNION ALL SELECT gender, install_date, 'North', North FROM base
  UNION ALL SELECT gender, install_date, 'East', East FROM base
  UNION ALL SELECT gender, install_date, 'South', South FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'M' then 'MALE_i'
	    WHEN gender = 'F' then 'FEMALE_i'
      ELSE 'others_i'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE_i' THEN metric ELSE 0 END), 0) AS app_signups_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE_i' THEN metric ELSE 0 END), 0) AS app_signups_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_i' THEN metric ELSE 0 END), 0) AS app_signups_noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

create view DS13 as (
WITH base AS (
  SELECT 
    install_date,
    COALESCE(SUM(installs) FILTER (WHERE region IN ('Goa', 'Maharashtra','Gujarat', 'Dadra and Nagar Haveli', 'Daman and Diu','Rajasthan')), 0) AS West,

    COALESCE(SUM(installs) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Chandigarh', 'Punjab', 'National Capital Territory of Delhi','Haryana','Jammu and Kashmir','Himachal Pradesh')), 0) AS North,

    COALESCE(SUM(installs) FILTER (WHERE region IN ('Bihar', 'Jharkhand','West Bengal','Chhattisgarh', 'Madhya Pradesh','Odisha','Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS EAST,

    COALESCE(SUM(installs) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh','Karnataka','Tamil Nadu', 'Puducherry','Kerala')), 0) AS SOUTH
  FROM traya_orders.traya_app_installs_geolift_feb2024_aug2025
  WHERE install_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY install_date
),
unpivoted AS (
  SELECT install_date AS "Date", 'West' AS "Geo", West AS metric FROM base
  UNION ALL SELECT install_date, 'North', North FROM base
  UNION ALL SELECT install_date, 'East', East FROM base
  UNION ALL SELECT install_date, 'South', South FROM base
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
  sum(metric) as app_installs
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS14 as
(WITH base AS (
  SELECT 
    order_date,
	gender,
   COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA','GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI','RAJASTHAN')), 0) AS West,

    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI','UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND',
        'PUNJAB', 'CHANDIGARH','HARYANA','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS North,
    
    COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL','ODISHA', 'ORISSA', 'ORRISA', 'ODHISA','BIHAR', 'JHARKHAND','MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH',
        'ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS EAST,

   COALESCE(SUM(repeat_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE','TAMIL NADU', 'PONDICHERRY','KERALA','TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS South

  FROM traya_orders.traya_d2c_orders_repeat_jan2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_source = 'crm'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT gender, order_date AS "Date", 'West' AS "Geo", West AS metric FROM base
  UNION ALL SELECT gender, order_date, 'North', North FROM base
  UNION ALL SELECT gender, order_date, 'East', East FROM base
  UNION ALL SELECT gender, order_date, 'South', South FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'F' then 'CRM_FEMALE_repeat'
	  WHEN gender = 'M' then 'CRM_MALE_repeat'
      else 'CRM_others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'CRM_MALE_repeat' THEN metric ELSE 0 END), 0) AS D2C_crm_repeat_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'CRM_FEMALE_repeat' THEN metric ELSE 0 END), 0) AS D2C_crm_repeat_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'CRM_others' THEN metric ELSE 0 END), 0) AS D2C_crm_repeat_Noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");

create view DS15 as
(WITH base AS (
  SELECT 
    order_date,
	gender,
   COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA','GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI','RAJASTHAN')), 0) AS West,

    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('DELHI', 'NEW DELHI','UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND',
        'PUNJAB', 'CHANDIGARH','HARYANA','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS North,
    
    COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('WEST BENGAL', 'WESTBENGAL','ODISHA', 'ORISSA', 'ORRISA', 'ODHISA','BIHAR', 'JHARKHAND','MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH',
        'ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS EAST,

   COALESCE(SUM(new_non_void_orders) FILTER (WHERE 
        UPPER(TRIM(state)) IN ('KARNATAKA', 'BANGALORE','TAMIL NADU', 'PONDICHERRY','KERALA','TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS South

  FROM traya_orders.traya_d2c_orders_new_jan2024_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_source = 'crm'
  GROUP BY order_date,gender
),
unpivoted as (
SELECT gender, order_date AS "Date", 'West' AS "Geo", West AS metric FROM base
  UNION ALL SELECT gender, order_date, 'North', North FROM base
  UNION ALL SELECT gender, order_date, 'East', East FROM base
  UNION ALL SELECT gender, order_date, 'South', South FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN gender = 'F' then 'CRM_FEMALE_new'
	  WHEN gender = 'M' then 'CRM_MALE_new'
      else 'CRM_others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'CRM_MALE_new' THEN metric ELSE 0 END), 0) AS D2C_crm_new_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'CRM_FEMALE_new' THEN metric ELSE 0 END), 0) AS D2C_crm_new_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'CRM_others' THEN metric ELSE 0 END), 0) AS D2C_crm_new_Noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo");


CREATE VIEW DS16 AS (
WITH base AS (
  SELECT 
    order_date,
    COALESCE(SUM(unique_clients) FILTER (WHERE geo_region IN ('Goa', 'Maharashtra','Gujarat', 'Dadra and Nagar Haveli and Daman and Diu', 'Daman and Diu','Rajasthan')), 0) AS West,

    COALESCE(SUM(unique_clients) FILTER (WHERE geo_region IN ('Uttarakhand', 'Uttar Pradesh','Chandigarh', 'Punjab', 'Ropar Division', 'Delhi','Haryana','Jammu and Kashmir','Himachal Pradesh')), 0) AS North,

    COALESCE(SUM(unique_clients) FILTER (WHERE geo_region IN ('Bihar', 'Jharkhand','West Bengal','Chhattisgarh', 'Madhya Pradesh','Odisha','Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS EAST,

    COALESCE(SUM(unique_clients) FILTER (WHERE geo_region IN ('Telangana', 'Andhra Pradesh','Karnataka','Tamil Nadu', 'Puducherry','Kerala')), 0) AS SOUTH
  FROM traya_orders.traya_website_data
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date
),
unpivoted AS (
  SELECT order_date AS "Date", 'West' AS "Geo",  West AS metric FROM base
  UNION ALL SELECT order_date, 'North',  North FROM base
  UNION ALL SELECT order_date, 'East',  East FROM base
  UNION ALL SELECT order_date, 'South',  South FROM base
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
  sum(metric) as webvisit
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS17 as (
WITH base AS (
  SELECT 
    order_date,gender,
    COALESCE(SUM(total_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('GOA', 'MAHARASHTRA','RAJASTHAN','GUJARAT', 'DADRA AND NAGAR HAVELI')), 0) AS West,

    COALESCE(SUM(total_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('UTTARAKHAND', 'UTTAR PRADESH','NATIONAL CAPITAL TERRITORY OF DELHI','HARYANA','HIMACHAL PRADESH','CHANDIGARH', 'PUNJAB','JAMMU AND KASHMIR')), 0) AS North,

    COALESCE(SUM(total_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('BIHAR', 'JHARKHAND','WEST BENGAL','ODISHA','CHHATTISGARH', 'MADHYA PRADESH','ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM')), 0) AS East,

    COALESCE(SUM(total_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('TAMIL NADU', 'PUDUCHERRY','KARNATAKA','KERALA','TELANGANA', 'ANDHRA PRADESH')), 0) AS South

  FROM traya_orders.traya_call_data
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date,gender
),
unpivoted AS (
  SELECT gender, order_date AS "Date", 'West' AS "Geo", West AS metric FROM base
  UNION ALL SELECT gender, order_date, 'North', North FROM base
  UNION ALL SELECT gender, order_date, 'East', East FROM base
  UNION ALL SELECT gender, order_date, 'South', South FROM base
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
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE' THEN metric ELSE 0 END), 0) AS total_slots_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE' THEN metric ELSE 0 END), 0) AS total_slots_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS total_slots_noinfo
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS18 as (
WITH base AS (
  SELECT 
    order_date,gender,
    COALESCE(SUM(answered_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('GOA', 'MAHARASHTRA','RAJASTHAN','GUJARAT', 'DADRA AND NAGAR HAVELI')), 0) AS West,

    COALESCE(SUM(answered_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('UTTARAKHAND', 'UTTAR PRADESH','NATIONAL CAPITAL TERRITORY OF DELHI','HARYANA','HIMACHAL PRADESH','CHANDIGARH', 'PUNJAB','JAMMU AND KASHMIR')), 0) AS North,

    COALESCE(SUM(answered_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('BIHAR', 'JHARKHAND','WEST BENGAL','ODISHA','CHHATTISGARH', 'MADHYA PRADESH','ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM')), 0) AS East,

    COALESCE(SUM(answered_slots) FILTER (WHERE UPPER(TRIM(region)) IN ('TAMIL NADU', 'PUDUCHERRY','KARNATAKA','KERALA','TELANGANA', 'ANDHRA PRADESH')), 0) AS South

  FROM traya_orders.traya_call_data
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date,gender
),
unpivoted AS (
  SELECT gender, order_date AS "Date", 'West' AS "Geo", West AS metric FROM base
  UNION ALL SELECT gender, order_date, 'North', North FROM base
  UNION ALL SELECT gender, order_date, 'East', East FROM base
  UNION ALL SELECT gender, order_date, 'South', South FROM base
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
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE' THEN metric ELSE 0 END), 0) AS answered_slots_MALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE' THEN metric ELSE 0 END), 0) AS answered_slots_FEMALE,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS answered_slots_noinfo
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
  where (region = 'All (Automated App Ads)' or region is null) and campaign_date between '2024-01-01' and '2025-08-31')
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
  where (city = 'Unknown' or city is null) and campaign_date between '2024-01-01' and '2025-08-31')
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
  FROM traya_orders.traya_forms_orders_apr2024_aug2025
  where (region = 'NA' or region is null) and order_date between '2024-01-01' and '2025-08-31')
SELECT 
  order_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE_n' THEN total_form_filled ELSE 0 END), 0) AS FORMS_MALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE_n' THEN total_form_filled ELSE 0 END), 0) AS FORMS_FEMALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_n' THEN total_form_filled ELSE 0 END), 0) AS forms_noinfo_NATIONAL
FROM categorized
GROUP BY order_date
ORDER BY order_date);

create view DS_search_nogeo as (with categorized as(SELECT 
    order_date,
    impressions,
    clicks
  FROM traya_orders.traya_search_data
  where order_date between '2024-01-01' and '2025-08-31')
SELECT 
  order_date as "Date",
  sum(impressions) as search_impressions,
  sum(clicks) as search_clicks
FROM categorized
GROUP BY order_date
ORDER BY order_date);

create view DS_tele_call_nogeo as (with categorized as(SELECT 
    order_date,
    CASE 
      WHEN gender = 'M' then 'MALE_n'
	  WHEN gender = 'F' then 'FEMALE_n'
      ELSE 'others_n'
    END AS campaign_group,
    total_slots,answered_slots
  FROM traya_orders.traya_call_data
  where (region = 'NA' or region is null) and order_date between '2024-01-01' and '2025-08-31')
SELECT 
  order_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE_n' THEN total_slots ELSE 0 END), 0) AS total_slots_MALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE_n' THEN total_slots ELSE 0 END), 0) AS total_slots_FEMALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_n' THEN total_slots ELSE 0 END), 0) AS total_slots_noinfo_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'MALE_n' THEN answered_slots ELSE 0 END), 0) AS answered_slot_MALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE_n' THEN answered_slots ELSE 0 END), 0) AS answered_slot_FEMALE_NATIONAL,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_n' THEN answered_slots ELSE 0 END), 0) AS answered_slot_noinfo_NATIONAL
FROM categorized
GROUP BY order_date
ORDER BY order_date);

-- create view DS_tele_call_nogeo as (with categorized as(SELECT 
--     order_date,
--     CASE 
--       WHEN gender = 'M' then 'MALE_n'
-- 	  WHEN gender = 'F' then 'FEMALE_n'
--       ELSE 'others_n'
--     END AS campaign_group,
--     total_form_filled
--   FROM traya_orders.traya_call_data
--   where (region = 'NA' or region is null) and order_date between '2024-01-01' and '2025-08-31')
-- SELECT 
--   order_date as "Date",
--   COALESCE(SUM(CASE WHEN campaign_group = 'MALE_n' THEN total_form_filled ELSE 0 END), 0) AS answered_slots_MALE_NATIONAL,
--   COALESCE(SUM(CASE WHEN campaign_group = 'FEMALE_n' THEN total_form_filled ELSE 0 END), 0) AS answered_slots_FEMALE_NATIONAL,
--   COALESCE(SUM(CASE WHEN campaign_group = 'others_n' THEN total_form_filled ELSE 0 END), 0) AS answered_slots_noinfo_NATIONAL
-- FROM categorized
-- GROUP BY order_date
-- ORDER BY order_date);