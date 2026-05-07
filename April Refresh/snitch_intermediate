create table new_snitch.DS_fb_campaign as (
  WITH base AS (
    SELECT m.campaign_date,m.objective,d.campaign_name,d.ad_name,d.adset_name,d.campaign_id,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Chandigarh', 'Punjab region','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(m.spend) FILTER (WHERE m.region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE

FROM snitch_fb_ads.snitch_fb_dims d
JOIN snitch_fb_ads.snitch_fb_measures m
ON d.ad_id = m.ad_id   
WHERE m.campaign_date BETWEEN '2024-01-01' AND '2026-04-15'
GROUP BY  m.campaign_date, m.objective,d.campaign_name,d.ad_name, d.adset_name,d.campaign_id 
 )
  ,unpivoted AS (
    SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Maha', Maha FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'MP', MP FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'NE', NE FROM base
    UNION ALL SELECT objective,campaign_name,ad_name,adset_name,campaign_id,campaign_date, 'BiharJ', BiharJ FROM base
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
	case
	when campaign_id = '120243826854660735' then 'New Advantage Plus Campaign'
	when campaign_id = '120244052020210735' then 'New Lookalike Campaign'
	else 'other'
end as campaign_grp,
case
	when adset_name ilike '%web%' and adset_name ilike '%instore%' then 'web and instore'
	else 'other'
end as adset_grp,
case
	when objective != 'PRODUCT_CATALOG_SALES' and ad_name ilike '%offline%' then 'offline centric'
	when objective != 'PRODUCT_CATALOG_SALES' and ad_name ilike '%t-shirt%' or (ad_name ilike '%tshirt%' and ad_name not ilike '%sweatshirt%') then 't-shirts'
	when objective != 'PRODUCT_CATALOG_SALES' and ad_name ilike '%shirt%' then 'shirts'
	when objective != 'PRODUCT_CATALOG_SALES' and ad_name ilike '%jean%' then 'jeans'
	when objective != 'PRODUCT_CATALOG_SALES' and ad_name ilike '%trouser%' then 'trousers'
	else 'other'
end as product_grp,
metric
from unpivoted
 )
  SELECT 
    "Date",
    "Geo",
	COALESCE(SUM(CASE WHEN CAMPAIGN_GRP = 'New Advantage Plus Campaign' THEN METRIC ELSE 0 END),0) AS "GRP43_META_MD_CAMPAIGN_2026_ADVANTAGE",
	COALESCE(SUM(CASE WHEN CAMPAIGN_GRP = 'New Lookalike Campaign' THEN METRIC ELSE 0 END),0) AS "GRP43_META_MD_CAMPAIGN_NEW_LOOKALIKE",
	COALESCE(SUM(CASE WHEN CAMPAIGN_GRP = 'other' THEN METRIC ELSE 0 END),0) AS "GRP43_META_MD_CAMPAIGN_OTHERS",
	
	COALESCE(SUM(CASE WHEN adset_grp = 'web and instore' THEN METRIC ELSE 0 END),0) AS "GRP44_META_MD_ADSET_WEB_AND_INSTORE",
	COALESCE(SUM(CASE WHEN adset_grp = 'other' THEN METRIC ELSE 0 END),0) AS "GRP44_META_MD_ADSET_OTHERS",
	
	COALESCE(SUM(CASE WHEN PRODUCT_GRP = 'offline centric' THEN METRIC ELSE 0 END),0) AS "GRP45_META_MD_ADNAME_OFFILINE_CENTRIC",
	COALESCE(SUM(CASE WHEN PRODUCT_GRP = 't-shirts' THEN METRIC ELSE 0 END),0) AS "GRP45_META_MD_ADNAME_TSHIRTS",
	COALESCE(SUM(CASE WHEN PRODUCT_GRP = 'shirts' THEN METRIC ELSE 0 END),0) AS "GRP45_META_MD_ADNAME_SHIRTS",
	COALESCE(SUM(CASE WHEN PRODUCT_GRP = 'jeans' THEN METRIC ELSE 0 END),0) AS "GRP45_META_MD_ADNAME_JEANS",
	COALESCE(SUM(CASE WHEN PRODUCT_GRP = 'trousers' THEN METRIC ELSE 0 END),0) AS "GRP45_META_MD_ADNAME_TROUSER",
	COALESCE(SUM(CASE WHEN PRODUCT_GRP = 'other' THEN METRIC ELSE 0 END),0) AS "GRP45_META_MD_ADNAME_OTHERS",

	COALESCE(SUM(
    CASE 
        WHEN campaign_mapping = 'prospect_videos' 
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP46_META_MD_PROSPECT_VIDEOS",

	COALESCE(SUM(
    CASE 
        WHEN campaign_mapping = 'retargeting'
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP46_META_MD_RETARGETING",

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'other_prospect'
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP46_META_MD_OTHER_PROSPECT",

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'advantage'
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP46_META_MD_ADVANTAGE",

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'plus'
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP46_META_MD_PLUS",

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'lookalike'
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP46_META_MD_LOOKALIKE",

	COALESCE(SUM(
    CASE 
        when campaign_mapping = 'others'
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP46_META_MD_OTHER_CAMPAIGN_NAMES",

    COALESCE(SUM(
    CASE 
        WHEN objective = 'OUTCOME_SALES' 
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP47_META_MD_OUTCOME_SALES",

COALESCE(SUM(
    CASE 
        WHEN objective = 'PRODUCT_CATALOG_SALES' 
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP47_META_MD_PRODUCT_CATALOG_SALES",

COALESCE(SUM(
    CASE 
        WHEN objective NOT IN ('OUTCOME_SALES', 'PRODUCT_CATALOG_SALES') 
        THEN metric 
        ELSE 0 
    END
), 0) AS "GRP47_META_MD_OTHER_OBJECTIVES",

	coalesce(sum(metric),0) as "META_MD_ALL" 
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


-- Google
CREATE table new_snitch.DS_google_campaign AS (
    WITH geo_data AS (
      SELECT 
        campaign_date,
       campaign_name,campaign_type,
        spend,
        COALESCE(geo_state, geo_region) AS geo
      from snitch_gads.snitch_gads_cmp_geo
      WHERE campaign_date BETWEEN '2024-01-01' AND '2026-04-15'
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
 COALESCE(SUM(CASE WHEN CAMPAIGN_MAPPING = 'brand' THEN METRIC ELSE 0 END), 0) AS "GOOGLE_MD_BRAND",
COALESCE(SUM(CASE WHEN CAMPAIGN_MAPPING = 'other_perfor_max' THEN METRIC ELSE 0 END), 0) AS "GOOGLE_MD_OTHER_PERFOR_MAX",
COALESCE(SUM(CASE WHEN CAMPAIGN_GROUP = 'PERFORMANCE_MAX' THEN METRIC ELSE 0 END), 0) AS "GRP4_GOOGLE_MD_PERFORMANCE_MAX",
COALESCE(SUM(CASE WHEN CAMPAIGN_GROUP = 'SEARCH' THEN METRIC ELSE 0 END), 0) AS "GRP4_GOOGLE_MD_SEARCH",
COALESCE(SUM(CASE WHEN CAMPAIGN_GROUP = 'MULTI_CHANNEL' THEN METRIC ELSE 0 END), 0) AS "GRP4_GOOGLE_MD_MULTI_CHANNEL",
COALESCE(SUM(CASE WHEN CAMPAIGN_GROUP = 'DEMAND_GEN' THEN METRIC ELSE 0 END), 0) AS "GRP4_GOOGLE_MD_DEMAND_GEN",
COALESCE(SUM(CASE WHEN CAMPAIGN_GROUP = 'VIDEO' THEN METRIC ELSE 0 END), 0) AS "GRP4_GOOGLE_MD_VIDEO",
COALESCE(SUM(CASE WHEN CAMPAIGN_GROUP = 'other' THEN METRIC ELSE 0 END), 0) AS "GRP4_GOOGLE_MD_OTHER",
COALESCE(SUM(METRIC), 0) AS "GOOGLE_ALL",
COALESCE(SUM(METRIC), 0) - COALESCE(SUM(CASE WHEN CAMPAIGN_GROUP = 'PERFORMANCE_MAX' THEN METRIC ELSE 0 END), 0) AS "GOOGLE_MD_NON_PERF_MAX"
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

-- Orders
create table new_snitch.DS_d2c as (
  WITH base AS (
    SELECT 
      order_date, UPPER(category) as category,UPPER(CUStomer_flag) AS CUSTOMER_FLAG,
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
    FROM snitch_orders.snitch_d2c_orders_jan2024_17apr2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-04-15' 
    GROUP BY order_date, category,customer_flag
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category,CUSTOMER_FLAG , APT AS metric FROM base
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
	COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'Shirts' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_SHIRTS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_TSHIRTS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_JEANS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'Trousers' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_TROUSERS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_CARGO_PANTS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_OVERSHIRT_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_JACKETS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_SWEATERS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY NOT IN ('Shirts','T-SHIRTS','JEANS','Trousers','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS') THEN METRIC ELSE 0 END),0) AS "GRP5_D2C_Y_OTHERS_NEW",

COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP6_D2C_Y_WINTER_WEAR_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP6_D2C_Y_SHIRT_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' AND CATEGORY IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP6_D2C_Y_BOTTOM_WEAR_NEW",

COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'Shirts' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_SHIRTS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_TSHIRTS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_JEANS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'Trousers' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_TROUSERS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_CARGO_PANTS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_OVERSHIRT_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_JACKETS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_SWEATERS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY NOT IN ('Shirts','T-SHIRTS','JEANS','Trousers','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS') THEN METRIC ELSE 0 END),0) AS "GRP7_D2C_Y_OTHERS_REPEAT",

COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP8_D2C_Y_WINTER_WEAR_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP8_D2C_Y_SHIRT_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' AND CATEGORY IN ('JEANS','Trousers','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP8_D2C_Y_BOTTOM_WEAR_REPEAT",

COALESCE(SUM(CASE WHEN CATEGORY = 'Shirts' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_SHIRTS",
COALESCE(SUM(CASE WHEN CATEGORY = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_TSHIRTS",
COALESCE(SUM(CASE WHEN CATEGORY = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_JEANS",
COALESCE(SUM(CASE WHEN CATEGORY = 'Trousers' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_TROUSERS",
COALESCE(SUM(CASE WHEN CATEGORY = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_CARGO_PANTS",
COALESCE(SUM(CASE WHEN CATEGORY = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_OVERSHIRT",
COALESCE(SUM(CASE WHEN CATEGORY = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_JACKETS",
COALESCE(SUM(CASE WHEN CATEGORY = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_SWEATERS",
COALESCE(SUM(CASE WHEN CATEGORY NOT IN ('Shirts','T-SHIRTS','JEANS','Trousers','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS') THEN METRIC ELSE 0 END),0) AS "GRP9_D2C_Y_OTHERS",

COALESCE(SUM(CASE WHEN CATEGORY IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP10_D2C_Y_WINTER_WEAR",
COALESCE(SUM(CASE WHEN CATEGORY IN ('Shirts','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP10_D2C_Y_SHIRT",
COALESCE(SUM(CASE WHEN CATEGORY IN ('JEANS','Trousers','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP10_D2C_Y_BOTTOM_WEAR",

COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'NEW' THEN METRIC ELSE 0 END),0) AS "GRP11_D2C_Y_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_FLAG = 'REPEAT' THEN METRIC ELSE 0 END),0) AS "GRP11_D2C_Y_REPEAT",

	SUM(metric) AS "D2C_Y_ALL"
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--stores orders
create table new_snitch.DS_stores_orders as (
  WITH base AS (
    SELECT 
      order_date, UPPER(category) as category,UPPER(customer_type) AS CUSTOMER_TYPE,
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
    FROM snitch_orders.snitch_stores_orders_jan2024_17apr2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_SHIRTS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_TSHIRTS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_JEANS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_TROUSERS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_CARGO_PANTS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_OVERSHIRT_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_JACKETS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_SWEATERS_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY = 'PERFUMES' THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_PERFUMES_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','PERFUMES') THEN METRIC ELSE 0 END),0) AS "GRP12_STORES_Y_OTHERS_NEW",

COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP13_STORES_Y_WINTER_WEAR_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP13_STORES_Y_SHIRT_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' AND CATEGORY IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP13_STORES_Y_BOTTOM_WEAR_NEW",

COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_SHIRTS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_TSHIRTS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_JEANS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_TROUSERS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_CARGO_PANTS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_OVERSHIRT_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_JACKETS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_SWEATERS_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY = 'PERFUMES' THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_PERFUMES_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','PERFUMES') THEN METRIC ELSE 0 END),0) AS "GRP14_STORES_Y_OTHERS_REPEAT",

COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP15_STORES_Y_WINTER_WEAR_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP15_STORES_Y_SHIRT_REPEAT",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' AND CATEGORY IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP15_STORES_Y_BOTTOM_WEAR_REPEAT",

COALESCE(SUM(CASE WHEN CATEGORY = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_SHIRTS",
COALESCE(SUM(CASE WHEN CATEGORY = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_TSHIRTS",
COALESCE(SUM(CASE WHEN CATEGORY = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_JEANS",
COALESCE(SUM(CASE WHEN CATEGORY = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_TROUSERS",
COALESCE(SUM(CASE WHEN CATEGORY = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_CARGO_PANTS",
COALESCE(SUM(CASE WHEN CATEGORY = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_OVERSHIRT",
COALESCE(SUM(CASE WHEN CATEGORY = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_JACKETS",
COALESCE(SUM(CASE WHEN CATEGORY = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_SWEATERS",
COALESCE(SUM(CASE WHEN CATEGORY = 'PERFUMES' THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_PERFUMES",
COALESCE(SUM(CASE WHEN CATEGORY NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','PERFUMES') THEN METRIC ELSE 0 END),0) AS "GRP16_STORES_Y_OTHERS",

COALESCE(SUM(CASE WHEN CATEGORY IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP17_STORES_Y_WINTER_WEAR",
COALESCE(SUM(CASE WHEN CATEGORY IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP17_STORES_Y_SHIRT",
COALESCE(SUM(CASE WHEN CATEGORY IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP17_STORES_Y_BOTTOM_WEAR",

COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'NEW' THEN METRIC ELSE 0 END),0) AS "GRP18_STORES_Y_NEW",
COALESCE(SUM(CASE WHEN CUSTOMER_TYPE = 'REPEAT' THEN METRIC ELSE 0 END),0) AS "GRP18_STORES_Y_REPEAT",
	SUM(metric) AS "STORES_Y_ALL"
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--mp ajio
create table new_snitch.DS_marketplace_ajio_orders as (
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
    FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
    WHERE channel = 'AJIO' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
	
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_SHIRTS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_TSHIRTS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_JEANS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_TROUSERS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_CARGO_PANTS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_OVERSHIRT",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_JACKETS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_SWEATERS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'DENIM' THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_DENIM",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','DENIM') THEN METRIC ELSE 0 END),0) AS "GRP19_AJIO_Y_OTHERS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP20_AJIO_Y_WINTER_WEAR",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP20_AJIO_Y_SHIRT",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP20_AJIO_Y_BOTTOM_WEAR",
	SUM(METRIC) AS "AJIO_Y_ALL"
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--mp amazon 
create table new_snitch.DS_marketplace_AMAZON_orders as (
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
    FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
    WHERE channel = 'AMAZON' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
	
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_SHIRTS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_TSHIRTS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_JEANS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_TROUSERS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_CARGO_PANTS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_OVERSHIRT",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_JACKETS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_SWEATERS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'DENIM' THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_DENIM",
COALESCE(SUM(CASE WHEN upper(CATEGORY) NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','DENIM') THEN METRIC ELSE 0 END),0) AS "GRP21_AMAZON_Y_OTHERS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP22_AMAZON_Y_WINTER_WEAR",
COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP22_AMAZON_Y_SHIRT",
COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP22_AMAZON_Y_BOTTOM_WEAR",
SUM(METRIC) AS "AMAZON_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--mp flipkart
create table new_snitch.DS_marketplace_FLIPKART_orders as (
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
    FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026
    WHERE channel = 'FLIPKART' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
	
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_SHIRTS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_TSHIRTS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_JEANS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_TROUSERS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_CARGO_PANTS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_OVERSHIRT",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_JACKETS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_SWEATERS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'DENIM' THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_DENIM",
COALESCE(SUM(CASE WHEN upper(CATEGORY) NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','DENIM') THEN METRIC ELSE 0 END),0) AS "GRP23_FLIPKART_Y_OTHERS",
COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP24_FLIPKART_Y_WINTER_WEAR",
COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP24_FLIPKART_Y_SHIRT",
COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP24_FLIPKART_Y_BOTTOM_WEAR",
SUM(METRIC) AS "FLIPKART_Y_ALL"
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--mp myntra orders
  create table new_snitch.DS_marketplace_MYNTRA_orders as (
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
      FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
      WHERE channel = 'MYNTRA' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
    
    COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_SHIRTS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_TSHIRTS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_JEANS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_TROUSERS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_CARGO_PANTS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_OVERSHIRT",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_JACKETS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_SWEATERS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'DENIM' THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_DENIM",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','DENIM') THEN METRIC ELSE 0 END),0) AS "GRP25_MYNTRA_Y_OTHERS",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP26_MYNTRA_Y_WINTER_WEAR",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP26_MYNTRA_Y_SHIRT",
  COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP26_MYNTRA_Y_BOTTOM_WEAR",
  SUM(METRIC) AS "MYNTRA_Y_ALL"
      
    FROM categorized
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
  );



-- mp nykaa 
create table new_snitch.DS_marketplace_NYKAA_orders as (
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
	    FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
	    WHERE channel = 'NYKAA' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
		
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_SHIRTS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'T-SHIRTS' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_TSHIRTS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JEANS' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_JEANS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'TROUSERS' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_TROUSERS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'CARGO PANTS' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_CARGO_PANTS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'OVERSHIRT' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_OVERSHIRT",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'JACKETS' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_JACKETS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'SWEATERS' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_SWEATERS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) = 'DENIM' THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_DENIM",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) NOT IN ('SHIRTS','T-SHIRTS','JEANS','TROUSERS','CARGO PANTS','OVERSHIRT','JACKETS','SWEATERS','DENIM') THEN METRIC ELSE 0 END),0) AS "GRP27_NYKAA_Y_OTHERS",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JACKETS','SWEATERS','OVERSHIRT') THEN METRIC ELSE 0 END),0) AS "GRP28_NYKAA_Y_WINTER_WEAR",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('SHIRTS','T-SHIRTS') THEN METRIC ELSE 0 END),0) AS "GRP28_NYKAA_Y_SHIRT",
	COALESCE(SUM(CASE WHEN upper(CATEGORY) IN ('JEANS','TROUSERS','CARGO PANTS') THEN METRIC ELSE 0 END),0) AS "GRP28_NYKAA_Y_BOTTOM_WEAR",
	SUM(METRIC) AS "NYKAA_Y_ALL"
	    
	  FROM categorized
	  GROUP BY "Date", "Geo"
	  ORDER BY "Date", "Geo"
	);

-- Discounts 
-- orders discount
create table new_snitch.DS_d2c_orders_discounts_pct as (
  WITH base AS (
    SELECT 
      order_date, category, customer_flag,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE state_mapping IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE state_mapping IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
    FROM snitch_orders.snitch_d2c_orders_jan2024_17apr2026
    WHERE order_date BETWEEN '2024-01-01' AND '2026-04-15'
    GROUP BY order_date, category, customer_flag
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category, customer_flag, APT_discount AS discount_metric, APT_mrp AS mrp_metric FROM base
    UNION ALL SELECT order_date, 'Maha',        category, customer_flag, Maha_discount,        Maha_mrp        FROM base
    UNION ALL SELECT order_date, 'Karnataka',   category, customer_flag, Karnataka_discount,   Karnataka_mrp   FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',  category, customer_flag, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',  category, customer_flag, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
    UNION ALL SELECT order_date, 'Gujarat',     category, customer_flag, Gujarat_discount,     Gujarat_mrp     FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category, customer_flag, West_Bengal_discount, West_Bengal_mrp FROM base
    UNION ALL SELECT order_date, 'Rajasthan',   category, customer_flag, Rajasthan_discount,   Rajasthan_mrp   FROM base
    UNION ALL SELECT order_date, 'Kerala',      category, customer_flag, Kerala_discount,      Kerala_mrp      FROM base
    UNION ALL SELECT order_date, 'MP',          category, customer_flag, MP_discount,          MP_mrp          FROM base
    UNION ALL SELECT order_date, 'Odisha',      category, customer_flag, Odisha_discount,      Odisha_mrp      FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',    category, customer_flag, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
    UNION ALL SELECT order_date, 'NE',          category, customer_flag, NE_discount,          NE_mrp          FROM base
    UNION ALL SELECT order_date, 'BiharJ',      category, customer_flag, BiharJ_discount,      BiharJ_mrp      FROM base
  )
  SELECT
    "Date",
    "Geo",

    -- New customer discount percentages by category
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 'Shirts') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 'Shirts'), 0), 0) AS "GRP42_d2c_nmd_shirts_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 't-shirts') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 't-shirts'), 0), 0) AS "GRP42_d2c_nmd_tshirts_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 'jeans') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 'jeans'), 0), 0) AS "GRP42_d2c_nmd_jeans_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 'Trousers') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 'Trousers'), 0), 0) AS "GRP42_d2c_nmd_trousers_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 'cargo pants') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 'cargo pants'), 0), 0) AS "GRP42_d2c_nmd_cargo_pants_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 'overshirt') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 'overshirt'), 0), 0) AS "GRP42_d2c_nmd_overshirt_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 'jackets') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 'jackets'), 0), 0) AS "GRP42_d2c_nmd_jackets_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category = 'sweaters') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category = 'sweaters'), 0), 0) AS "GRP42_d2c_nmd_sweaters_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category NOT IN ('shirts','t-shirts','jeans','Trousers','cargo pants','overshirt','jackets','sweaters')), 0), 0) AS "GRP42_d2c_nmd_others_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category IN ('jackets','sweaters','overshirt')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP42_d2c_nmd_winter_wear_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category IN ('shirts','t-shirts')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category IN ('shirts','t-shirts')), 0), 0) AS "GRP42_d2c_nmd_shirt_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new' AND category IN ('jeans','trousers','cargo pants')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP42_d2c_nmd_bottom_wear_new_discount_pct",

COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'Shirts') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'Shirts'), 0), 0) AS "GRP42_d2c_nmd_shirts_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 't-shirts') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 't-shirts'), 0), 0) AS "GRP42_d2c_nmd_tshirts_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'jeans') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'jeans'), 0), 0) AS "GRP42_d2c_nmd_jeans_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'Trousers') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'Trousers'), 0), 0) AS "GRP42_d2c_nmd_trousers_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'cargo pants') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'cargo pants'), 0), 0) AS "GRP42_d2c_nmd_cargo_pants_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'overshirt') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'overshirt'), 0), 0) AS "GRP42_d2c_nmd_overshirt_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'jackets') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'jackets'), 0), 0) AS "GRP42_d2c_nmd_jackets_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'sweaters') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category = 'sweaters'), 0), 0) AS "GRP42_d2c_nmd_sweaters_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters')), 0), 0) AS "GRP42_d2c_nmd_others_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category IN ('jackets','sweaters','overshirt')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP42_d2c_nmd_winter_wear_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category IN ('shirts','t-shirts')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category IN ('shirts','t-shirts')), 0), 0) AS "GRP42_d2c_nmd_shirt_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat' AND category IN ('jeans','trousers','cargo pants')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP42_d2c_nmd_bottom_wear_repeat_discount_pct",

COALESCE(SUM(discount_metric) FILTER (WHERE category = 'Shirts') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'Shirts'), 0), 0) AS "GRP42_d2c_nmd_shirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS "GRP42_d2c_nmd_tshirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS "GRP42_d2c_nmd_jeans_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS "GRP42_d2c_nmd_trousers_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS "GRP42_d2c_nmd_cargo_pants_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS "GRP42_d2c_nmd_overshirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS "GRP42_d2c_nmd_jackets_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS "GRP42_d2c_nmd_sweaters_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters')), 0), 0) AS "GRP42_d2c_nmd_others_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP42_d2c_nmd_winter_wear_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS "GRP42_d2c_nmd_shirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP42_d2c_nmd_bottom_wear_discount_pct",

COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'new') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'new'), 0), 0) AS "GRP42_d2c_nmd_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_flag = 'repeat') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_flag = 'repeat'), 0), 0) AS "GRP42_d2c_nmd_repeat_discount_pct",

COALESCE(SUM(discount_metric) * 100.0 /
NULLIF(SUM(mrp_metric), 0), 0) AS "GRP42_d2c_nmd_all_discount_pct"

  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--stores discount
create table new_snitch.DS_stores_orders_discounts_pct as (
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
     FROM snitch_orders.snitch_stores_orders_jan2024_17apr2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'shirts'), 0), 0) AS "GRP29_STORES_NMD_shirts_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 't-shirts'), 0), 0) AS "GRP29_STORES_NMD_tshirts_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'jeans'), 0), 0) AS "GRP29_STORES_NMD_jeans_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'trousers'), 0), 0) AS "GRP29_STORES_NMD_trousers_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'cargo pants'), 0), 0) AS "GRP29_STORES_NMD_cargo_pants_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'overshirt'), 0), 0) AS "GRP29_STORES_NMD_overshirt_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'jackets'), 0), 0) AS "GRP29_STORES_NMD_jackets_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'sweaters'), 0), 0) AS "GRP29_STORES_NMD_sweaters_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category = 'perfumes') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category = 'perfumes'), 0), 0) AS "GRP29_STORES_NMD_perfumes_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS "GRP29_STORES_NMD_others_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP29_STORES_NMD_winter_wear_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('shirts','t-shirts')), 0), 0) AS "GRP29_STORES_NMD_shirt_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP29_STORES_NMD_bottom_wear_new_discount_pct",

-- repeat
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'shirts'), 0), 0) AS "GRP29_STORES_NMD_shirts_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 't-shirts'), 0), 0) AS "GRP29_STORES_NMD_tshirts_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jeans'), 0), 0) AS "GRP29_STORES_NMD_jeans_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'trousers'), 0), 0) AS "GRP29_STORES_NMD_trousers_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'cargo pants'), 0), 0) AS "GRP29_STORES_NMD_cargo_pants_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'overshirt'), 0), 0) AS "GRP29_STORES_NMD_overshirt_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'jackets'), 0), 0) AS "GRP29_STORES_NMD_jackets_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'sweaters'), 0), 0) AS "GRP29_STORES_NMD_sweaters_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'perfumes') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category = 'perfumes'), 0), 0) AS "GRP29_STORES_NMD_perfumes_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS "GRP29_STORES_NMD_others_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP29_STORES_NMD_winter_wear_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('shirts','t-shirts')), 0), 0) AS "GRP29_STORES_NMD_shirt_repeat_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat' AND category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP29_STORES_NMD_bottom_wear_repeat_discount_pct",

-- overall
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS "GRP29_STORES_NMD_shirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS "GRP29_STORES_NMD_tshirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS "GRP29_STORES_NMD_jeans_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS "GRP29_STORES_NMD_trousers_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS "GRP29_STORES_NMD_cargo_pants_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS "GRP29_STORES_NMD_overshirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS "GRP29_STORES_NMD_jackets_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS "GRP29_STORES_NMD_sweaters_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'perfumes') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'perfumes'), 0), 0) AS "GRP29_STORES_NMD_perfumes_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes')), 0), 0) AS "GRP29_STORES_NMD_others_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP29_STORES_NMD_winter_wear_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS "GRP29_STORES_NMD_shirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP29_STORES_NMD_bottom_wear_discount_pct",

COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'new') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'new'), 0), 0) AS "GRP29_STORES_NMD_new_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE customer_type = 'repeat') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE customer_type = 'repeat'), 0), 0) AS "GRP29_STORES_NMD_repeat_discount_pct",

COALESCE(SUM(discount_metric) * 100.0 / 
NULLIF(SUM(mrp_metric), 0), 0) AS "GRP29_STORES_NMD_all_discount_pct"
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--mp ajio discount
create table new_snitch.DS_marketplace_ajio_orders_discount_pct as (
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
     FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
    WHERE channel = 'AJIO' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS "GRP30_AJIO_NMD_shirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS "GRP30_AJIO_NMD_tshirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS "GRP30_AJIO_NMD_jeans_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS "GRP30_AJIO_NMD_trousers_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS "GRP30_AJIO_NMD_cargo_pants_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS "GRP30_AJIO_NMD_overshirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS "GRP30_AJIO_NMD_jackets_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS "GRP30_AJIO_NMD_sweaters_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS "GRP30_AJIO_NMD_denim_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS "GRP30_AJIO_NMD_others_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP30_AJIO_NMD_winter_wear_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS "GRP30_AJIO_NMD_shirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP30_AJIO_NMD_bottom_wear_discount_pct",

COALESCE(SUM(discount_metric) * 100.0 / 
NULLIF(SUM(mrp_metric), 0), 0) AS "GRP30_AJIO_NMD_all_discount_pct"	
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

-- amazon discount
create table new_snitch.DS_marketplace_amazon_orders_discount_pct as (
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
     FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
    WHERE channel = 'AMAZON' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS "GRP31_AMAZON_NMD_shirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS "GRP31_AMAZON_NMD_tshirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS "GRP31_AMAZON_NMD_jeans_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS "GRP31_AMAZON_NMD_trousers_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS "GRP31_AMAZON_NMD_cargo_pants_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS "GRP31_AMAZON_NMD_overshirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS "GRP31_AMAZON_NMD_jackets_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS "GRP31_AMAZON_NMD_sweaters_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS "GRP31_AMAZON_NMD_denim_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS "GRP31_AMAZON_NMD_others_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP31_AMAZON_NMD_winter_wear_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS "GRP31_AMAZON_NMD_shirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP31_AMAZON_NMD_bottom_wear_discount_pct",

COALESCE(SUM(discount_metric) * 100.0 / 
NULLIF(SUM(mrp_metric), 0), 0) AS "GRP31_AMAZON_NMD_all_discount_pct"
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

-- flipkart doscount
create table new_snitch.DS_marketplace_FLIPKART_orders_discount_pct as (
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
     FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
    WHERE channel = 'FLIPKART' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS "GRP32_FLIPKART_NMD_shirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS "GRP32_FLIPKART_NMD_tshirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS "GRP32_FLIPKART_NMD_jeans_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS "GRP32_FLIPKART_NMD_trousers_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS "GRP32_FLIPKART_NMD_cargo_pants_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS "GRP32_FLIPKART_NMD_overshirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS "GRP32_FLIPKART_NMD_jackets_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS "GRP32_FLIPKART_NMD_sweaters_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS "GRP32_FLIPKART_NMD_denim_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS "GRP32_FLIPKART_NMD_others_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP32_FLIPKART_NMD_winter_wear_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS "GRP32_FLIPKART_NMD_shirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP32_FLIPKART_NMD_bottom_wear_discount_pct",

COALESCE(SUM(discount_metric) * 100.0 / 
NULLIF(SUM(mrp_metric), 0), 0) AS "GRP32_FLIPKART_NMD_all_discount_pct"
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

-- myntra discount
 create table new_snitch.DS_marketplace_MYNTRA_orders_discount_pct as (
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
    FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
    WHERE channel = 'MYNTRA' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS "GRP33_MYNTRA_NMD_shirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS "GRP33_MYNTRA_NMD_tshirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS "GRP33_MYNTRA_NMD_jeans_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS "GRP33_MYNTRA_NMD_trousers_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS "GRP33_MYNTRA_NMD_cargo_pants_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS "GRP33_MYNTRA_NMD_overshirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS "GRP33_MYNTRA_NMD_jackets_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS "GRP33_MYNTRA_NMD_sweaters_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS "GRP33_MYNTRA_NMD_denim_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS "GRP33_MYNTRA_NMD_others_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP33_MYNTRA_NMD_winter_wear_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS "GRP33_MYNTRA_NMD_shirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP33_MYNTRA_NMD_bottom_wear_discount_pct",

COALESCE(SUM(discount_metric) * 100.0 / 
NULLIF(SUM(mrp_metric), 0), 0) AS "GRP33_MYNTRA_NMD_all_discount_pct"	
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

-- nykaa discount 
create table new_snitch.DS_marketplace_NYKAA_orders_discount_pct as (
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
     FROM snitch_orders.snitch_marketplace_orders_jan2024_17apr2026 
    WHERE channel = 'NYKAA' and order_date BETWEEN '2024-01-01' AND '2026-04-15' 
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
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'shirts'), 0), 0) AS "GRP34_NYKAA_NMD_shirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 't-shirts') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 't-shirts'), 0), 0) AS "GRP34_NYKAA_NMD_tshirts_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jeans') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jeans'), 0), 0) AS "GRP34_NYKAA_NMD_jeans_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'trousers') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'trousers'), 0), 0) AS "GRP34_NYKAA_NMD_trousers_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'cargo pants') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'cargo pants'), 0), 0) AS "GRP34_NYKAA_NMD_cargo_pants_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'overshirt') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'overshirt'), 0), 0) AS "GRP34_NYKAA_NMD_overshirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'jackets') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'jackets'), 0), 0) AS "GRP34_NYKAA_NMD_jackets_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'sweaters') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'sweaters'), 0), 0) AS "GRP34_NYKAA_NMD_sweaters_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category = 'denim') * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category = 'denim'), 0), 0) AS "GRP34_NYKAA_NMD_denim_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','denim')), 0), 0) AS "GRP34_NYKAA_NMD_others_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jackets','sweaters','overshirt')), 0), 0) AS "GRP34_NYKAA_NMD_winter_wear_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('shirts','t-shirts')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('shirts','t-shirts')), 0), 0) AS "GRP34_NYKAA_NMD_shirt_discount_pct",
COALESCE(SUM(discount_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')) * 100.0 / 
NULLIF(SUM(mrp_metric) FILTER (WHERE category IN ('jeans','trousers','cargo pants')), 0), 0) AS "GRP34_NYKAA_NMD_bottom_wear_discount_pct",

COALESCE(SUM(discount_metric) * 100.0 / 
NULLIF(SUM(mrp_metric), 0), 0) AS "GRP34_NYKAA_NMD_all_discount_pct"
    
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

-- Other Spends
create table new_snitch.DS_myntra_spends as (
  select campaign_date as "Date",sum(myntra_spends) as "MYNTRA_MD_ALL_NOGEO"
  from snitch_other_ads.snitch_marketplace_marketing_jan2024_22apr2026
  where campaign_date between '2024-01-01' and '2026-04-15'
  group by campaign_date
);

create table new_snitch.DS_amazon_spends as (
  select campaign_date as "Date",sum(amazon_spends) as "AMAZON_MD_ALL_NOGEO"
  from snitch_other_ads.snitch_marketplace_marketing_jan2024_22apr2026
  where campaign_date between '2024-01-01' and '2026-04-15'
  group by campaign_date
);


create table new_snitch.DS_flipkart_spends as (
  select campaign_date as "Date",sum(flipkart) as "FLIPKART_MD_ALL_NOGEO"
  from snitch_other_ads.snitch_marketplace_marketing_jan2024_22apr2026
  where campaign_date between '2024-01-01' and '2026-04-15'
  group by campaign_date
);


create table new_snitch.DS_sms_spends as (
  select campaign_date as "Date",sum(sms_spend) as "SMS_MD_ALL_NOGEO"
  from snitch_other_ads.snitch_other_spends_jan2024_17apr2026
  where campaign_date between '2024-01-01' and '2026-04-15'
  group by campaign_date
);


create table new_snitch.DS_wp_spends as (
  select campaign_date as "Date",sum(wp_spend) as "WP_MD_ALL_NOGEO"
  from snitch_other_ads.snitch_other_spends_jan2024_17apr2026
  where campaign_date between '2024-01-01' and '2026-04-15'
  group by campaign_date
);


create table new_snitch.DS_affiliate_spends as (
  select campaign_date as "Date",sum(affiliate_spend) as "AFFILIATE_MD_ALL_NOGEO"
  from snitch_other_ads.snitch_other_spends_jan2024_17apr2026
  where campaign_date between '2024-01-01' and '2026-04-15'
  group by campaign_date
);

-- Stores and Footfall
create table new_snitch.ds_stores_B4_before_jul as (
with stores as (
	SELECT distinct store FROM snitch_orders.snitch_stores_orders_jan2024_17apr2026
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
    FROM snitch_orders.snitch_stores_orders_jan2024_17apr2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-04-15' and store in (select store from stores)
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
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'shirts' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_shirts_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_tshirts_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'jeans' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_jeans_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'trousers' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_trousers_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_cargo_pants_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_overshirt_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'jackets' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_jackets_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_sweaters_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category = 'perfumes' THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_perfumes_new",
COALESCE(SUM(CASE WHEN customer_type = 'new' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS "GRP35_STORES_B4_JULY_Y_others_new",

COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS "GRP36_STORES_B4_JULY_Y_winter_wear_new",
COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS "GRP36_STORES_B4_JULY_Y_shirt_new",
COALESCE(SUM(CASE WHEN customer_type='new' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS "GRP36_STORES_B4_JULY_Y_bottom_wear_new",

COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'shirts' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_shirts_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 't-shirts' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_tshirts_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'jeans' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_jeans_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'trousers' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_trousers_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'cargo pants' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_cargo_pants_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'overshirt' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_overshirt_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'jackets' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_jackets_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'sweaters' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_sweaters_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category = 'perfumes' THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_perfumes_repeat",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' AND category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS "GRP37_STORES_B4_JULY_Y_others_repeat",

COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS "GRP38_STORES_B4_JULY_Y_winter_wear_repeat",
COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS "GRP38_STORES_B4_JULY_Y_shirt_repeat",
COALESCE(SUM(CASE WHEN customer_type='repeat' AND category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS "GRP38_STORES_B4_JULY_Y_bottom_wear_repeat",

COALESCE(SUM(CASE WHEN category = 'shirts' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_shirts",
COALESCE(SUM(CASE WHEN category = 't-shirts' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_tshirts",
COALESCE(SUM(CASE WHEN category = 'jeans' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_jeans",
COALESCE(SUM(CASE WHEN category = 'trousers' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_trousers",
COALESCE(SUM(CASE WHEN category = 'cargo pants' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_cargo_pants",
COALESCE(SUM(CASE WHEN category = 'overshirt' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_overshirt",
COALESCE(SUM(CASE WHEN category = 'jackets' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_jackets",
COALESCE(SUM(CASE WHEN category = 'sweaters' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_sweaters",
COALESCE(SUM(CASE WHEN category = 'perfumes' THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_perfumes",
COALESCE(SUM(CASE WHEN category NOT IN ('shirts','t-shirts','jeans','trousers','cargo pants','overshirt','jackets','sweaters','perfumes') THEN metric ELSE 0 END),0) AS "GRP39_STORES_B4_JULY_Y_others",

COALESCE(SUM(CASE WHEN category IN ('jackets','sweaters','overshirt') THEN metric ELSE 0 END),0) AS "GRP40_STORES_B4_JULY_Y_winter_wear",
COALESCE(SUM(CASE WHEN category IN ('shirts','t-shirts') THEN metric ELSE 0 END),0) AS "GRP40_STORES_B4_JULY_Y_shirt",
COALESCE(SUM(CASE WHEN category IN ('jeans','trousers','cargo pants') THEN metric ELSE 0 END),0) AS "GRP40_STORES_B4_JULY_Y_bottom_wear",

COALESCE(SUM(CASE WHEN customer_type = 'new' THEN metric ELSE 0 END),0) AS "GRP41_STORES_B4_JULY_Y_new",
COALESCE(SUM(CASE WHEN customer_type = 'repeat' THEN metric ELSE 0 END),0) AS "GRP41_STORES_B4_JULY_Y_repeat",

SUM(metric) AS "STORES_B4_JULY_Y_ALL"
    
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--stores before july
create table new_snitch.ds_stores_footfall_b4 as (
with stores as (
	SELECT distinct store FROM snitch_orders.snitch_stores_orders_jan2024_17apr2026
	where order_Date <= '2025-06-30'
),base as (
	select order_date,
	COALESCE(SUM(footfall) FILTER (WHERE temp = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Chandigarh', 'Punjab state','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
	  from snitch_orders.snitch_stores_footfall_jul2025_17apr2026
	  where order_date between '2024-01-01' and '2026-04-15' and store in (select store from stores )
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
  select "Date","Geo",sum(metric) as "STORES_FOOTFALL_B4_JULY_X_ALL"
  from unpivoted
  group by "Date","Geo"
  order by "Date","Geo"
);
-- count stores 
create table new_snitch.DS_count_stores as (
  WITH base AS (
    SELECT 
      order_date,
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
    FROM snitch_orders.snitch_stores_orders_jan2024_17apr2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-04-15' 
    GROUP BY order_date
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',  Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',  Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',  Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',  Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal',  West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan',  Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',  Kerala FROM base
    UNION ALL SELECT order_date, 'MP',  MP FROM base
    UNION ALL SELECT order_date, 'Odisha',  Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',  PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE',  NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',  BiharJ FROM base
 )
  SELECT 
    "Date",
    "Geo",
	
	SUM(metric) AS "STORES_X_COUNT_ALL"
    
  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table new_snitch.ds_stores_footfall as (
with base as (
	select order_date,
	COALESCE(SUM(footfall) FILTER (WHERE temp = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Chandigarh', 'Punjab state','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(footfall) FILTER (WHERE temp = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(footfall) FILTER (WHERE temp IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
	  from snitch_orders.snitch_stores_footfall_jul2025_17apr2026
	  where order_date between '2024-01-01' and '2026-04-15'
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
  select "Date","Geo",sum(metric) as "STORES_FOOTFALL_X_ALL"
  from unpivoted
  group by "Date","Geo"
  order by "Date","Geo"
);



