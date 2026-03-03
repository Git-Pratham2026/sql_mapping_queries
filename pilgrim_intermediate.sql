SELECT * FROM pilgrim_fb_ads.pilgrim_fb_ads_jan2024_dec2025
LIMIT 100


create table DS_fb_campaign as (
  WITH base AS (
    SELECT 
      campaign_date,ad_name,region,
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
    FROM pilgrim_fb_ads.pilgrim_fb_ads_jan2024_dec2025
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-31'
    GROUP BY campaign_date, ad_name, region
  )
  ,unpivoted AS (
    SELECT ad_name,campaign_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Maha', Maha FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT ad_name,campaign_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT ad_name,campaign_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT ad_name,campaign_date, 'MP', MP FROM base
    UNION ALL SELECT ad_name,campaign_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT ad_name,campaign_date, 'NE', NE FROM base
    UNION ALL SELECT ad_name,campaign_date, 'BiharJ', BiharJ FROM base
  )
 , categorized as (
     select 
	 "Date",
    "Geo",
	
	CASE
        -- Hair Care
        WHEN ad_name ILIKE '%hrcr%' 
          OR ad_name ILIKE '%hair care%' 
          OR ad_name ILIKE '%hair growth serum%' 
        THEN 'hair care'

        -- Skin Care
        WHEN ad_name ILIKE '%skcr%' 
          OR ad_name ILIKE '%skin care%' 
        THEN 'skin care'

        -- Makeup
        WHEN ad_name ILIKE '%makeup%' 
          OR ad_name ILIKE '%lips%' 
          OR ad_name ILIKE '%mkup%' 
          OR ad_name ILIKE '%serum foundation%' 
        THEN 'makeup'

        -- Fragrance
        WHEN ad_name ILIKE '%fragrance%' 
          OR ad_name ILIKE '%edp%' 
          OR ad_name ILIKE '%body mist%' 
        THEN 'fragrance'

        -- Rest Unmapped
        ELSE 'others'
    END AS product_category,
metric
from unpivoted
 )
  SELECT 
    "Date",
    "Geo",
	 COALESCE(SUM(CASE WHEN product_category = 'skin care' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_PRODUCT_SKIN_CARE",
	COALESCE(SUM(CASE WHEN product_category = 'hair care' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_PRODUCT_HAIR_CARE",
	COALESCE(SUM(CASE WHEN product_category = 'makeup' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_PRODUCT_MAKEUP",
	COALESCE(SUM(CASE WHEN product_category = 'fragrance' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_PRODUCT_FRAGRANCE",
	COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_PRODUCT_OTHERS",
	COALESCE(SUM(metric), 0) AS "META_MD_ALL" 
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

 CREATE table DS_google AS (
  WITH geo_data AS (
    SELECT 
      campaign_date,
      campaign_type,
      campaign,
      spend,
      geo_region as geo 
    FROM pilgrim_gads.pilgrim_gads_jan2024_dec2025
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-31'
  ),
  base AS (
    SELECT 
      campaign_date,
      campaign, campaign_type,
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
    GROUP BY campaign_date, campaign, campaign_type
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign, campaign_type, APT AS metric FROM base
    UNION ALL SELECT campaign_date, 'Maha', campaign, campaign_type, Maha FROM base
    UNION ALL SELECT campaign_date, 'Karnataka', campaign, campaign_type, Karnataka FROM base
    UNION ALL SELECT campaign_date, 'Delhi_UP_H', campaign, campaign_type, Delhi_UP_H FROM base
    UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign, campaign_type, Tamil_Nadu FROM base
    UNION ALL SELECT campaign_date, 'Gujarat', campaign, campaign_type, Gujarat FROM base
    UNION ALL SELECT campaign_date, 'West_Bengal', campaign, campaign_type, West_Bengal FROM base
    UNION ALL SELECT campaign_date, 'PB_HP_JK', campaign, campaign_type, PB_HP_JK FROM base
    UNION ALL SELECT campaign_date, 'Rajasthan', campaign, campaign_type, Rajasthan FROM base
    UNION ALL SELECT campaign_date, 'Kerala', campaign, campaign_type, Kerala FROM base
    UNION ALL SELECT campaign_date, 'MP', campaign, campaign_type, MP FROM base
    UNION ALL SELECT campaign_date, 'Odisha', campaign, campaign_type, Odisha FROM base
    UNION ALL SELECT campaign_date, 'NE', campaign, campaign_type, NE FROM base
    UNION ALL SELECT campaign_date, 'BiharJ', campaign, campaign_type, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN campaign_type = 'Shopping' then 'SHOPPING'
        WHEN campaign_type = 'Search' then 'SEARCH'
        WHEN campaign_type = 'Performance Max' then 'PERFORMANCE_MAX'
        WHEN campaign_type = 'Demand Gen' then 'DEMAND_GEN'
      END AS campaign_group,
      CASE
        -- Hair Care
        WHEN campaign ILIKE '%hrcr%' 
          OR campaign ILIKE '%hair care%' 
          OR campaign ILIKE '%masks & conditioners%' 
          OR campaign ILIKE '%hair growth serum%' 
        THEN 'Hair Care'

        -- Skin Care
        WHEN campaign ILIKE '%skcr%' 
          OR campaign ILIKE '%skin care%' 
        THEN 'Skin Care'

        -- Makeup
        WHEN campaign ILIKE '%makeup%' 
          OR campaign ILIKE '%lips%' 
          OR campaign ILIKE '%mkup%' 
        THEN 'Makeup'

        -- Fragrance
        WHEN campaign ILIKE '%fragrance%' 
          OR campaign ILIKE '%edp%' 
          OR campaign ILIKE '%body mist%' 
        THEN 'Fragrance'

        -- Rest Unmapped
        ELSE 'Others'
    END AS product_category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
 --  COALESCE(SUM(CASE WHEN product_category = 'skin care' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_PRODUCT_SKIN_CARE",
	-- COALESCE(SUM(CASE WHEN product_category = 'hair care' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_PRODUCT_HAIR_CARE",
	-- COALESCE(SUM(CASE WHEN product_category = 'makeup' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_PRODUCT_MAKEUP",
	-- COALESCE(SUM(CASE WHEN product_category = 'fragrance' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_PRODUCT_FRAGRANCE",
	-- COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_PRODUCT_OTHERS",
	COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_CMP_TYPE_SHOPPING",
COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_CMP_TYPE_SEARCH",
COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_CMP_TYPE_PERF_MAX",
COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_CMP_TYPE_DEMAND_GEN",
COALESCE(SUM(metric), 0) AS "GOOGLE_MD_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);













-- category
COALESCE(SUM(CASE WHEN main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_SKIN_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_HAIR_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_MAKEUP",
COALESCE(SUM(CASE WHEN main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_FRAGRANCE",

-- new
COALESCE(SUM(CASE WHEN new_repeat_tag = 1 THEN metric ELSE 0 END),0) AS "GRP5_D2C_Y_NEW",
COALESCE(SUM(CASE WHEN new_repeat_tag = 0 THEN metric ELSE 0 END),0) AS "GRP5_D2C_Y_REPEAT",

-- gender
COALESCE(SUM(CASE WHEN gender_category = 'male' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_MALE",
COALESCE(SUM(CASE WHEN gender_category = 'female' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_FEMALE",
COALESCE(SUM(CASE WHEN gender_category = 'others' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_OTHERS",


-- catxgender
COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_SKIN_CARE_MALE",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_HAIR_CARE_MALE",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_MAKEUP_MALE",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_FRAGRANCE_MALE",

COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_SKIN_CARE_FEMALE",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_HAIR_CARE_FEMALE",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_MAKEUP_FEMALE",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_FRAGRANCE_FEMALE",

COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_SKIN_CARE_OTHERS",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_HAIR_CARE_OTHERS",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_MAKEUP_OTHERS",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_FRAGRANCE_OTHERS",


-- catxNew
COALESCE(SUM(CASE WHEN new_repeat_tag = 1  AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_SKIN_CARE_NEW",
COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_HAIR_CARE_NEW",
COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_MAKEUP_NEW",
COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_FRAGRANCE_NEW",

COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_SKIN_CARE_REPEAT",
COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_HAIR_CARE_REPEAT",
COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_MAKEUP_REPEAT",
COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_FRAGRANCE_REPEAT",

-- catxgenderxnew

-- MALE REPEAT
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_MALE_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_MALE_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_MALE_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_MALE_REPEAT",

-- MALE NEW
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_MALE_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_MALE_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_MALE_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_MALE_NEW",

-- FEMALE REPEAT
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_FEMALE_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_FEMALE_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_FEMALE_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_FEMALE_REPEAT",

-- FEMALE NEW
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_FEMALE_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_FEMALE_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_FEMALE_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_FEMALE_NEW",

-- OTHERS REPEAT
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_OTHERS_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_OTHERS_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_OTHERS_REPEAT",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_OTHERS_REPEAT",

-- OTHERS NEW
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_OTHERS_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_OTHERS_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_OTHERS_NEW",
COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_OTHERS_NEW",



COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND gender_category = 'male' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_MALE_NEW",
COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND gender_category = 'male' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_MALE_REPEAT",

COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND gender_category = 'female' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_FEMALE_NEW",
COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND gender_category = 'female' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_FEMALE_REPEAT",

COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND gender_category = 'others' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_OTHERS_NEW",
COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND gender_category = 'others' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_OTHERS_REPEAT",

COALESCE(SUM(metric), 0) AS "D2C_MD_ALL" 

create table DS_d2c as (
  WITH base AS (
    SELECT 
      order_date::date as order_date, main_category,gender,new_repeat_tag,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(item_quantity) FILTER (WHERE shipping_province IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM pilgrim_orders.pilgrim_d2c_orders_jan2024_9feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' and is_cancelled = 0 AND is_rto = 0 AND main_category != 'Others' and item_gross_revenue != 0 
    GROUP BY order_date::date, main_category,gender,new_repeat_tag
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", main_category,gender,new_repeat_tag, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', main_category,gender,new_repeat_tag, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', main_category,gender,new_repeat_tag, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', main_category,gender,new_repeat_tag, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', main_category,gender,new_repeat_tag, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', main_category,gender,new_repeat_tag, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', main_category,gender,new_repeat_tag, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', main_category,gender,new_repeat_tag, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', main_category,gender,new_repeat_tag, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', main_category,gender,new_repeat_tag, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', main_category,gender,new_repeat_tag, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', main_category,gender,new_repeat_tag, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', main_category,gender,new_repeat_tag, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', main_category,gender,new_repeat_tag, BiharJ FROM base
 ),
 categorized as(
select
	"Date",
	"Geo",
	CASE 
		WHEN gender = 'male' then 'male'
		WHEN GENDER = 'female' then 'female'
		ELSE 'others'
	END AS gender_category,
	new_repeat_tag,
	main_category,
	metric
	from unpivoted
 )
  SELECT 
    "Date",
    "Geo",
	-- category
	COALESCE(SUM(CASE WHEN main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_SKIN_CARE",
	COALESCE(SUM(CASE WHEN main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_HAIR_CARE",
	COALESCE(SUM(CASE WHEN main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_MAKEUP",
	COALESCE(SUM(CASE WHEN main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP4_D2C_Y_FRAGRANCE",
	
	-- new
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1 THEN metric ELSE 0 END),0) AS "GRP5_D2C_Y_NEW",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 THEN metric ELSE 0 END),0) AS "GRP5_D2C_Y_REPEAT",
	
	-- gender
	COALESCE(SUM(CASE WHEN gender_category = 'male' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_MALE",
	COALESCE(SUM(CASE WHEN gender_category = 'female' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_FEMALE",
	COALESCE(SUM(CASE WHEN gender_category = 'others' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_OTHERS",
	
	
	-- catxgender
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_SKIN_CARE_MALE",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_HAIR_CARE_MALE",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_MAKEUP_MALE",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_FRAGRANCE_MALE",
	
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_SKIN_CARE_FEMALE",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_HAIR_CARE_FEMALE",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_MAKEUP_FEMALE",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_FRAGRANCE_FEMALE",
	
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_SKIN_CARE_OTHERS",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_HAIR_CARE_OTHERS",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_MAKEUP_OTHERS",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_FRAGRANCE_OTHERS",
	
	
	-- catxNew
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1  AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_SKIN_CARE_NEW",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_HAIR_CARE_NEW",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_MAKEUP_NEW",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_FRAGRANCE_NEW",
	
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_SKIN_CARE_REPEAT",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_HAIR_CARE_REPEAT",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_MAKEUP_REPEAT",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP8_D2C_Y_FRAGRANCE_REPEAT",
	
	-- catxgenderxnew
	
	-- MALE REPEAT
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_MALE_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_MALE_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_MALE_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_MALE_REPEAT",
	
	-- MALE NEW
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_MALE_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_MALE_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_MALE_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'male' AND new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_MALE_NEW",
	
	-- FEMALE REPEAT
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_FEMALE_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_FEMALE_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_FEMALE_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_FEMALE_REPEAT",
	
	-- FEMALE NEW
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_FEMALE_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_FEMALE_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_FEMALE_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'female' AND new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_FEMALE_NEW",
	
	-- OTHERS REPEAT
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_OTHERS_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_OTHERS_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_OTHERS_REPEAT",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 0 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_OTHERS_REPEAT",
	
	-- OTHERS NEW
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_SKIN_CARE_OTHERS_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_HAIR_CARE_OTHERS_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_MAKEUP_OTHERS_NEW",
	COALESCE(SUM(CASE WHEN gender_category = 'others' AND new_repeat_tag = 1 AND main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP9_D2C_Y_FRAGRANCE_OTHERS_NEW",
	
	
	
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND gender_category = 'male' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_MALE_NEW",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND gender_category = 'male' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_MALE_REPEAT",
	
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND gender_category = 'female' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_FEMALE_NEW",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND gender_category = 'female' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_FEMALE_REPEAT",
	
	COALESCE(SUM(CASE WHEN new_repeat_tag = 1 AND gender_category = 'others' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_OTHERS_NEW",
	COALESCE(SUM(CASE WHEN new_repeat_tag = 0 AND gender_category = 'others' THEN metric ELSE 0 END),0) AS "GRP10_D2C_Y_OTHERS_REPEAT",
	
	COALESCE(SUM(metric), 0) AS "D2C_Y_ALL"

  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_d2c_discount as (
  WITH base AS (
    SELECT 
      order_date::date as order_date, main_category,gender,new_repeat_tag,
     COALESCE(SUM(discount) FILTER (WHERE shipping_province = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount) FILTER (WHERE shipping_province IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE shipping_province IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM pilgrim_orders.pilgrim_d2c_orders_jan2024_9feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' and is_cancelled = 0 AND is_rto = 0 AND main_category != 'Others' and item_gross_revenue != 0 
    GROUP BY order_date::date, main_category,gender,new_repeat_tag
  )
  ,unpivoted AS (
     select order_date AS "Date",  'APT' AS "Geo",main_category,gender,new_repeat_tag,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        main_category,gender,new_repeat_tag, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   main_category,gender,new_repeat_tag, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  main_category,gender,new_repeat_tag, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  main_category,gender,new_repeat_tag, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     main_category,gender,new_repeat_tag, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', main_category,gender,new_repeat_tag, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  main_category,gender,new_repeat_tag, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     main_category,gender,new_repeat_tag, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         main_category,gender,new_repeat_tag, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     main_category,gender,new_repeat_tag, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   main_category,gender,new_repeat_tag, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         main_category,gender,new_repeat_tag, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     main_category,gender,new_repeat_tag, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
 categorized as(
select
	"Date",
	"Geo",
	CASE 
		WHEN gender = 'male' then 'male'
		WHEN GENDER = 'female' then 'female'
		ELSE 'others'
	END AS gender_category,
	new_repeat_tag,
	main_category,
	mrp_metric,
	discount_metric
	from unpivoted
 )
  SELECT 
    "Date",
    "Geo",
/* ===================== GRP4 : CATEGORY ===================== */

COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Skin Care'),0),0) AS "grp11_D2C_Y_SKIN_CARE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Hair Care'),0),0) AS "grp11_D2C_Y_HAIR_CARE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Makeup'),0),0) AS "grp11_D2C_Y_MAKEUP_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Fragrance'),0),0) AS "grp11_D2C_Y_FRAGRANCE_DISCOUNT_PCT",


/* ===================== GRP5 : NEW / REPEAT ===================== */

COALESCE(SUM(discount_metric) FILTER (WHERE new_repeat_tag = 1) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE new_repeat_tag = 1),0),0) AS "grp11_D2C_Y_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE new_repeat_tag = 0) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE new_repeat_tag = 0),0),0) AS "grp11_D2C_Y_REPEAT_DISCOUNT_PCT",


/* ===================== GRP6 : GENDER ===================== */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'male') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'male'),0),0) AS "grp11_D2C_Y_MALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'female') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'female'),0),0) AS "grp11_D2C_Y_FEMALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'others') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'others'),0),0) AS "grp11_D2C_Y_OTHERS_DISCOUNT_PCT",


/* ===================== GRP7 : CATEGORY × NEW/REPEAT ===================== */

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Skin Care' AND new_repeat_tag=1)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Skin Care' AND new_repeat_tag=1),0),0) AS "grp11_D2C_Y_SKIN_CARE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Skin Care' AND new_repeat_tag=0)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Skin Care' AND new_repeat_tag=0),0),0) AS "grp11_D2C_Y_SKIN_CARE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Hair Care' AND new_repeat_tag=1)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Hair Care' AND new_repeat_tag=1),0),0) AS "grp11_D2C_Y_HAIR_CARE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Hair Care' AND new_repeat_tag=0)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Hair Care' AND new_repeat_tag=0),0),0) AS "grp11_D2C_Y_HAIR_CARE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Makeup' AND new_repeat_tag=1)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Makeup' AND new_repeat_tag=1),0),0) AS "grp11_D2C_Y_MAKEUP_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Makeup' AND new_repeat_tag=0)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Makeup' AND new_repeat_tag=0),0),0) AS "grp11_D2C_Y_MAKEUP_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Fragrance' AND new_repeat_tag=1)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Fragrance' AND new_repeat_tag=1),0),0) AS "grp11_D2C_Y_FRAGRANCE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE main_category='Fragrance' AND new_repeat_tag=0)*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE main_category='Fragrance' AND new_repeat_tag=0),0),0) AS "grp11_D2C_Y_FRAGRANCE_REPEAT_DISCOUNT_PCT",


/* ===================== GRP10 : GENDER × cat ===================== */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Skin Care'),0),0) AS "GRP11_D2C_Y_SKIN_CARE_MALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Hair Care'),0),0) AS "GRP11_D2C_Y_HAIR_CARE_MALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Makeup'),0),0) AS "GRP11_D2C_Y_MAKEUP_MALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'male' AND main_category = 'Fragrance'),0),0) AS "GRP11_D2C_Y_FRAGRANCE_MALE_DISCOUNT_PCT",


COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Skin Care'),0),0) AS "GRP11_D2C_Y_SKIN_CARE_FEMALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Hair Care'),0),0) AS "GRP11_D2C_Y_HAIR_CARE_FEMALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Makeup'),0),0) AS "GRP11_D2C_Y_MAKEUP_FEMALE_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'female' AND main_category = 'Fragrance'),0),0) AS "GRP11_D2C_Y_FRAGRANCE_FEMALE_DISCOUNT_PCT",


COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Skin Care'),0),0) AS "GRP11_D2C_Y_SKIN_CARE_OTHERS_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Hair Care'),0),0) AS "GRP11_D2C_Y_HAIR_CARE_OTHERS_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Makeup'),0),0) AS "GRP11_D2C_Y_MAKEUP_OTHERS_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category = 'others' AND main_category = 'Fragrance'),0),0) AS "GRP11_D2C_Y_FRAGRANCE_OTHERS_DISCOUNT_PCT",

/* ===================== GRP9 : CATEGORY × GENDER × NEW ===================== */

/* MALE REPEAT */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Skin Care'),0),0) AS "grp11_D2C_Y_SKIN_CARE_MALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Hair Care'),0),0) AS "grp11_D2C_Y_HAIR_CARE_MALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Makeup'),0),0) AS "grp11_D2C_Y_MAKEUP_MALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0 AND main_category='Fragrance'),0),0) AS "grp11_D2C_Y_FRAGRANCE_MALE_REPEAT_DISCOUNT_PCT",


/* MALE NEW */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Skin Care'),0),0) AS "grp11_D2C_Y_SKIN_CARE_MALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Hair Care'),0),0) AS "grp11_D2C_Y_HAIR_CARE_MALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Makeup'),0),0) AS "grp11_D2C_Y_MAKEUP_MALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1 AND main_category='Fragrance'),0),0) AS "grp11_D2C_Y_FRAGRANCE_MALE_NEW_DISCOUNT_PCT",


