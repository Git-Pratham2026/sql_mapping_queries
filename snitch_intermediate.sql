create table DS_fb_campaign as (
  WITH base AS (
    SELECT 
      campaign_date,objective,campaign_name,region,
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
    FROM snitch_fb_ads.snitch_fb_cmp_geo
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-31'
    GROUP BY campaign_date, objective,campaign_name, region
  )
  ,unpivoted AS (
    SELECT objective,campaign_name,campaign_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Maha', Maha FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'MP', MP FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'NE', NE FROM base
    UNION ALL SELECT objective,campaign_name,campaign_date, 'BiharJ', BiharJ FROM base
  )
 , categorized as (
     select 
	 "Date",
    "Geo",
	objective,
	CASE 
	WHEN campaign_name = 'Prospect_Videos' then 'prospect_videos'
	WHEN campaign_name ilike '%retargeting%' or campaign_name ilike '%remarketing%' then 'retargeting'
	when campaign_name ilike '%prospect%' and campaign_name != 'prospect_videos' then 'other_prospect'
	when campaign_name ilike '%%advantage%' then 'advantage'
	when campaign_name ilike '%plus%' then 'plus'
	when campaign_name ilike '%lookalike%' then 'lookalike'
	else 'others'
END AS campaign_mapping,
metric
from unpivoted
 )
  SELECT 
    "Date",
    "Geo",

	COALESCE(SUM(
    CASE 
        WHEN campaign_mapping = 'prospect_videos' 
        THEN metric 
        ELSE 0 
    END
), 0) AS grp52_meta_prospect_videos,

	COALESCE(SUM(
    CASE 
        WHEN campaign_mapping = 'retargeting'
        THEN metric 
        ELSE 0 
    END
), 0) AS grp52_meta_retargeting,

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'other_prospect'
        THEN metric 
        ELSE 0 
    END
), 0) AS grp52_meta_other_prospect,

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'advantage'
        THEN metric 
        ELSE 0 
    END
), 0) AS grp52_meta_advantage,

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'plus'
        THEN metric 
        ELSE 0 
    END
), 0) AS grp52_meta_plus,

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'lookalike'
        THEN metric 
        ELSE 0 
    END
), 0) AS grp52_meta_lookalike,

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'others'
        THEN metric 
        ELSE 0 
    END
), 0) AS grp52_meta_other_campaign_names,

    COALESCE(SUM(
    CASE 
        WHEN objective = 'OUTCOME_SALES' 
        THEN metric 
        ELSE 0 
    END
), 0) AS grp53_meta_OUTCOME_SALES,

COALESCE(SUM(
    CASE 
        WHEN objective = 'PRODUCT_CATALOG_SALES' 
        THEN metric 
        ELSE 0 
    END
), 0) AS grp53_meta_PRODUCT_CATALOG_SALES,

COALESCE(SUM(
    CASE 
        WHEN objective NOT IN ('OUTCOME_SALES', 'PRODUCT_CATALOG_SALES') 
        THEN metric 
        ELSE 0 
    END
), 0) AS grp53_meta_other_objectives,

	coalesce(sum(metric),0) as meta_all 
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);




