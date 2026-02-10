create table DS_fb_obj1 as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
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
    FROM bellavita_fb_ads.bellavita_fb_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%advantage%' or campaign_name ilike '%shopping%' THEN 'advntg_shpng'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions,
    COALESCE(SUM(CASE WHEN campaign_group = 'advntg_shpng' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_advantge_shopping,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_non_advshp
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_fb_obj2 as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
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
    FROM bellavita_fb_ads.bellavita_fb_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%partnership%' THEN 'partnership'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions,
    COALESCE(SUM(CASE WHEN campaign_group = 'partnership' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_partnership,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_prshp,
    sum(metric) AS Meta_all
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
    FROM bellavita_gads.bellavita_gads_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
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
        WHEN campaign_type = 'PERFORMANCE_MAX' THEN 'g_perf_max'
        WHEN campaign_type = 'SEARCH' THEN 'g_search'
        WHEN campaign_type = 'VIDEO' THEN 'g_video'
        else 'other_campaign_type'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'g_perf_max' THEN metric ELSE 0 END), 0) AS Google_Perf_Max,
    COALESCE(SUM(CASE WHEN campaign_group = 'g_search' THEN metric ELSE 0 END), 0) AS Google_Search,
    COALESCE(SUM(CASE WHEN campaign_group = 'g_video' THEN metric ELSE 0 END), 0) AS Google_Video,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_campaign_type' THEN metric ELSE 0 END), 0) AS Google_other_campaign_type,
    sum(metric) as google_all,
    COALESCE(SUM(CASE WHEN campaign_group != 'g_search' THEN metric ELSE 0 END), 0) AS Google_all_non_search
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_amzn as (
  WITH base AS (
    SELECT 
      order_date,
      category_description,
      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%KARNATAKA%'), 0) AS Karnataka,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%DELHI%' or 
      upper(trim(state)) LIKE '%UTTARAKHAND%' 
                                  OR upper(trim(state)) LIKE '%UTTARPRADESH%' 
                                  OR upper(trim(state)) LIKE '%UTTAR PRADESH%' or
                                  upper(trim(state)) LIKE '%HARYANA%'), 0) AS Delhi_UP_H,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%HIMACHAL PRADESH%' or
      upper(trim(state)) LIKE '%CHANDIGARH%' 
                                  OR upper(trim(state)) LIKE '%PUNJAB%' or
                                  upper(trim(state)) LIKE '%JAMMU%' 
                                  OR upper(trim(state)) LIKE '%KASHMIR%'), 0) AS PB_HP_JK,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%TAMIL NADU%' 
                                  OR upper(trim(state)) LIKE '%PUDUCHERRY%' 
                                  OR upper(trim(state)) LIKE '%PONDICHERRY%' 
                                  OR upper(trim(state)) LIKE '%TAMILNADU%'), 0) AS Tamil_Nadu,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%GUJARAT%' 
                                  OR upper(trim(state)) LIKE '%DAMAN%' 
                                  OR upper(trim(state)) LIKE '%DIU%' 
                                  OR upper(trim(state)) LIKE '%DADRA%'), 0) AS Gujarat,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%WEST BENGAL%' 
                                  OR upper(trim(state)) LIKE '%WESTBENGAL%'), 0) AS West_Bengal,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%RAJASTHAN%'), 0) AS Rajasthan,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%KERALA%'), 0) AS Kerala,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%ODISHA%' 
                                  OR upper(trim(state)) LIKE '%ORISSA%'), 0) AS Odisha,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%GOA%' 
                                  OR upper(trim(state)) LIKE '%MAHARASHTRA%'), 0) AS Maha,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%TELANGANA%' 
                                  OR upper(trim(state)) LIKE '%ANDHRA PRADESH%' 
                                  OR upper(trim(state)) LIKE '%ANDHRAPRADESH%'), 0) AS APT,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%BIHAR%' 
                                  OR upper(trim(state)) LIKE '%JHARKHAND%'), 0) AS BiharJ,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%CHHATTISGARH%' 
                                  OR upper(trim(state)) LIKE '%CHATTISGARH%' 
                                  OR upper(trim(state)) LIKE '%MADHYA PRADESH%' 
                                  OR upper(trim(state)) LIKE '%MADHYAPRADESH%'), 0) AS MP,

      COALESCE(SUM(units) FILTER (WHERE upper(trim(state)) LIKE '%ASSAM%' 
                                  OR upper(trim(state)) LIKE '%MEGHALAYA%' 
                                  OR upper(trim(state)) LIKE '%TRIPURA%' 
                                  OR upper(trim(state)) LIKE '%ARUNACHAL PRADESH%' 
                                  OR upper(trim(state)) LIKE '%MANIPUR%' 
                                  OR upper(trim(state)) LIKE '%MIZORAM%' 
                                  OR upper(trim(state)) LIKE '%SIKKIM%' 
                                  OR upper(trim(state)) LIKE '%NAGALAND%'), 0) AS NE
      FROM bellavita_orders.bellavita_amzn_orders_jan2025_sept2025
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date, category_description
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category_description, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category_description, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category_description, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category_description, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category_description, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category_description, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category_description, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category_description, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category_description, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category_description, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category_description, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category_description, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category_description, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category_description, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN category_description ilike '%fragrance%' THEN 'fragrance'
  	else 'non_fragrance'
      END AS campaign_group_1,
      CASE 
        WHEN category_description ilike '%fragrance%' THEN 'fragrance_bath_and_body'
        WHEN category_description ilike '%bath & shower%' THEN 'fragrance_bath_and_body'
  	else 'non_fragrance_bath_and_body'
      END AS campaign_group_2,
      metric
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS amzn_orders_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS amzn_orders_non_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS amzn_orders_fragrance_bath_and_body,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS amzn_orders_non_fragrance_bath_and_body,
    sum(metric) as amzn_all_orders
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_blinkit as (
  WITH base AS (
    SELECT 
      order_date,
      product_name,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('AKOLA','BALLARI','BELGAUM','BENGALURU','BIDAR','DAVANAGERE','DHARWAD','GULBARGA','HUBLI','MANGALORE','MANIPAL','MYSORE','SHIMOGA','TUMKUR','UDUPI')), 0) AS Karnataka,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('DELHI','AGRA','ALIGARH','AYODHYA','BARABANKI','BAREILLY','GHAZIABAD','GORAKHPUR','JHANSI','KANPUR','LAKHIMPUR','LUCKNOW','MATHURA',
      'MEERUT','MODINAGAR','MORADABAD','MUZZAFFARNAGAR','PRAYAGRAJ','RAEBARELI','RAMPUR','SAHARANPUR','SITAPUR','UNNAO','VARANASI','VRINDAVAN','HAPUR','DEHRADUN','HALDWANI','HARIDWAR','RISHIKESH',
      'ROORKEE','RUDRAPUR','AMBALA','BAHADURGARH','FARIDABAD','GURGAON','HISAR','JIND','KAITHAL','KARNAL','PALWAL','PANCHKULA','PANIPAT','REWARI','ROHTAK','SIRSA','SONIPAT','YAMUNANAGAR',
      'KURUKSHETRA')), 0) AS Delhi_UP_H,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('CHENNAI','COIMBATORE','ERODE','HOSUR','MADURAI','TIRUCHIRAPPALLI','VELLORE','PUDUCHERRY')), 0) AS Tamil_Nadu,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('AHMEDABAD','ANAND','BHARUCH','BHAVNAGAR','BHUJ','GANDHIDHAM','MEHSANA','NAVSARI','RAJKOT','SURAT','VADODARA','VAPI')), 0) AS Gujarat,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('ASANSOL','BARDHAMAN','DURGAPUR','KHARAGPUR','KOLKATA')), 0) AS West_Bengal,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('AJMER','ALWAR','BIKANER','BHIWADI','JAIPUR','JODHPUR','KOTA','SIKAR','SRI_GANGANAGAR','UDAIPUR')), 0) AS Rajasthan,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('KOCHI','KOTTAYAM','KOZHIKODE','THRISSUR')), 0) AS Kerala,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('BHUBANESWAR','CUTTACK')), 0) AS Odisha,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('BADDI','HAMIRPUR','SOLAN','SUNDAR_NAGAR','UNA','AMRITSAR','BATHINDA','FIROZPUR','HOSHIARPUR','JALANDHAR','KAPURTHALA','KHARAR',
      'LUDHIANA','MOHALI','PATHANKOT','PATIALA','PHAGWARA','ZIRAKPUR','CHANDIGARH','JAMMU')), 0) AS PB_HP_JK,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('AURANGABAD','CHANDRAPUR','KOLHAPUR','LONAVALA','MUMBAI','NAGPUR','NASHIK','PUNE','GOA','NORTHGOA','SOUTHGOA')), 0) AS Maha,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('GUNTUR','KAKINADA','NELLORE','RAJAHMUNDRY','TIRUPATI','VIJAYAWADA','VISAKHAPATNAM','VIZIANAGARAM','HYDERABAD')), 0) AS APT,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('BOKARO','DHANBAD','JAMSHEDPUR','RANCHI','BHAGALPUR','GAYA','MUZAFFARPUR','PATNA','HARPUR')), 0) AS BiharJ,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('BHOPAL','GWALIOR','INDORE','JABALPUR','UJJAIN','DURG','RAIPUR')), 0) AS MP,
      COALESCE(SUM(qty_sold) FILTER (WHERE upper(trim(city)) IN ('GUWAHATI')), 0) AS NE
    FROM bellavita_orders.bellavita_blinkit_orders_dec2023_sept2025
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date, product_name
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", product_name, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', product_name, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', product_name, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', product_name, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', product_name, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', product_name, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', product_name, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', product_name, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', product_name, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', product_name, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', product_name, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', product_name, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', product_name, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', product_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN product_name ilike '%perfume%' THEN 'perfume'
        WHEN product_name ilike '%Eau de Parfum%' THEN 'perfume'
        WHEN product_name ilike '%oud%' THEN 'perfume'
        WHEN product_name ilike '%edp%' THEN 'perfume'
        WHEN product_name ilike '%gift set%' THEN 'perfume'
  	else 'non_perfume'
      END AS campaign_group,
      metric
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS blnk_orders_perfume,
    COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS blnk_orders_non_perfume,
    sum(metric) as blnk_all_orders
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_d2c as (
  WITH base AS (
    SELECT 
      order_date, major_category,new_repeat,deal,payment_mode,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(qty) FILTER (WHERE shipping_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_orders.bellavita_d2c_orders_jan2025_sept2025  
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30' and net_after_return_cancel != 0
    GROUP BY order_date, major_category,new_repeat,deal,payment_mode
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", major_category,new_repeat,deal,payment_mode, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', major_category,new_repeat,deal,payment_mode, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', major_category,new_repeat,deal,payment_mode, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', major_category,new_repeat,deal,payment_mode, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', major_category,new_repeat,deal,payment_mode, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', major_category,new_repeat,deal,payment_mode, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', major_category,new_repeat,deal,payment_mode, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', major_category,new_repeat,deal,payment_mode, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', major_category,new_repeat,deal,payment_mode, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', major_category,new_repeat,deal,payment_mode, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', major_category,new_repeat,deal,payment_mode, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', major_category,new_repeat,deal,payment_mode, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', major_category,new_repeat,deal,payment_mode, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', major_category,new_repeat,deal,payment_mode, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance'
  	else 'non_fragrance'
      END AS campaign_group_1,
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance_bath_and_body'
        WHEN major_category ilike '%B&B%' THEN 'fragrance_bath_and_body'
  	else 'non_fragrance_bath_and_body'
      END AS campaign_group_2,
      CASE
        when new_repeat = 'New' then 'new'
        when new_repeat = 'Returning' then 'repeat'
        else 'na'
      end as type_group,
      payment_mode,
	  deal,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' THEN metric ELSE 0 END), 0) AS d2c_products_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' THEN metric ELSE 0 END), 0) AS d2c_products_repeat_cod,

    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' THEN metric ELSE 0 END), 0) AS d2c_products_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' THEN metric ELSE 0 END), 0) AS d2c_products_repeat_prepaid,

    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_new,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_repeat,

    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_Non_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_Non_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body_Non_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body_Non_Crazy,
    
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_fragrance_bath_and_body,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_products_non_fragrance_bath_and_body,

    COALESCE(SUM(CASE WHEN payment_mode = 'cod' THEN metric ELSE 0 END), 0) AS d2c_products_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'prepaid' THEN metric ELSE 0 END), 0) AS d2c_products_prepaid,
    COALESCE(SUM(CASE WHEN type_group = 'new' THEN metric ELSE 0 END), 0) AS d2c_products_new,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' THEN metric ELSE 0 END), 0) AS d2c_products_repeat,
    COALESCE(SUM(CASE WHEN deal = 'Crazy' THEN metric ELSE 0 END), 0) AS d2c_products_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' THEN metric ELSE 0 END), 0) AS d2c_products_Non_Crazy,

    sum(metric) as d2c_all_products
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_meesho as (
  WITH base AS (
    SELECT 
      order_date, product_name,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('KARNATAKA', 'BENGALURU') THEN quantity ELSE 0 END), 0) AS Karnataka,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('DELHI','HARYANA','UTTARAKHAND', 'UTTAR PRADESH') THEN quantity ELSE 0 END), 0) AS Delhi_UP_H,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('TAMIL NADU', 'PUDUCHERRY','TAMILNADU') THEN quantity ELSE 0 END), 0) AS Tamil_Nadu,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('GUJARAT', 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU', 'SURAT', 'RAJKOT') THEN quantity ELSE 0 END), 0) AS Gujarat,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('WEST BENGAL') THEN quantity ELSE 0 END), 0) AS West_Bengal,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('RAJASTHAN') THEN quantity ELSE 0 END), 0) AS Rajasthan,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('KERALA') THEN quantity ELSE 0 END), 0) AS Kerala,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('ODISHA') THEN quantity ELSE 0 END), 0) AS Odisha,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('GOA', 'MAHARASHTRA') THEN quantity ELSE 0 END), 0) AS Maha,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('TELANGANA', 'ANDHRA PRADESH') THEN quantity ELSE 0 END), 0) AS APT,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('BIHAR', 'JHARKHAND') THEN quantity ELSE 0 END), 0) AS BiharJ,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('CHHATTISGARH', 'MADHYA PRADESH') THEN quantity ELSE 0 END), 0) AS MP,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('CHANDIGARH', 'CHANDIGARGH','PUNJAB','HIMACHAL PRADESH','JAMMU & KASHMIR') THEN quantity ELSE 0 END), 0) AS PB_HP_JK,
      COALESCE(SUM(CASE WHEN UPPER(TRIM(customer_state)) IN ('ASSAM', 'MEGHALAYA','TRIPURA','ARUNACHAL PRADESH', 'MANIPUR', 'NAGALAND', 'SIKKIM', 'MIZORAM') THEN quantity ELSE 0 END), 0) AS NE
    FROM bellavita_orders.bellavita_meesho_orders_jan2025_sept2025
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date, product_name
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", product_name, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', product_name, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', product_name, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', product_name, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', product_name, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', product_name, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', product_name, West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', product_name, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan', product_name, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', product_name, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', product_name, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', product_name, Odisha FROM base
    UNION ALL SELECT order_date, 'NE', product_name, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', product_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN product_name ilike '%perfume%' THEN 'perfume'
        WHEN product_name ilike '%Eau de Parfum%' THEN 'perfume'
        WHEN product_name ilike '%oud%' THEN 'perfume'
        WHEN product_name ilike '%edp%' THEN 'perfume'
        WHEN product_name ilike '%gift set%' THEN 'perfume'
  	else 'non_perfume'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS meesho_orders_perfume,
    COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS meesho_orders_non_perfume,
    sum(metric) as meesho_all_orders
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_zepto as (
  WITH base AS (
    SELECT 
      order_date, sku_name,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('BENGALURU','MYSURU','HUBBALLI','BELGAVI','DEVANGERE','TUMKURU','DAVANAGERE')), 0) AS Karnataka,

      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('DELHI','GURUGRAM','FARIDABAD','SONIPAT','PANCHKULA','KURUKSHETRA','PANIPAT','HISAR','AMBALA','KARNAL','REWARI','NOIDA','GHAZIABAD','LUCKNOW','KANPUR','AGRA','MEERUT','BAREILLY','PRAYAGRAJ','GORAKHPUR',
           'VARANASI','MATHURA','SAHARANPUR','DEHRADUN','ROORKE','HARIDWAR')), 0) AS Delhi_UP_H,

      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('CHENNAI','COIMBATORE','MADURAI','VELLORE','TIRUCHIRAPPALLI','SALEM','PUDUCHERRY')), 0) AS Tamil_Nadu,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('AHMEDABAD','SURAT','VADODRA','RAJKOT','MEHSANA','ANAND','VALSAD')), 0) AS Gujarat,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('KOLKATA')), 0) AS West_Bengal,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('JAIPUR','KOTA','UDAIPUR','BHIWADI','ALWAR','NEEMRANA')), 0) AS Rajasthan,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('KOCHI','PALAKKAD','THRISSUR')), 0) AS Kerala,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('odisha')), 0) AS Odisha,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('Himachal_pradesh','CHANDIGARH','SAS NAGAR','LUDHIANA','JALANDHAR','PATIALA','AMRITSAR','JKashmir')), 0) AS PB_HP_JK,

      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('MUMBAI','PUNE','NAGPUR','NASHIK','CHATRAPATI SAMBHAJI NAGAR')), 0) AS Maha,


      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('HYDERABAD','VIJAYAWADA','GUNTUR','WARANGAL','KARIMNAGAR')), 0) AS APT,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('BiharJ')), 0) AS BiharJ,

      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('INDORE')), 0) AS MP,
      COALESCE(sum(total) FILTER (WHERE upper(trim(city)) IN 
          ('NE')), 0) AS NE
    FROM bellavita_orders.bellavita_zepto_orders_nov2024_sept2025
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date, sku_name
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", sku_name, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', sku_name, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', sku_name, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', sku_name, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', sku_name, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', sku_name, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', sku_name, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', sku_name, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', sku_name, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', sku_name, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', sku_name, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', sku_name, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', sku_name, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', sku_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN sku_name ilike '%perfume%' THEN 'perfume'
        WHEN sku_name ilike '%Eau de Parfum%' THEN 'perfume'
        WHEN sku_name ilike '%oud%' THEN 'perfume'
        WHEN sku_name ilike '%edp%' THEN 'perfume'
        WHEN sku_name ilike '%gift set%' THEN 'perfume'
  	else 'non_perfume'
      END AS campaign_group,
      metric
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS zepto_orders_perfume,
    COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS zepto_orders_non_perfume,
    sum(metric) as zepto_all_orders
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_swiggy as (
  WITH base AS (
    SELECT 
      order_date, l3_category,
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('BENGALURU','MYSURU','HUBBALLI','BELGAVI','DEVANGERE','TUMKURU','DAVANAGERE','BANGALORE','BELGAUM','HUBLI','MANGALURU','MANIPAL','MYSORE','SHIVAMOGGA','TUMAKURU')), 0) AS Karnataka,

      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('DELHI','NOIDA','GHAZIABAD','LUCKNOW','KANPUR','AGRA','MEERUT','BAREILLY','PRAYAGRAJ','GORAKHPUR',
           'VARANASI','MATHURA','SAHARANPUR','DEHRADUN','ROORKE','HARIDWAR','ALIGARH','ALLAHABAD','JHANSI','MORADABAD','NOIDA 1','ROORKEE','RUDRAPUR','GURUGRAM','FARIDABAD','SONIPAT','PANCHKULA',
           'KURUKSHETRA','PANIPAT','HISAR','AMBALA','KARNAL','REWARI','GURGAON')), 0) AS Delhi_UP_H,

      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('CHENNAI','COIMBATORE','MADURAI','VELLORE','TIRUCHIRAPPALLI','SALEM','PUDUCHERRY','PONDICHERRY','KANCHIPURAM','KARAIKKUDI','KARUR','NAGERCOIL','THANJAVUR','THOOTHUKUDI','TIRUNELVELI','TIRUPUR','TRICHY'
          )), 0) AS Tamil_Nadu,
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('AHMEDABAD','SURAT','VADODRA','RAJKOT','MEHSANA','ANAND','VALSAD','VADODARA')), 0) AS Gujarat,
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('KOLKATA')), 0) AS West_Bengal,
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('JAIPUR','KOTA','UDAIPUR','BHIWADI','ALWAR','NEEMRANA','AJMER','BIKANER')), 0) AS Rajasthan,
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('KOCHI','PALAKKAD','THRISSUR','ALAPPUZHA','KOLLAM','KOTTAYAM','KOZHIKODE','THIRUVALLA','THIRUVANANTHAPURAM')), 0) AS Kerala,

      -- Expanded Odisha Cities
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('BHUBANESWAR','CUTTACK','ROURKELA','BERHAMPUR','SAMBALPUR','PURI','BALASORE')), 0) AS Odisha,
      -- Expanded Himachal Pradesh Cities
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('SHIMLA','MANDI','KULLU','DHARAMSALA','SOLAN','UNA','CHANDIGARH','SAS NAGAR','LUDHIANA','JALANDHAR','PATIALA','AMRITSAR','BATHINDA','SRINAGAR','JAMMU','ANANTNAG',
          'BARAMULLA','UDHAMPUR','KATHUA')), 0) AS PB_HP_JK,

      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('MUMBAI','PUNE','NAGPUR','NASHIK','CHATRAPATI SAMBHAJI NAGAR','AHMEDNAGAR','AMRAVATI','AURANGABAD','CENTRAL GOA','KOLHAPUR','LATUR','LONAVLA','NANDED','SATARA')), 0) AS Maha,

      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('HYDERABAD','VIJAYAWADA','GUNTUR','WARANGAL','KARIMNAGAR','ANANTAPUR', 'KAKINADA','RAJAHMUNDRY','TIRUPATI','VIZAG','VIZIANAGARAM','KURNOOL','NELLORE','KHAMMAM'
      )), 0) AS APT,

      -- Expanded Bihar & Jharkhand Cities
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('PATNA','GAYA','BHAGALPUR','MUZAFFARPUR','RANCHI','JAMSHEDPUR','DHANBAD','BOKARO')), 0) AS BiharJ,

      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('INDORE','BHILAI','BHOPAL','GWALIOR','JABALPUR','UJJAIN','RAIPUR'
          )), 0) AS MP,

      -- Expanded Northeast (NE) Cities
      COALESCE(sum(units_sold) FILTER (WHERE upper(trim(city)) IN
          ('GUWAHATI','SHILLONG','AGARTALA','IMPHAL','AIZAWL','KOHIMA','GANGTOK','DIBRUGARH','SILCHAR')), 0) AS NE
    FROM bellavita_orders.bellavita_swiggy_orders_jan2025_sept2025
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date, l3_category
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", l3_category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', l3_category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', l3_category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', l3_category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', l3_category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', l3_category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', l3_category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', l3_category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', l3_category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', l3_category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', l3_category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', l3_category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', l3_category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', l3_category, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN l3_category ilike '%perfume%' THEN 'fragrance'
  	else 'non_fragrance'
      END AS campaign_group_1,
      CASE 
        WHEN l3_category ilike '%perfume%' THEN 'fragrance_bath_and_body'
        WHEN l3_category ilike '%fragrance shower gel%' THEN 'fragrance_bath_and_body'
  	else 'non_fragrance_bath_and_body'
      END AS campaign_group_2,
      metric
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS swiggy_orders_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS swiggy_orders_non_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS swiggy_orders_fragrance_bath_and_body,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS swiggy_orders_non_fragrance_bath_and_body,
    sum(metric) as swiggy_all_orders
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_flipkart as (
  WITH base AS (
    SELECT 
      order_date,product_name,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Gujarat', 'Dadra and Nagar Haveli and Daman and Diu','Dadra & Nagar Haveli & Daman & Diu')), 0) AS Gujarat,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir', 'Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(item_quantity) FILTER (WHERE delivery_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Nagaland', 'Sikkim', 'Mizoram')), 0) AS NE
    FROM bellavita_orders.bellavita_flipkart_orders_apr2025_sept2025 
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date,product_name
  ),
  unpivoted AS (
    SELECT product_name, order_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT product_name, order_date, 'Maha', Maha FROM base
    UNION ALL SELECT product_name, order_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT product_name, order_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT product_name, order_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT product_name, order_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT product_name, order_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT product_name, order_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT product_name, order_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT product_name, order_date, 'MP', MP FROM base
    UNION ALL SELECT product_name, order_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT product_name, order_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT product_name, order_date, 'NE', NE FROM base
    UNION ALL SELECT product_name, order_date, 'BiharJ', BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN product_name ilike '%perfume%' THEN 'perfume'
        WHEN product_name ilike '%Eau de Parfum%' THEN 'perfume'
        WHEN product_name ilike '%oud%' THEN 'perfume'
        WHEN product_name ilike '%edp%' THEN 'perfume'
        WHEN product_name ilike '%gift set%' THEN 'perfume'
  	else 'non_perfume'
  	END as campaign_Group,
      metric
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS flipkart_orders_perfume,
    COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS flipkart_orders_non_perfume,
    sum(metric) as flipkart_all_orders
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_calls as (
  WITH base AS (
    SELECT 
      order_date, line_item_name,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(COUNT(bellavita_order_id) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_orders.bellavita_d2c_cc_orders_apr2025_sept2025  
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date, line_item_name
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", line_item_name, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', line_item_name, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', line_item_name, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', line_item_name, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', line_item_name, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', line_item_name, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', line_item_name, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', line_item_name, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', line_item_name, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', line_item_name, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', line_item_name, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', line_item_name, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', line_item_name, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', line_item_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN line_item_name ilike '%perfume%' THEN 'perfume'
        WHEN line_item_name ilike '%Eau de Parfum%' THEN 'perfume'
        WHEN line_item_name ilike '%oud%' THEN 'perfume'
        WHEN line_item_name ilike '%edp%' THEN 'perfume'
  	else 'non_perfume'
      END AS campaign_group,
      metric
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS d2c_calls_perfume,
    COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS d2c_calls_non_perfume,
    sum(metric) as d2c_all_calls
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_discounts as (
  select order_date as "Date",sum(abs(discounts)) as discounts
  from bellavita_orders.bellavita_d2c_discounts_orders_may2024_sept2025
  where order_date between '2025-01-01' and '2025-09-30'
  group by order_date
);

create table DS_amzn_ads as
  (WITH categorized AS (
    SELECT 
      campaign_date as "Date",
      CASE 
        WHEN product ilike '%perfume%' THEN 'perfume'
        WHEN product ilike '%Eau de Parfum%' THEN 'perfume'
        WHEN product ilike '%oud%' THEN 'perfume'
        WHEN product ilike '%edp%' THEN 'perfume'
  	else 'non_perfume'
      END AS campaign_group,
      spend as metric
    FROM bellavita_other_ads.bellavita_amzn_ads_jan2025_sept2025
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30' 
  )
  SELECT 
    "Date",
    COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS amzn_ads_perfume,
    COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS amzn_ads_non_perfume,
    sum(metric) as amzn_all_spends
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);

create table DS_flipkart_ads as
  (WITH categorized AS (
    SELECT 
      campaign_date as "Date",
      CASE 
        WHEN advertised_product_name ilike '%perfume%' THEN 'perfume'
        WHEN advertised_product_name ilike '%Eau de Parfum%' THEN 'perfume'
        WHEN advertised_product_name ilike '%oud%' THEN 'perfume'
        WHEN advertised_product_name ilike '%edp%' THEN 'perfume'
  	else 'non_perfume'
      END AS campaign_group,
      spends as metric
    FROM bellavita_other_ads.bellavita_flipkart_ads_jan2025_sept2025
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30' 
  )
  SELECT 
    "Date",
    COALESCE(SUM(CASE WHEN campaign_group = 'perfume' THEN metric ELSE 0 END), 0) AS flipkart_ads_perfume,
    COALESCE(SUM(CASE WHEN campaign_group = 'non_perfume' THEN metric ELSE 0 END), 0) AS flipkart_ads_non_perfume,
    sum(metric) as flipkart_all_spends
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);

create table DS_meesho_spends as (
  select campaign_date as "Date",sum(total_spend_daywise) as meesho_spends
  from bellavita_other_ads.bellavita_meesho_ads_jan2025_sept2025
  where campaign_date between '2025-01-01' and '2025-09-30'
  group by campaign_date
);

create table DS_swiggy_spends as (
  select campaign_date as "Date",sum(spends) as swiggy_spends
  from bellavita_other_ads.bellavita_swiggy_ads_apr2025_sept2025
  where campaign_date between '2025-01-01' and '2025-09-30'
  group by campaign_date
);

create table DS_blnk_spends as (
  select campaign_date as "Date",sum(estimated_budget_consumed) as blnk_spends
  from bellavita_other_ads.bellavita_blinkit_ads_jan2025_sept2025
  where campaign_date between '2025-01-01' and '2025-09-30'
  group by campaign_date
);

create table DS_d2c_orders as (
  WITH base AS (
    SELECT 
      order_date, major_category,new_repeat,deal, payment_mode,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state = 'Kerala'), 0) AS Kerala,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state = 'Odisha'), 0) AS Odisha,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(COUNT(DISTINCT reference_code) FILTER (WHERE shipping_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_orders.bellavita_d2c_orders_jan2025_sept2025 
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30' and net_after_return_cancel != 0
    GROUP BY order_date, major_category,new_repeat,deal, payment_mode
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", major_category,new_repeat,deal, payment_mode, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', major_category,new_repeat,deal, payment_mode, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', major_category,new_repeat,deal, payment_mode, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', major_category,new_repeat,deal, payment_mode, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', major_category,new_repeat,deal, payment_mode, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', major_category,new_repeat,deal, payment_mode, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', major_category,new_repeat,deal, payment_mode, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', major_category,new_repeat,deal, payment_mode, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', major_category,new_repeat,deal, payment_mode, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', major_category,new_repeat,deal, payment_mode, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', major_category,new_repeat,deal, payment_mode, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', major_category,new_repeat,deal, payment_mode, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', major_category,new_repeat,deal, payment_mode, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', major_category,new_repeat,deal, payment_mode, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance'
  	else 'non_fragrance'
      END AS campaign_group_1,
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance_bath_and_body'
        WHEN major_category ilike '%B&B%' THEN 'fragrance_bath_and_body'
  	else 'non_fragrance_bath_and_body'
      END AS campaign_group_2,
      CASE
        when new_repeat = 'New' then 'new'
        when new_repeat = 'Returning' then 'repeat'
        else 'na'
      end as type_group,
      payment_mode,deal,
      metric
    FROM unpivoted
  )
  
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_repeat_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'new' THEN metric ELSE 0 END), 0) AS d2c_orders_new_cod,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' and type_group = 'repeat' THEN metric ELSE 0 END), 0) AS d2c_orders_repeat_cod,

    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_repeat_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'new' THEN metric ELSE 0 END), 0) AS d2c_orders_new_prepaid,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' and type_group = 'repeat' THEN metric ELSE 0 END), 0) AS d2c_orders_repeat_prepaid,

    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_new,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2_repeat,
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_2,
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_2,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_2,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_2,

    COALESCE(SUM(CASE WHEN type_group = 'new' THEN metric ELSE 0 END), 0) AS d2c_orders_new,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' THEN metric ELSE 0 END), 0) AS d2c_orders_repeat,
    COALESCE(SUM(CASE WHEN payment_mode = 'COD' THEN metric ELSE 0 END), 0) AS d2c_orders_COD,
    COALESCE(SUM(CASE WHEN payment_mode = 'PrePaid' THEN metric ELSE 0 END), 0) AS d2c_orders_PrePaid,

    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Crazy' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_Non_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_Non_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_fragrance_bath_and_body_Non_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_orders_non_fragrance_bath_and_body_Non_Crazy,

    COALESCE(SUM(CASE WHEN deal = 'Crazy' THEN metric ELSE 0 END), 0) AS d2c_orders_Crazy,
    COALESCE(SUM(CASE WHEN deal = 'Non-Crazy' THEN metric ELSE 0 END), 0) AS d2c_orders_Non_Crazy,
    
    sum(metric) as d2c_all_orders_2
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_d2c_discounts as (
  WITH base AS (
    SELECT 
      order_date, major_category,new_repeat,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(mrp - gross_sale) FILTER (WHERE shipping_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_orders.bellavita_d2c_orders_jan2025_sept2025  
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30' and net_after_return_cancel != 0
    GROUP BY order_date, major_category,new_repeat
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", major_category,new_repeat, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', major_category,new_repeat, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', major_category,new_repeat, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', major_category,new_repeat, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', major_category,new_repeat, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', major_category,new_repeat, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', major_category,new_repeat, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', major_category,new_repeat, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', major_category,new_repeat, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', major_category,new_repeat, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', major_category,new_repeat, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', major_category,new_repeat, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', major_category,new_repeat, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', major_category,new_repeat, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance'
  	else 'non_fragrance'
      END AS campaign_group_1,
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance_bath_and_body'
        WHEN major_category ilike '%B&B%' THEN 'fragrance_bath_and_body'
  	else 'non_fragrance_bath_and_body'
      END AS campaign_group_2,
      CASE
        when new_repeat = 'New' then 'new'
        when new_repeat = 'Returning' then 'repeat'
        else 'na'
      end as type_group,
      metric
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_discounts_fragrance_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_discounts_non_fragrance_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_discounts_fragrance_bath_and_body_new,
    COALESCE(SUM(CASE WHEN type_group = 'new' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_discounts_non_fragrance_bath_and_body_new,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_discounts_fragrance_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_discounts_non_fragrance_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_discounts_fragrance_bath_and_body_repeat,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' and campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_discounts_non_fragrance_bath_and_body_repeat,
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'fragrance' THEN metric ELSE 0 END), 0) AS d2c_discounts_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_1 = 'non_fragrance' THEN metric ELSE 0 END), 0) AS d2c_discounts_non_fragrance,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_discounts_fragrance_bath_and_body,
    COALESCE(SUM(CASE WHEN campaign_group_2 = 'non_fragrance_bath_and_body' THEN metric ELSE 0 END), 0) AS d2c_discounts_non_fragrance_bath_and_body,
    COALESCE(SUM(CASE WHEN type_group = 'new' THEN metric ELSE 0 END), 0) AS d2c_discounts_new,
    COALESCE(SUM(CASE WHEN type_group = 'repeat' THEN metric ELSE 0 END), 0) AS d2c_discounts_repeat,
    sum(metric) as d2c_discounts_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_fb_obj1_new as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_fb_ads.bellavita_fb_ad_dims_measures_2025_new_repeat
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%advantage%' or campaign_name ilike '%shopping%' THEN 'advntg_shpng'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'advntg_shpng' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_advantge_shopping_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_non_advshp_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_fb_obj2_new as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(spend_new) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(spend_new) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_fb_ads.bellavita_fb_ad_dims_measures_2025_new_repeat
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%partnership%' THEN 'partnership'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'partnership' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_partnership_new,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_prshp_new,
    sum(metric) AS Meta_all_new
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_fb_obj1_repeat as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_fb_ads.bellavita_fb_ad_dims_measures_2025_new_repeat
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%advantage%' or campaign_name ilike '%shopping%' THEN 'advntg_shpng'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'advntg_shpng' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_advantge_shopping_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_non_advshp_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_fb_obj2_repeat as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(spend_repeat) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_fb_ads.bellavita_fb_ad_dims_measures_2025_new_repeat
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%partnership%' THEN 'partnership'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'partnership' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_partnership_repeat,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_prshp_repeat,
    sum(metric) AS Meta_all_repeat
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_fb_obj1_unkown as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_fb_ads.bellavita_fb_ad_dims_measures_2025_new_repeat
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%advantage%' or campaign_name ilike '%shopping%' THEN 'advntg_shpng'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'advntg_shpng' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_advantge_shopping_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_non_advshp_unkown
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_fb_obj2_unkown as (
  WITH base AS (
    SELECT 
      campaign_date,
      campaign_name,objective,region,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(spend_unkown) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM bellavita_fb_ads.bellavita_fb_ad_dims_measures_2025_new_repeat
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY campaign_date, campaign_name, objective, region
  ),
  unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", campaign_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', campaign_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', campaign_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', campaign_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', campaign_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', campaign_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', campaign_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', campaign_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', campaign_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', campaign_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', campaign_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', campaign_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN objective IN ('OUTCOME_AWARENESS', 'APP_INSTALLS', 'OUTCOME_ENGAGEMENT', 'LINK_CLICKS', 'OUTCOME_LEADS') THEN 'other_objectives'
        WHEN objective = 'PRODUCT_CATALOG_SALES' THEN 'product_catalog_sales'
        WHEN objective = 'CONVERSIONS' THEN 'conversions'
        WHEN objective = 'OUTCOME_SALES' and campaign_name ilike '%partnership%' THEN 'partnership'
  	else 'other_outcome_sales'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'other_objectives' THEN metric ELSE 0 END), 0) AS Meta_other_objectives_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'product_catalog_sales' THEN metric ELSE 0 END), 0) AS Meta_product_catalog_sales_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'conversions' THEN metric ELSE 0 END), 0) AS Meta_conversions_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'partnership' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_partnership_unkown,
    COALESCE(SUM(CASE WHEN campaign_group = 'other_outcome_sales' THEN metric ELSE 0 END), 0) AS Meta_outcome_sales_prshp_unkown,
    sum(metric) AS Meta_all_unkown
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_d2c_discounts_pct as(  
  WITH base AS (
    SELECT 
      order_date, major_category,new_repeat,deal, payment_mode,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount_clean) FILTER (WHERE shipping_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE shipping_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
    FROM bellavita_orders.bellavita_d2c_orders_jan2025_sept2025  
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30' and net_after_return_cancel != 0
    GROUP BY order_date, major_category,new_repeat,deal, payment_mode
  ),
  unpivoted AS (
    SELECT
    order_date AS "Date",  'APT' AS "Geo",  major_category,  new_repeat,  deal, payment_mode,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        major_category, new_repeat, deal, payment_mode, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   major_category, new_repeat, deal, payment_mode, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  major_category, new_repeat, deal, payment_mode, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  major_category, new_repeat, deal, payment_mode, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     major_category, new_repeat, deal, payment_mode, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', major_category, new_repeat, deal, payment_mode, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  major_category, new_repeat, deal, payment_mode, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     major_category, new_repeat, deal, payment_mode, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         major_category, new_repeat, deal, payment_mode, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     major_category, new_repeat, deal, payment_mode, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   major_category, new_repeat, deal, payment_mode, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         major_category, new_repeat, deal, payment_mode, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     major_category, new_repeat, deal, payment_mode, BiharJ_discount,      BiharJ_mrp      FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance'
  	else 'non_fragrance'
      END AS campaign_group_1,
      CASE 
        WHEN major_category ilike '%BVL%' THEN 'fragrance_bath_and_body'
        WHEN major_category ilike '%B&B%' THEN 'fragrance_bath_and_body'
  	else 'non_fragrance_bath_and_body'
      END AS campaign_group_2,
      CASE
        when new_repeat = 'New' then 'new'
        when new_repeat = 'Returning' then 'repeat'
        else 'na'
      end as type_group,
      payment_mode,
      deal,
      discount_metric,
      mrp_metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'new' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'new' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_new_cod_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'new' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'new' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_new_cod_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'repeat' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'repeat' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_repeat_cod_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'repeat' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'COD' AND type_group = 'repeat' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_repeat_cod_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'new' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'new' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_new_prepaid_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'new' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'new' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_new_prepaid_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'repeat' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'repeat' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_repeat_prepaid_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'repeat' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'PrePaid' AND type_group = 'repeat' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_repeat_prepaid_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE type_group = 'new' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE type_group = 'new' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_new_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE type_group = 'new' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE type_group = 'new' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_new_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE type_group = 'repeat' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE type_group = 'repeat' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_repeat_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE type_group = 'repeat' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE type_group = 'repeat' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_repeat_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'COD' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'COD' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_COD_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'COD' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'COD' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_COD_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'PrePaid' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'PrePaid' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_prepaid_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'PrePaid' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'PrePaid' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_prepaid_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE deal = 'Crazy' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE deal = 'Crazy' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_Crazy_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE deal = 'Crazy' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE deal = 'Crazy' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_Crazy_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE deal = 'Non-Crazy' AND campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE deal = 'Non-Crazy' AND campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_Non_Crazy_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE deal = 'Non-Crazy' AND campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE deal = 'Non-Crazy' AND campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_Non_Crazy_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE campaign_group_1 = 'fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE campaign_group_1 = 'fragrance'),0), 0)*100 AS d2c_products_fragrance_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE campaign_group_1 = 'non_fragrance') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE campaign_group_1 = 'non_fragrance'),0), 0)*100 AS d2c_products_non_fragrance_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'COD') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'COD'),0), 0)*100 AS d2c_COD_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE payment_mode = 'PrePaid') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE payment_mode = 'PrePaid'),0), 0)*100 AS d2c_PrePaid_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE type_group = 'new') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE type_group = 'new'),0), 0)*100 AS d2c_new_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE type_group = 'repeat') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE type_group = 'repeat'),0), 0)*100 AS d2c_repeat_discount_pct,

    COALESCE(SUM(discount_metric) FILTER (WHERE deal = 'Crazy') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE deal = 'Crazy'),0), 0)*100 AS d2c_Crazy_discount_pct,
    COALESCE(SUM(discount_metric) FILTER (WHERE deal = 'Non-Crazy') / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE deal = 'Non-Crazy'),0), 0)*100 AS d2c_Non_Crazy_discount_pct,

    COALESCE(SUM(discount_metric) / 
    NULLIF(SUM(mrp_metric),0), 0)*100 AS d2c_discount_pct_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_swiggy_discount_pct as (
  WITH base AS (
    SELECT 
      order_date, l3_category,
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('BENGALURU','MYSURU','HUBBALLI','BELGAVI','DEVANGERE','TUMKURU','DAVANAGERE','BANGALORE','BELGAUM','HUBLI','MANGALURU','MANIPAL','MYSORE','SHIVAMOGGA','TUMAKURU')), 0) AS Karnataka_mrp,

      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('DELHI','NOIDA','GHAZIABAD','LUCKNOW','KANPUR','AGRA','MEERUT','BAREILLY','PRAYAGRAJ','GORAKHPUR',
           'VARANASI','MATHURA','SAHARANPUR','DEHRADUN','ROORKE','HARIDWAR','ALIGARH','ALLAHABAD','JHANSI','MORADABAD','NOIDA 1','ROORKEE','RUDRAPUR','GURUGRAM','FARIDABAD','SONIPAT','PANCHKULA',
           'KURUKSHETRA','PANIPAT','HISAR','AMBALA','KARNAL','REWARI','GURGAON')), 0) AS Delhi_UP_H_mrp,

      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('CHENNAI','COIMBATORE','MADURAI','VELLORE','TIRUCHIRAPPALLI','SALEM','PUDUCHERRY','PONDICHERRY','KANCHIPURAM','KARAIKKUDI','KARUR','NAGERCOIL','THANJAVUR','THOOTHUKUDI','TIRUNELVELI','TIRUPUR','TRICHY'
          )), 0) AS Tamil_Nadu_mrp,
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('AHMEDABAD','SURAT','VADODRA','RAJKOT','MEHSANA','ANAND','VALSAD','VADODARA')), 0) AS Gujarat_mrp,
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('KOLKATA')), 0) AS West_Bengal_mrp,
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('JAIPUR','KOTA','UDAIPUR','BHIWADI','ALWAR','NEEMRANA','AJMER','BIKANER')), 0) AS Rajasthan_mrp,
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('KOCHI','PALAKKAD','THRISSUR','ALAPPUZHA','KOLLAM','KOTTAYAM','KOZHIKODE','THIRUVALLA','THIRUVANANTHAPURAM')), 0) AS Kerala_mrp,

      -- Expanded Odisha Cities
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('BHUBANESWAR','CUTTACK','ROURKELA','BERHAMPUR','SAMBALPUR','PURI','BALASORE')), 0) AS Odisha_mrp,
      -- Expanded Himachal Pradesh Cities
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('SHIMLA','MANDI','KULLU','DHARAMSALA','SOLAN','UNA','CHANDIGARH','SAS NAGAR','LUDHIANA','JALANDHAR','PATIALA','AMRITSAR','BATHINDA','SRINAGAR','JAMMU','ANANTNAG',
          'BARAMULLA','UDHAMPUR','KATHUA')), 0) AS PB_HP_JK_mrp,

      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('MUMBAI','PUNE','NAGPUR','NASHIK','CHATRAPATI SAMBHAJI NAGAR','AHMEDNAGAR','AMRAVATI','AURANGABAD','CENTRAL GOA','KOLHAPUR','LATUR','LONAVLA','NANDED','SATARA')), 0) AS Maha_mrp,

      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('HYDERABAD','VIJAYAWADA','GUNTUR','WARANGAL','KARIMNAGAR','ANANTAPUR', 'KAKINADA','RAJAHMUNDRY','TIRUPATI','VIZAG','VIZIANAGARAM','KURNOOL','NELLORE','KHAMMAM'
      )), 0) AS APT_mrp,

      -- Expanded Bihar & Jharkhand Cities
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('PATNA','GAYA','BHAGALPUR','MUZAFFARPUR','RANCHI','JAMSHEDPUR','DHANBAD','BOKARO')), 0) AS BiharJ_mrp,

      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('INDORE','BHILAI','BHOPAL','GWALIOR','JABALPUR','UJJAIN','RAIPUR'
          )), 0) AS MP_mrp,

      -- Expanded Northeast (NE) Cities
      COALESCE(sum(mrp_sale) FILTER (WHERE upper(trim(city)) IN
          ('GUWAHATI','SHILLONG','AGARTALA','IMPHAL','AIZAWL','KOHIMA','GANGTOK','DIBRUGARH','SILCHAR')), 0) AS NE_mrp,

      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('BENGALURU','MYSURU','HUBBALLI','BELGAVI','DEVANGERE','TUMKURU','DAVANAGERE','BANGALORE','BELGAUM','HUBLI','MANGALURU','MANIPAL','MYSORE','SHIVAMOGGA','TUMAKURU')), 0) AS Karnataka_gross,

      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('DELHI','NOIDA','GHAZIABAD','LUCKNOW','KANPUR','AGRA','MEERUT','BAREILLY','PRAYAGRAJ','GORAKHPUR',
           'VARANASI','MATHURA','SAHARANPUR','DEHRADUN','ROORKE','HARIDWAR','ALIGARH','ALLAHABAD','JHANSI','MORADABAD','NOIDA 1','ROORKEE','RUDRAPUR','GURUGRAM','FARIDABAD','SONIPAT','PANCHKULA',
           'KURUKSHETRA','PANIPAT','HISAR','AMBALA','KARNAL','REWARI','GURGAON')), 0) AS Delhi_UP_H_gross,

      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('CHENNAI','COIMBATORE','MADURAI','VELLORE','TIRUCHIRAPPALLI','SALEM','PUDUCHERRY','PONDICHERRY','KANCHIPURAM','KARAIKKUDI','KARUR','NAGERCOIL','THANJAVUR','THOOTHUKUDI','TIRUNELVELI','TIRUPUR','TRICHY'
          )), 0) AS Tamil_Nadu_gross,
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('AHMEDABAD','SURAT','VADODRA','RAJKOT','MEHSANA','ANAND','VALSAD','VADODARA')), 0) AS Gujarat_gross,
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('KOLKATA')), 0) AS West_Bengal_gross,
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('JAIPUR','KOTA','UDAIPUR','BHIWADI','ALWAR','NEEMRANA','AJMER','BIKANER')), 0) AS Rajasthan_gross,
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('KOCHI','PALAKKAD','THRISSUR','ALAPPUZHA','KOLLAM','KOTTAYAM','KOZHIKODE','THIRUVALLA','THIRUVANANTHAPURAM')), 0) AS Kerala_gross,

      -- Expanded Odisha Cities
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('BHUBANESWAR','CUTTACK','ROURKELA','BERHAMPUR','SAMBALPUR','PURI','BALASORE')), 0) AS Odisha_gross,
      -- Expanded Himachal Pradesh Cities
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('SHIMLA','MANDI','KULLU','DHARAMSALA','SOLAN','UNA','CHANDIGARH','SAS NAGAR','LUDHIANA','JALANDHAR','PATIALA','AMRITSAR','BATHINDA','SRINAGAR','JAMMU','ANANTNAG',
          'BARAMULLA','UDHAMPUR','KATHUA')), 0) AS PB_HP_JK_gross,

      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('MUMBAI','PUNE','NAGPUR','NASHIK','CHATRAPATI SAMBHAJI NAGAR','AHMEDNAGAR','AMRAVATI','AURANGABAD','CENTRAL GOA','KOLHAPUR','LATUR','LONAVLA','NANDED','SATARA')), 0) AS Maha_gross,

      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('HYDERABAD','VIJAYAWADA','GUNTUR','WARANGAL','KARIMNAGAR','ANANTAPUR', 'KAKINADA','RAJAHMUNDRY','TIRUPATI','VIZAG','VIZIANAGARAM','KURNOOL','NELLORE','KHAMMAM'
      )), 0) AS APT_gross,

      -- Expanded Bihar & Jharkhand Cities
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('PATNA','GAYA','BHAGALPUR','MUZAFFARPUR','RANCHI','JAMSHEDPUR','DHANBAD','BOKARO')), 0) AS BiharJ_gross,

      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('INDORE','BHILAI','BHOPAL','GWALIOR','JABALPUR','UJJAIN','RAIPUR'
          )), 0) AS MP_gross,

      -- Expanded Northeast (NE) Cities
      COALESCE(sum(gross_sales) FILTER (WHERE upper(trim(city)) IN
          ('GUWAHATI','SHILLONG','AGARTALA','IMPHAL','AIZAWL','KOHIMA','GANGTOK','DIBRUGARH','SILCHAR')), 0) AS NE_gross
    FROM bellavita_orders.bellavita_swiggy_orders_jan2025_sept2025
    WHERE order_date BETWEEN '2025-01-01' AND '2025-09-30'
    GROUP BY order_date, l3_category
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", l3_category, APT_mrp AS metric_mrp, APT_gross AS metric_gross FROM base
    UNION ALL
    SELECT order_date, 'Maha', l3_category, Maha_mrp, Maha_gross FROM base
    UNION ALL
    SELECT order_date, 'Karnataka', l3_category, Karnataka_mrp, Karnataka_gross FROM base
    UNION ALL
    SELECT order_date, 'Delhi_UP_H', l3_category, Delhi_UP_H_mrp, Delhi_UP_H_gross FROM base
    UNION ALL
    SELECT order_date, 'Tamil_Nadu', l3_category, Tamil_Nadu_mrp, Tamil_Nadu_gross FROM base
    UNION ALL
    SELECT order_date, 'Gujarat', l3_category, Gujarat_mrp, Gujarat_gross FROM base
    UNION ALL
    SELECT order_date, 'West_Bengal', l3_category, West_Bengal_mrp, West_Bengal_gross FROM base
    UNION ALL
    SELECT order_date, 'Rajasthan', l3_category, Rajasthan_mrp, Rajasthan_gross FROM base
    UNION ALL
    SELECT order_date, 'Kerala', l3_category, Kerala_mrp, Kerala_gross FROM base
    UNION ALL
    SELECT order_date, 'MP', l3_category, MP_mrp, MP_gross FROM base
    UNION ALL
    SELECT order_date, 'Odisha', l3_category, Odisha_mrp, Odisha_gross FROM base
    UNION ALL
    SELECT order_date, 'PB_HP_JK', l3_category, PB_HP_JK_mrp, PB_HP_JK_gross FROM base
    UNION ALL
    SELECT order_date, 'NE', l3_category, NE_mrp, NE_gross FROM base
    UNION ALL
    SELECT order_date, 'BiharJ', l3_category, BiharJ_mrp, BiharJ_gross FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN l3_category ilike '%perfume%' THEN 'fragrance'
  	else 'non_fragrance'
      END AS campaign_group_1,
      CASE 
        WHEN l3_category ilike '%perfume%' THEN 'fragrance_bath_and_body'
        WHEN l3_category ilike '%fragrance shower gel%' THEN 'fragrance_bath_and_body'
  	else 'non_fragrance_bath_and_body'
      END AS campaign_group_2,
      metric_mrp,
      metric_gross
    FROM unpivoted
  )

  SELECT 
    "Date",
    "Geo",
    COALESCE(
      (SUM(metric_mrp - metric_gross) FILTER (WHERE campaign_group_1 = 'fragrance'))
      /
      NULLIF(SUM(metric_mrp) FILTER (WHERE campaign_group_1 = 'fragrance'), 0),
      0
    ) * 100 AS swiggy_orders_fragrance_discount_pct,
    
    COALESCE(
      (SUM(metric_mrp - metric_gross) FILTER (WHERE campaign_group_1 = 'non_fragrance'))
      /
      NULLIF(SUM(metric_mrp) FILTER (WHERE campaign_group_1 = 'non_fragrance'), 0),
      0
    ) * 100 AS swiggy_orders_non_fragrance_discount_pct,
    
    COALESCE(
      (SUM(metric_mrp - metric_gross) FILTER (WHERE campaign_group_2 = 'fragrance_bath_and_body'))
      /
      NULLIF(SUM(metric_mrp) FILTER (WHERE campaign_group_2 = 'fragrance_bath_and_body'), 0),
      0
    ) * 100 AS swiggy_orders_fragrance_bath_and_body_discount_pct,
    
    COALESCE(
      (SUM(metric_mrp - metric_gross) FILTER (WHERE campaign_group_2 = 'non_fragrance_bath_and_body'))
      /
      NULLIF(SUM(metric_mrp) FILTER (WHERE campaign_group_2 = 'non_fragrance_bath_and_body'), 0),
      0
    ) * 100 AS swiggy_orders_non_fragrance_bath_and_body_discount_pct,

	COALESCE(
  		SUM(metric_mrp - metric_gross)
  		/
  		NULLIF(SUM(metric_mrp), 0),
  		0
	) * 100 AS swiggy_all_orders_discount_pct
	
        
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);