/* FEMALE REPEAT */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Skin Care'),0),0) AS "grp11_D2C_Y_SKIN_CARE_FEMALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Hair Care'),0),0) AS "grp11_D2C_Y_HAIR_CARE_FEMALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Makeup'),0),0) AS "grp11_D2C_Y_MAKEUP_FEMALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0 AND main_category='Fragrance'),0),0) AS "grp11_D2C_Y_FRAGRANCE_FEMALE_REPEAT_DISCOUNT_PCT",


/* FEMALE NEW */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Skin Care'),0),0) AS "grp11_D2C_Y_SKIN_CARE_FEMALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Hair Care'),0),0) AS "grp11_D2C_Y_HAIR_CARE_FEMALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Makeup'),0),0) AS "grp11_D2C_Y_MAKEUP_FEMALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1 AND main_category='Fragrance'),0),0) AS "grp11_D2C_Y_FRAGRANCE_FEMALE_NEW_DISCOUNT_PCT",


/* OTHERS REPEAT */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Skin Care'),0),0) AS "grp11_D2C_Y_SKIN_CARE_OTHERS_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Hair Care'),0),0) AS "grp11_D2C_Y_HAIR_CARE_OTHERS_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Makeup'),0),0) AS "grp11_D2C_Y_MAKEUP_OTHERS_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0 AND main_category='Fragrance'),0),0) AS "grp11_D2C_Y_FRAGRANCE_OTHERS_REPEAT_DISCOUNT_PCT",