CREATE table DS_google_campaign AS (
    WITH geo_data AS (
      SELECT 
        campaign_date,
       campaign_name,campaign_type,
        spend,
        COALESCE(geo_state, geo_region) AS geo
      FROM snitch_gads.snitch_gads_cmp_geo
      WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-31'
    ),
    base AS (
      SELECT 
        campaign_date,
        campaign_name,campaign_type,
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
      GROUP BY campaign_date,campaign_name,  campaign_type
    ),
    unpivoted AS (
      SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_name,campaign_type, APT AS metric FROM base
      UNION ALL SELECT campaign_date, 'Maha', campaign_name,campaign_type, Maha FROM base
      UNION ALL SELECT campaign_date, 'Karnataka', campaign_name,campaign_type, Karnataka FROM base
      UNION ALL SELECT campaign_date, 'Delhi_UP_H', campaign_name,campaign_type, Delhi_UP_H FROM base
      UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_name,campaign_type, Tamil_Nadu FROM base
      UNION ALL SELECT campaign_date, 'Gujarat', campaign_name,campaign_type, Gujarat FROM base
      UNION ALL SELECT campaign_date, 'West_Bengal', campaign_name,campaign_type, West_Bengal FROM base
      UNION ALL SELECT campaign_date, 'PB_HP_JK', campaign_name,campaign_type, PB_HP_JK FROM base
      UNION ALL SELECT campaign_date, 'Rajasthan', campaign_name,campaign_type, Rajasthan FROM base
      UNION ALL SELECT campaign_date, 'Kerala', campaign_name,campaign_type, Kerala FROM base
      UNION ALL SELECT campaign_date, 'MP', campaign_name,campaign_type, MP FROM base
      UNION ALL SELECT campaign_date, 'Odisha', campaign_name,campaign_type, Odisha FROM base
      UNION ALL SELECT campaign_date, 'NE', campaign_name,campaign_type, NE FROM base
      UNION ALL SELECT campaign_date, 'BiharJ', campaign_name,campaign_type, BiharJ FROM base
    ),
    categorized AS (
      SELECT 
        "Date",
        "Geo",
		CASE
			WHEN campaign_name 	= 'Brand_Performance_Max-Snitch' then 'brand'
			when campaign_name 	!= 'Brand_Performance_Max-Snitch' and campaign_type = 'PERFORMANCE_MAX' then 'other_perfor_max'
		end as campaign_mapping,
        CASE 
         WHEN campaign_type = 'PERFORMANCE_MAX' THEN 'PERFORMANCE_MAX'
		 WHEN campaign_type = 'SEARCH' THEN 'SEARCH'
		 WHEN campaign_type = 'MULTI_CHANNEL' THEN 'MULTI_CHANNEL'
		 WHEN campaign_type = 'DEMAND_GEN' THEN 'DEMAND_GEN'
		 WHEN campaign_type = 'VIDEO' THEN 'VIDEO'
		ELSE 'other'
        END AS campaign_group,
		
        metric
      FROM unpivoted
    )
  SELECT 
  "Date",
  "Geo",

  COALESCE(SUM(CASE WHEN campaign_mapping = 'brand' THEN metric ELSE 0 END), 0) 
    AS google_md_brand,
	
  COALESCE(SUM(CASE WHEN campaign_mapping = 'other_perfor_max' THEN metric ELSE 0 END), 0) 
    AS google_md_other_perfor_max,
  
 COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) 
    AS grp54_google_md_PERFORMANCE_MAX,
  COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) 
    AS grp54_google_md_SEARCH,
  COALESCE(SUM(CASE WHEN campaign_group = 'MULTI_CHANNEL' THEN metric ELSE 0 END), 0) 
    AS grp54_google_md_MULTI_CHANNEL,
  COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) 
    AS grp54_google_md_DEMAND_GEN,
  COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) 
    AS grp54_google_md_VIDEO,
  COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) 
    AS grp54_google_md_other,
	
  COALESCE(SUM(metric), 0) AS Google_all ,
  
  COALESCE(SUM(metric), 0) - COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) 
    as google_md_non_perf_max


  
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
  );


  create table DS_d2c as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,customer_flag,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quant) FILTER (WHERE state_mapping IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_d2c_orders_jan2024_4feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category,customer_flag
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category,customer_flag, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category,customer_flag, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category,customer_flag, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category,customer_flag, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category,customer_flag, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category,customer_flag, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category,customer_flag, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category,customer_flag, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category,customer_flag, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category,customer_flag, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category,customer_flag, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category,customer_flag, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category,customer_flag, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category,customer_flag, BiharJ FROM base
 )
  SELECT 
    "Date",
    "Geo",
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 'shirts' THEN metric ELSE 0 END),0) AS d2c_shirts_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS d2c_tshirts_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 'jeans' THEN metric ELSE 0 END),0) AS d2c_jeans_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 'trousers' THEN metric ELSE 0 END),0) AS d2c_trousers_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS d2c_cargo_pants_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS d2c_overshirt_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 'jackets' THEN metric ELSE 0 END),0) AS d2c_jackets_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS d2c_sweaters_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters') THEN metric ELSE 0 END),0) AS d2c_others_new,
	COALESCE(SUM(CASE WHEN customer_flag='new' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS d2c_winter_wear_new,
	COALESCE(SUM(CASE WHEN customer_flag='new' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS d2c_shirt_new,
	COALESCE(SUM(CASE WHEN customer_flag='new' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS d2c_bottom_wear_new,
	
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 'shirts' THEN metric ELSE 0 END),0) AS d2c_shirts_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS d2c_tshirts_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 'jeans' THEN metric ELSE 0 END),0) AS d2c_jeans_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 'trousers' THEN metric ELSE 0 END),0) AS d2c_trousers_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS d2c_cargo_pants_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS d2c_overshirt_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 'jackets' THEN metric ELSE 0 END),0) AS d2c_jackets_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS d2c_sweaters_repeat,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters') THEN metric ELSE 0 END),0) AS d2c_others_repeat,
	COALESCE(SUM(CASE WHEN customer_flag='repeat' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS d2c_winter_wear_repeat,
	COALESCE(SUM(CASE WHEN customer_flag='repeat' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS d2c_shirt_repeat,
	COALESCE(SUM(CASE WHEN customer_flag='repeat' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS d2c_bottom_wear_repeat,
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS d2c_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS d2c_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS d2c_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS d2c_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS d2c_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS d2c_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS d2c_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS d2c_sweaters,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters') THEN metric ELSE 0 END),0) AS d2c_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS d2c_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS d2c_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS d2c_bottom_wear,
	
	COALESCE(SUM(CASE WHEN customer_flag = 'new' THEN metric ELSE 0 END),0) AS d2c_new,
	COALESCE(SUM(CASE WHEN customer_flag = 'repeat' THEN metric ELSE 0 END),0) AS d2c_repeat,

	
	SUM(metric) AS d2c_all
    
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table DS_stores_orders as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,customer_type,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_stores_orders_jan2024_04feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category,customer_type
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category,customer_type, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category,customer_type, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category,customer_type, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category,customer_type, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category,customer_type, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category,customer_type, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category,customer_type, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category,customer_type, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category,customer_type, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category,customer_type, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category,customer_type, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category,customer_type, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category,customer_type, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category,customer_type, BiharJ FROM base
 )
  SELECT 
    "Date",
    "Geo",
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'shirts' THEN metric ELSE 0 END),0) AS stores_shirts_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS stores_tshirts_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'jeans' THEN metric ELSE 0 END),0) AS stores_jeans_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'trousers' THEN metric ELSE 0 END),0) AS stores_trousers_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS stores_cargo_pants_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS stores_overshirt_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'jackets' THEN metric ELSE 0 END),0) AS stores_jackets_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS stores_sweaters_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'perfumes' THEN metric ELSE 0 END),0) AS stores_perfumes_new,
	
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS stores_others_new,
	
	COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS stores_winter_wear_new,
	COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS stores_shirt_new,
	COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS stores_bottom_wear_new,
	
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'shirts' THEN metric ELSE 0 END),0) AS stores_shirts_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS stores_tshirts_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'jeans' THEN metric ELSE 0 END),0) AS stores_jeans_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'trousers' THEN metric ELSE 0 END),0) AS stores_trousers_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS stores_cargo_pants_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS stores_overshirt_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'jackets' THEN metric ELSE 0 END),0) AS stores_jackets_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS stores_sweaters_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'perfumes' THEN metric ELSE 0 END),0) AS stores_perfumes_repeat,
	
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS stores_others_repeat,
	
	COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS stores_winter_wear_repeat,
	COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS stores_shirt_repeat,
	COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS stores_bottom_wear_repeat,	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS stores_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS stores_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS stores_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS stores_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS stores_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS stores_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS stores_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS stores_sweaters,
	COALESCE(SUM(CASE WHEN category = 'perfumes' THEN metric ELSE 0 END),0) AS stores_perfumes,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS stores_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS stores_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS stores_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS stores_bottom_wear,
	
	COALESCE(SUM(CASE WHEN customer_type = 'new' THEN metric ELSE 0 END),0) AS stores_new,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' THEN metric ELSE 0 END),0) AS stores_repeat,

	
	SUM(metric) AS stores_all
    
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);




create table DS_marketplace_ajio_orders as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category, BiharJ FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS ajio_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS ajio_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS ajio_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS ajio_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS ajio_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS ajio_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS ajio_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS ajio_sweaters,
	COALESCE(SUM(CASE WHEN category = 'denim' THEN metric ELSE 0 END),0) AS ajio_denim,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim') THEN metric ELSE 0 END),0) AS ajio_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS ajio_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS ajio_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS ajio_bottom_wear,
	
	SUM(metric) AS ajio_all
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table DS_marketplace_AMAZON_orders as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'AMAZON' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category, BiharJ FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS AMAZON_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS AMAZON_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS AMAZON_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS AMAZON_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS AMAZON_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS AMAZON_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS AMAZON_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS AMAZON_sweaters,
	COALESCE(SUM(CASE WHEN category = 'denim' THEN metric ELSE 0 END),0) AS AMAZON_denim,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim') THEN metric ELSE 0 END),0) AS AMAZON_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS AMAZON_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS AMAZON_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS AMAZON_bottom_wear,
	
	SUM(metric) AS AMAZON_all
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_marketplace_FLIPKART_orders as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'FLIPKART' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category, BiharJ FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS FLIPKART_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS FLIPKART_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS FLIPKART_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS FLIPKART_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS FLIPKART_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS FLIPKART_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS FLIPKART_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS FLIPKART_sweaters,
	COALESCE(SUM(CASE WHEN category = 'denim' THEN metric ELSE 0 END),0) AS FLIPKART_denim,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim') THEN metric ELSE 0 END),0) AS FLIPKART_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS FLIPKART_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS FLIPKART_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS FLIPKART_bottom_wear,
	
	SUM(metric) AS FLIPKART_all
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_marketplace_MYNTRA_orders as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'MYNTRA' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category, BiharJ FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS MYNTRA_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS MYNTRA_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS MYNTRA_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS MYNTRA_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS MYNTRA_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS MYNTRA_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS MYNTRA_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS MYNTRA_sweaters,
	COALESCE(SUM(CASE WHEN category = 'denim' THEN metric ELSE 0 END),0) AS MYNTRA_denim,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim') THEN metric ELSE 0 END),0) AS MYNTRA_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS MYNTRA_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS MYNTRA_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS MYNTRA_bottom_wear,
	
	SUM(metric) AS MYNTRA_all
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);