/* OTHERS NEW */

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Skin Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Skin Care'),0),0) AS "grp11_D2C_Y_SKIN_CARE_OTHERS_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Hair Care') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Hair Care'),0),0) AS "grp11_D2C_Y_HAIR_CARE_OTHERS_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Makeup') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Makeup'),0),0) AS "grp11_D2C_Y_MAKEUP_OTHERS_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Fragrance') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1 AND main_category='Fragrance'),0),0) AS "grp11_D2C_Y_FRAGRANCE_OTHERS_NEW_DISCOUNT_PCT",



COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1) * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=1),0),0) AS "grp11_D2C_Y_MALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0) * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='male' AND new_repeat_tag=0),0),0) AS "grp11_D2C_Y_MALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1) * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=1),0),0) AS "grp11_D2C_Y_FEMALE_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0) * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='female' AND new_repeat_tag=0),0),0) AS "grp11_D2C_Y_FEMALE_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1) * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=1),0),0) AS "grp11_D2C_Y_OTHERS_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0) * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE gender_category='others' AND new_repeat_tag=0),0),0) AS "grp11_D2C_Y_OTHERS_REPEAT_DISCOUNT_PCT",

-- TOTAL (optional keep raw total)
COALESCE(SUM(discount_metric) * 100.0 / NULLIF(SUM(mrp_metric),0),0) AS "grp11_D2C_Y_ALL_DISCOUNT_PCT"

  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);