create table DS_marketplace_NYKAA_orders as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'NYKAA' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category, BiharJ FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS NYKAA_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS NYKAA_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS NYKAA_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS NYKAA_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS NYKAA_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS NYKAA_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS NYKAA_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS NYKAA_sweaters,
	COALESCE(SUM(CASE WHEN category = 'denim' THEN metric ELSE 0 END),0) AS NYKAA_denim,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim') THEN metric ELSE 0 END),0) AS NYKAA_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS NYKAA_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS NYKAA_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS NYKAA_bottom_wear,
	
	SUM(metric) AS NYKAA_all
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);





create table DS_myntra_spends as (
  select campaign_date as "Date",sum(myntra_spends) as myntra_spends
  from snitch_other_ads.snitch_marketplace_marketing_jan2024_dec2025
  where campaign_date between '2024-01-01' and '2026-01-31'
  group by campaign_date
);

create table DS_amazon_spends as (
  select campaign_date as "Date",sum(amazon_spends) as amazon_spends
  from snitch_other_ads.snitch_marketplace_marketing_jan2024_dec2025
  where campaign_date between '2024-01-01' and '2026-01-31'
  group by campaign_date
);


create table DS_flipkart_spends as (
  select campaign_date as "Date",sum(flipkart) as flipkart_spends
  from snitch_other_ads.snitch_marketplace_marketing_jan2024_dec2025
  where campaign_date between '2024-01-01' and '2026-01-31'
  group by campaign_date
);


create table DS_sms_spends as (
  select campaign_date as "Date",sum(sms_spend) as sms_spends
  from snitch_other_ads.snitch_other_spends_jan2024_1feb2026
  where campaign_date between '2024-01-01' and '2026-01-31'
  group by campaign_date
);


create table DS_wp_spends as (
  select campaign_date as "Date",sum(wp_spend) as wp_spends
  from snitch_other_ads.snitch_other_spends_jan2024_1feb2026
  where campaign_date between '2024-01-01' and '2026-01-31'
  group by campaign_date
);


create table DS_affiliate_spends as (
  select campaign_date as "Date",sum(affiliate_spend) as affiliate_spends
  from snitch_other_ads.snitch_other_spends_jan2024_1feb2026
  where campaign_date between '2024-01-01' and '2026-01-31'
  group by campaign_date
);



create table DS_stores_orders_discounts_pct as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,customer_type,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM snitch_orders.snitch_stores_orders_jan2024_04feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category,customer_type
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",category,  customer_type,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category, customer_type, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category, customer_type, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category, customer_type, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category, customer_type, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category, customer_type, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category, customer_type, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category, customer_type, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category, customer_type, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category, customer_type, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category, customer_type, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category, customer_type, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category, customer_type, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category, customer_type, BiharJ_discount,      BiharJ_mrp      FROM base
 )
  SELECT 
    "Date",
    "Geo",
	COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'shirts'), 0), 0) AS stores_shirts_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 't-shirts'), 0), 0) AS stores_tshirts_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'jeans'), 0), 0) AS stores_jeans_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'trousers'), 0), 0) AS stores_trousers_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'cargo pants'), 0), 0) AS stores_cargo_pants_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'overshirt'), 0), 0) AS stores_overshirt_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'jackets'), 0), 0) AS stores_jackets_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'sweaters'), 0), 0) AS stores_sweaters_new_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'perfumes') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'perfumes'), 0), 0) AS stores_perfumes_new_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS stores_others_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS stores_winter_wear_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('shirts','t-shirts')), 0), 0) AS stores_shirt_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS stores_bottom_wear_new_discount_pct,

-- Repeat customer discount percentages by category
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'shirts'), 0), 0) AS stores_shirts_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 't-shirts'), 0), 0) AS stores_tshirts_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jeans'), 0), 0) AS stores_jeans_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'trousers'), 0), 0) AS stores_trousers_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'cargo pants'), 0), 0) AS stores_cargo_pants_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'overshirt'), 0), 0) AS stores_overshirt_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jackets'), 0), 0) AS stores_jackets_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'sweaters'), 0), 0) AS stores_sweaters_repeat_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'perfumes') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'perfumes'), 0), 0) AS stores_perfumes_repeat_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS stores_others_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS stores_winter_wear_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('shirts','t-shirts')), 0), 0) AS stores_shirt_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS stores_bottom_wear_repeat_discount_pct,

-- Overall discount percentages by category (all customers)
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS stores_shirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS stores_tshirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS stores_jeans_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS stores_trousers_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS stores_cargo_pants_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS stores_overshirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS stores_jackets_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS stores_sweaters_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'perfumes') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'perfumes'), 0), 0) AS stores_perfumes_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS stores_others_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS stores_winter_wear_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS stores_shirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS stores_bottom_wear_discount_pct,

-- Overall discount percentages by customer type
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new'), 0), 0) AS stores_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat'), 0), 0) AS stores_repeat_discount_pct,

-- Total discount percentage
COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS stores_all_discount_pct  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table DS_stores_orders_discounts_pct as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,customer_type,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM snitch_orders.snitch_stores_orders_jan2024_04feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category,customer_type
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",category,  customer_type,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category, customer_type, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category, customer_type, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category, customer_type, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category, customer_type, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category, customer_type, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category, customer_type, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category, customer_type, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category, customer_type, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category, customer_type, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category, customer_type, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category, customer_type, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category, customer_type, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category, customer_type, BiharJ_discount,      BiharJ_mrp      FROM base
 )
  SELECT 
    "Date",
    "Geo",
	COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'shirts'), 0), 0) AS stores_shirts_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 't-shirts'), 0), 0) AS stores_tshirts_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'jeans'), 0), 0) AS stores_jeans_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'trousers'), 0), 0) AS stores_trousers_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'cargo pants'), 0), 0) AS stores_cargo_pants_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'overshirt'), 0), 0) AS stores_overshirt_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'jackets'), 0), 0) AS stores_jackets_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'sweaters'), 0), 0) AS stores_sweaters_new_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'perfumes') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'perfumes'), 0), 0) AS stores_perfumes_new_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS stores_others_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS stores_winter_wear_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('shirts','t-shirts')), 0), 0) AS stores_shirt_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS stores_bottom_wear_new_discount_pct,

-- Repeat customer discount percentages by category
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'shirts'), 0), 0) AS stores_shirts_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 't-shirts'), 0), 0) AS stores_tshirts_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jeans'), 0), 0) AS stores_jeans_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'trousers'), 0), 0) AS stores_trousers_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'cargo pants'), 0), 0) AS stores_cargo_pants_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'overshirt'), 0), 0) AS stores_overshirt_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jackets'), 0), 0) AS stores_jackets_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'sweaters'), 0), 0) AS stores_sweaters_repeat_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'perfumes') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'perfumes'), 0), 0) AS stores_perfumes_repeat_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS stores_others_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS stores_winter_wear_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('shirts','t-shirts')), 0), 0) AS stores_shirt_repeat_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS stores_bottom_wear_repeat_discount_pct,

-- Overall discount percentages by category (all customers)
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS stores_shirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS stores_tshirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS stores_jeans_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS stores_trousers_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS stores_cargo_pants_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS stores_overshirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS stores_jackets_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS stores_sweaters_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'perfumes') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'perfumes'), 0), 0) AS stores_perfumes_discount_pct,
	
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS stores_others_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS stores_winter_wear_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS stores_shirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS stores_bottom_wear_discount_pct,

-- Overall discount percentages by customer type
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new'), 0), 0) AS stores_new_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat'), 0), 0) AS stores_repeat_discount_pct,

-- Total discount percentage
COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS stores_all_discount_pct  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_marketplace_NYKAA_orders as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'NYKAA' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category, BiharJ FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS NYKAA_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS NYKAA_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS NYKAA_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS NYKAA_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS NYKAA_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS NYKAA_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS NYKAA_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS NYKAA_sweaters,
	COALESCE(SUM(CASE WHEN category = 'denim' THEN metric ELSE 0 END),0) AS NYKAA_denim,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim') THEN metric ELSE 0 END),0) AS NYKAA_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS NYKAA_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS NYKAA_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS NYKAA_bottom_wear,
	
	SUM(metric) AS NYKAA_all
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table DS_marketplace_ajio_orders_discount_pct as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'AJIO' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",category,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      discount_metric,
      mrp_metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS ajio_shirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS ajio_tshirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS ajio_jeans_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS ajio_trousers_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS ajio_cargo_pants_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS ajio_overshirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS ajio_jackets_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS ajio_sweaters_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS ajio_denim_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS ajio_others_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS ajio_winter_wear_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS ajio_shirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS ajio_bottom_wear_discount_pct,

-- Overall discount percentage
COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS ajio_all_discount_pct	
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_marketplace_amazon_orders_discount_pct as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'AMAZON' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",category,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      discount_metric,
      mrp_metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS amazon_shirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS amazon_tshirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS amazon_jeans_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS amazon_trousers_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS amazon_cargo_pants_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS amazon_overshirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS amazon_jackets_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS amazon_sweaters_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS amazon_denim_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS amazon_others_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS amazon_winter_wear_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS amazon_shirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS amazon_bottom_wear_discount_pct,

-- Overall discount percentage
COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS amazon_all_discount_pct	
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table DS_marketplace_FLIPKART_orders_discount_pct as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'FLIPKART' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",category,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      discount_metric,
      mrp_metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS FLIPKART_shirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS FLIPKART_tshirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS FLIPKART_jeans_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS FLIPKART_trousers_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS FLIPKART_cargo_pants_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS FLIPKART_overshirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS FLIPKART_jackets_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS FLIPKART_sweaters_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS FLIPKART_denim_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS FLIPKART_others_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS FLIPKART_winter_wear_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS FLIPKART_shirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS FLIPKART_bottom_wear_discount_pct,

-- Overall discount percentage
COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS FLIPKART_all_discount_pct	
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_marketplace_MYNTRA_orders_discount_pct as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'MYNTRA' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",category,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      discount_metric,
      mrp_metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS MYNTRA_shirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS MYNTRA_tshirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS MYNTRA_jeans_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS MYNTRA_trousers_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS MYNTRA_cargo_pants_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS MYNTRA_overshirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS MYNTRA_jackets_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS MYNTRA_sweaters_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS MYNTRA_denim_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS MYNTRA_others_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS MYNTRA_winter_wear_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS MYNTRA_shirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS MYNTRA_bottom_wear_discount_pct,

-- Overall discount percentage
COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS MYNTRA_all_discount_pct	
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);




create table DS_marketplace_NYKAA_orders_discount_pct as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM snitch_orders.snitch_marketplace_orders_jan2024_03feb2026 
    WHERE channel = 'NYKAA' and order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",category,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
 CASE 
    WHEN category IS NULL THEN 'n/a'

    WHEN category = 'accessories' THEN 'accessories'
    WHEN category = 'bags' THEN 'bags'
    WHEN category = 'belts' THEN 'belts'

    WHEN category IN ('blazer', 'blazers') THEN 'blazers'
    WHEN category IN ('boxer', 'boxers') THEN 'boxers'

    WHEN category in ('cargo pants','cargo') THEN 'cargo pants'

    WHEN category IN ('chino', 'chinos') THEN 'chinos'

    WHEN category = 'co-ords' THEN 'co-ords'
    WHEN category = 'default' THEN 'default'
    WHEN category = 'denim' THEN 'denim'
    WHEN category = 'footwear' THEN 'footwear'
    WHEN category = 'hoodies' THEN 'hoodies'
    WHEN category = 'inner wear' THEN 'inner wear'

    WHEN category IN ('joggers', 'jogger', 'joggers & trackpants', 'jogsuit','trackpants')
        THEN 'joggers & trackpants'

    WHEN category IN ('jacket', 'jackets') THEN 'jackets'

    WHEN category = 'jeans' THEN 'jeans'

    WHEN category IN ('night suit & pyjamas', 'pyjamas', 'pyjama')
        THEN 'pyjamas'

    WHEN category = 'overshirt' THEN 'overshirt'
    WHEN category = 'denim' THEN 'denim'

    WHEN category IN ('shirt', 'shirts') THEN 'shirts'

    WHEN category = 'shoes' THEN 'shoes'
    WHEN category = 'shorts' THEN 'shorts'

    WHEN category IN ('sunglass', 'sunglasses') THEN 'sunglasses'

    WHEN category IN ('sweater', 'sweaters') THEN 'sweaters'
    WHEN category IN ('sweatshirt', 'sweatshirts') THEN 'sweatshirts'

    WHEN category IN ('t-shirt', 't-shirts') THEN 't-shirts'

    WHEN category IN ('trouser', 'trousers') THEN 'trousers'

    WHEN category = 'underpants' THEN 'inner wear'

    ELSE LOWER(category)
END AS category,
      discount_metric,
      mrp_metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",	
	
	COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS NYKAA_shirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS NYKAA_tshirts_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS NYKAA_jeans_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS NYKAA_trousers_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS NYKAA_cargo_pants_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS NYKAA_overshirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS NYKAA_jackets_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS NYKAA_sweaters_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS NYKAA_denim_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS NYKAA_others_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS NYKAA_winter_wear_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS NYKAA_shirt_discount_pct,
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS NYKAA_bottom_wear_discount_pct,

-- Overall discount percentage
COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS NYKAA_all_discount_pct	
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table ds_stores_b4_before_jul as (
with stores as (
	SELECT distinct store FROM snitch_orders.snitch_stores_orders_jan2024_04feb2026
	where order_Date <= '2025-06-30'
)
, base as (
    SELECT 
      order_date, lower(category) as category,customer_type,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_stores_orders_jan2024_04feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' and store in (select store from stores)
    GROUP BY order_date, category,customer_type
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category,customer_type, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category,customer_type, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category,customer_type, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category,customer_type, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category,customer_type, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category,customer_type, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category,customer_type, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category,customer_type, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category,customer_type, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category,customer_type, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category,customer_type, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category,customer_type, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category,customer_type, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category,customer_type, BiharJ FROM base
 )
  SELECT 
    "Date",
    "Geo",
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'shirts' THEN metric ELSE 0 END),0) AS stores_b4_shirts_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS stores_b4_tshirts_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'jeans' THEN metric ELSE 0 END),0) AS stores_b4_jeans_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'trousers' THEN metric ELSE 0 END),0) AS stores_b4_trousers_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS stores_b4_cargo_pants_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS stores_b4_overshirt_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'jackets' THEN metric ELSE 0 END),0) AS stores_b4_jackets_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS stores_b4_sweaters_new,
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'perfumes' THEN metric ELSE 0 END),0) AS stores_b4_perfumes_new,
	
	COALESCE(SUM(CASE WHEN customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS stores_b4_others_new,
	
	COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS stores_b4_winter_wear_new,
	COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS stores_b4_shirt_new,
	COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS stores_b4_bottom_wear_new,
	
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'shirts' THEN metric ELSE 0 END),0) AS stores_b4_shirts_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS stores_b4_tshirts_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'jeans' THEN metric ELSE 0 END),0) AS stores_b4_jeans_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'trousers' THEN metric ELSE 0 END),0) AS stores_b4_trousers_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS stores_b4_cargo_pants_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS stores_b4_overshirt_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'jackets' THEN metric ELSE 0 END),0) AS stores_b4_jackets_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS stores_b4_sweaters_repeat,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'perfumes' THEN metric ELSE 0 END),0) AS stores_b4_perfumes_repeat,
	
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS stores_b4_others_repeat,
	
	COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS stores_b4_winter_wear_repeat,
	COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS stores_b4_shirt_repeat,
	COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS stores_b4_bottom_wear_repeat,	
	
	COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS stores_b4_shirts,
	COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS stores_b4_tshirts,
	COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS stores_b4_jeans,
	COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS stores_b4_trousers,
	COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS stores_b4_cargo_pants,
	COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS stores_b4_overshirt,
	COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS stores_b4_jackets,
	COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS stores_b4_sweaters,
	COALESCE(SUM(CASE WHEN category = 'perfumes' THEN metric ELSE 0 END),0) AS stores_b4_perfumes,
	COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS stores_b4_others,
	COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS stores_b4_winter_wear,
	COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS stores_b4_shirt,
	COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS stores_b4_bottom_wear,
	
	COALESCE(SUM(CASE WHEN customer_type = 'new' THEN metric ELSE 0 END),0) AS stores_b4_new,
	COALESCE(SUM(CASE WHEN customer_type = 'repeat' THEN metric ELSE 0 END),0) AS stores_b4_repeat,

	
	SUM(metric) AS stores_b4_all
    
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);




create table ds_stores_footfall as (
with base as (
	select order_date,
	COALESCE(SUM(footfall) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Chandigarh', 'Punjab state','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
	  from snitch_orders.snitch_stores_footfall_jul2025_1feb2026
	  where order_date between '2024-01-01' and '2026-01-31'
	  group by order_date
),
unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT order_date, 'MP', MP FROM base
    UNION ALL SELECT order_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT order_date, 'NE', NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', BiharJ FROM base
  )
  select "Date","Geo",sum(metric) as stores_footfall_all
  from unpivoted
  group by "Date","Geo"
  order by "Date","Geo"
);



select * from snitch_orders.snitch_stores_footfall_jul2025_1feb2026
	  where order_date between '2024-01-01' and '2026-01-31'
	  limit 100

create table ds_stores_footfall_b4 as (
with stores as (
	SELECT distinct store FROM snitch_orders.snitch_stores_orders_jan2024_04feb2026
	where order_Date <= '2025-06-30'
),base as (
	select order_date,
	COALESCE(SUM(footfall) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Chandigarh', 'Punjab state','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(footfall) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(footfall) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
	  from snitch_orders.snitch_stores_footfall_jul2025_1feb2026
	  where order_date between '2024-01-01' and '2026-01-31' and store in (select store from stores )
	  group by order_date
),
unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT order_date, 'MP', MP FROM base
    UNION ALL SELECT order_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT order_date, 'NE', NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', BiharJ FROM base
  )
  select "Date","Geo",sum(metric) as stores_footfall_b4_all
  from unpivoted
  group by "Date","Geo"
  order by "Date","Geo"
);


create table DS_count_stores as (
  WITH base AS (
    SELECT 
      order_date, lower(category) as category,customer_type,
      COALESCE(count(distinct store) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(count(distinct store) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(count(distinct store) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(count(distinct store) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(count(distinct store) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(count(distinct store) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM snitch_orders.snitch_stores_orders_jan2024_04feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, category,customer_type
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category,customer_type, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category,customer_type, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category,customer_type, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category,customer_type, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category,customer_type, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category,customer_type, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category,customer_type, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category,customer_type, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category,customer_type, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category,customer_type, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category,customer_type, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category,customer_type, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category,customer_type, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category,customer_type, BiharJ FROM base
 )
  SELECT 
    "Date",
    "Geo",
	
	SUM(metric) AS stores_count_all
    
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);