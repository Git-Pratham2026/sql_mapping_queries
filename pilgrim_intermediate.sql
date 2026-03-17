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
      campaign_name,
      spend,
      state as geo 
    FROM pilgrim_gads.pilgrim_gads_jan2024_dec2025_new1
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-31'
  ),
  base AS (
    SELECT 
      campaign_date,
      campaign_name, campaign_type,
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
    GROUP BY campaign_date, campaign_name,campaign_type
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
        WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
        WHEN campaign_type = 'SEARCH' then 'SEARCH'
        WHEN campaign_type = 'VIDEO' then 'VIDEO'
        WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
        WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
        WHEN campaign_type = 'MULTI_CHANNEL' then 'MULTI_CHANNEL'
		else 'OTHERS'
      END AS campaign_group,
    --   CASE
    --     -- Hair Care
    --     WHEN campaign ILIKE '%hrcr%' 
    --       OR campaign ILIKE '%hair care%' 
    --       OR campaign ILIKE '%masks & conditioners%' 
    --       OR campaign ILIKE '%hair growth serum%' 
    --     THEN 'Hair Care'

    --     -- Skin Care
    --     WHEN campaign ILIKE '%skcr%' 
    --       OR campaign ILIKE '%skin care%' 
    --     THEN 'Skin Care'

    --     -- Makeup
    --     WHEN campaign ILIKE '%makeup%' 
    --       OR campaign ILIKE '%lips%' 
    --       OR campaign ILIKE '%mkup%' 
    --     THEN 'Makeup'

    --     -- Fragrance
    --     WHEN campaign ILIKE '%fragrance%' 
    --       OR campaign ILIKE '%edp%' 
    --       OR campaign ILIKE '%body mist%' 
    --     THEN 'Fragrance'

    --     -- Rest Unmapped
    --     ELSE 'Others'
    -- END AS product_category,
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
	COALESCE(SUM(CASE WHEN campaign_group = 'MULTI_CHANNEL' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_CMP_TYPE_MULTI_CHANNEL",
	COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_CMP_TYPE_VIDEO",
	COALESCE(SUM(CASE WHEN campaign_group = 'OTHERS' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_CMP_TYPE_OTHERS",
	COALESCE(SUM(metric), 0) AS "GOOGLE_MD_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


 CREATE table DS_google AS (
  WITH geo_data AS (
    SELECT 
      campaign_date,
      spend,
      state as geo 
    FROM pilgrim_gads.pilgrim_gads_jan2024_dec2025_new
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-31'
  ),
  base AS (
    SELECT 
      campaign_date,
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
    GROUP BY campaign_date
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'APT' AS "Geo",   APT AS metric FROM base
    UNION ALL SELECT campaign_date, 'Maha',   Maha FROM base
    UNION ALL SELECT campaign_date, 'Karnataka',   Karnataka FROM base
    UNION ALL SELECT campaign_date, 'Delhi_UP_H',   Delhi_UP_H FROM base
    UNION ALL SELECT campaign_date, 'Tamil_Nadu',   Tamil_Nadu FROM base
    UNION ALL SELECT campaign_date, 'Gujarat',   Gujarat FROM base
    UNION ALL SELECT campaign_date, 'West_Bengal',   West_Bengal FROM base
    UNION ALL SELECT campaign_date, 'PB_HP_JK',   PB_HP_JK FROM base
    UNION ALL SELECT campaign_date, 'Rajasthan',   Rajasthan FROM base
    UNION ALL SELECT campaign_date, 'Kerala',   Kerala FROM base
    UNION ALL SELECT campaign_date, 'MP',   MP FROM base
    UNION ALL SELECT campaign_date, 'Odisha',   Odisha FROM base
    UNION ALL SELECT campaign_date, 'NE',   NE FROM base
    UNION ALL SELECT campaign_date, 'BiharJ',   BiharJ FROM base
  )SELECT 
    "Date",
    "Geo",
	COALESCE(SUM(metric), 0) AS "GOOGLE_MD_ALL"
  FROM unpivoted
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


  create table DS_flipkart as (
  WITH base AS (
    SELECT 
      clean_date as order_date, main_category,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(item_quantity::double precision) FILTER (WHERE customer_billing_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM pilgrim_orders.pilgrim_flipkart_orders 
    WHERE clean_date BETWEEN '2024-01-01' AND '2026-01-31' and event_type = 'Sale' AND clean_date is not null AND main_category is not null 
    GROUP BY clean_date, main_category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", main_category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', main_category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', main_category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', main_category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', main_category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', main_category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', main_category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', main_category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', main_category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', main_category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', main_category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', main_category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', main_category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', main_category, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 COALESCE(SUM(CASE WHEN main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP12_FLIPKART_Y_SKIN_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP12_FLIPKART_Y_HAIR_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP12_FLIPKART_Y_MAKEUP",
COALESCE(SUM(CASE WHEN main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP12_FLIPKART_Y_FRAGRANCE",
COALESCE(SUM(CASE WHEN main_category = 'Others' THEN metric ELSE 0 END),0) AS "GRP12_FLIPKART_Y_OTHERS",
COALESCE(SUM(CASE WHEN main_category IS NULL OR main_category NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others') THEN metric ELSE 0 END),0) AS "GRP12_FLIPKART_Y_UNMAPPED",
COALESCE(SUM(metric), 0) AS "FLIPKART_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_AMAZON as (
  WITH base AS (
    SELECT 
      order_date::date as order_date, main_category,
     COALESCE(SUM(quantity) FILTER (WHERE ship_from_state = 'KARNATAKA'), 0) AS Karnataka,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('DELHI','UTTARAKHAND','UTTAR PRADESH','HARYANA')), 0) AS Delhi_UP_H,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('TAMIL NADU','PUDUCHERRY')), 0) AS Tamil_Nadu,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('GUJARAT','DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state = 'WEST BENGAL'), 0) AS West_Bengal,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state = 'RAJASTHAN'), 0) AS Rajasthan,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state = 'KERALA'), 0) AS Kerala,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state = 'ODISHA'), 0) AS Odisha,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('HIMACHAL PRADESH','CHANDIGARH','PUNJAB','JAMMU AND KASHMIR','JAMMU & KASHMIR')), 0) AS PB_HP_JK,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('GOA','MAHARASHTRA')), 0) AS Maha,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('TELANGANA','ANDHRA PRADESH')), 0) AS APT,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('BIHAR','JHARKHAND')), 0) AS BiharJ,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('CHHATTISGARH','MADHYA PRADESH')), 0) AS MP,
	COALESCE(SUM(quantity) FILTER (WHERE ship_from_state IN ('ASSAM','MEGHALAYA','TRIPURA','ARUNACHAL PRADESH','MANIPUR','SIKKIM','NAGALAND','MIZORAM')), 0) AS NE
FROM pilgrim_orders.pilgrim_AMAZON_orders 
    WHERE order_date::date BETWEEN '2024-01-01' AND '2026-01-31' and transaction_type = 'Shipment' AND order_date::date is not null AND main_category is not null 
    GROUP BY order_date::date, main_category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", main_category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', main_category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', main_category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', main_category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', main_category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', main_category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', main_category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', main_category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', main_category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', main_category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', main_category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', main_category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', main_category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', main_category, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 COALESCE(SUM(CASE WHEN main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_Y_SKIN_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_Y_HAIR_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_Y_MAKEUP",
COALESCE(SUM(CASE WHEN main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_Y_FRAGRANCE",
COALESCE(SUM(CASE WHEN main_category = 'Others' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_Y_OTHERS",
-- COALESCE(SUM(CASE WHEN main_category IS NULL OR main_category NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others') THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_Y_UNMAPPED",
COALESCE(SUM(metric), 0) AS "AMAZON_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table ds_nykaa as (
 select 
 ORDER_dATE AS "Date" ,
 COALESCE(SUM(TOTAL_QTY) FILTER (WHERE main_category_MAP = 'Skin Care'),0)  AS "GRP14_NYKAA_Y_SKIN_CARE_NOGEO",
COALESCE(SUM(TOTAL_QTY) FILTER (WHERE main_category_MAP = 'Hair Care'),0)  AS "GRP14_NYKAA_Y_HAIR_CARE_NOGEO",
COALESCE(SUM(TOTAL_QTY) FILTER (WHERE main_category_MAP = 'Makeup'),0)  AS "GRP14_NYKAA_Y_MAKEUP_NOGEO",
COALESCE(SUM(TOTAL_QTY) FILTER (WHERE main_category_MAP = 'Fragrance'),0)  AS "GRP14_NYKAA_Y_FRAGRANCE_NOGEO",
COALESCE(SUM(TOTAL_QTY) FILTER (WHERE main_category_MAP = 'Others'),0)  AS "GRP14_NYKAA_Y_OTHERS_NOGEO",
-- SUM(TOTAL_QTY) FILTER (WHERE main_category_MAP IS NULL OR main_category_MAP NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others')  AS "GRP14_NYKAA_Y_UNMAPPED_NOGEO",
COALESCE(SUM(TOTAL_QTY),0) AS "NYKAA_Y_NOGEO_ALL"
from pilgrim_orders.pilgrim_nykaa_orders
WHERE ORDER_dATE BETWEEN '2024-01-01' AND '2026-01-31' and main_category_MAP is not null AND MRP::INTEGER !=0
 GROUP BY "Date"
  ORDER BY "Date"
)


create table DS_BLINKIT as (
  WITH base AS (
    SELECT 
      order_date as order_date, main_category,
     COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) = 'KARNATAKA'), 0) AS Karnataka,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('DELHI','UTTARAKHAND','UTTAR PRADESH','HARYANA')), 0) AS Delhi_UP_H,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('TAMIL NADU','PUDUCHERRY')), 0) AS Tamil_Nadu,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('GUJARAT','DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) = 'WEST BENGAL'), 0) AS West_Bengal,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) = 'RAJASTHAN'), 0) AS Rajasthan,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) = 'KERALA'), 0) AS Kerala,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) = 'ODISHA'), 0) AS Odisha,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('HIMACHAL PRADESH','CHANDIGARH','PUNJAB','JAMMU AND KASHMIR','JAMMU & KASHMIR')), 0) AS PB_HP_JK,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('GOA','MAHARASHTRA')), 0) AS Maha,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('TELANGANA','ANDHRA PRADESH')), 0) AS APT,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('BIHAR','JHARKHAND')), 0) AS BiharJ,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('CHHATTISGARH','MADHYA PRADESH')), 0) AS MP,
	COALESCE(SUM(qty_sold) FILTER (WHERE trim(upper(state)) IN ('ASSAM','MEGHALAYA','TRIPURA','ARUNACHAL PRADESH','MANIPUR','SIKKIM','NAGALAND','MIZORAM')), 0) AS NE
FROM pilgrim_orders.pilgrim_blinkit__orders 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' and main_category is not null 
    GROUP BY order_date, main_category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", main_category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', main_category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', main_category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', main_category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', main_category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', main_category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', main_category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', main_category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', main_category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', main_category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', main_category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', main_category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', main_category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', main_category, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 COALESCE(SUM(CASE WHEN main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP15_BLINKIT_Y_SKIN_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP15_BLINKIT_Y_HAIR_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP15_BLINKIT_Y_MAKEUP",
COALESCE(SUM(CASE WHEN main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP15_BLINKIT_Y_FRAGRANCE",
-- COALESCE(SUM(CASE WHEN main_category = 'Others' THEN metric ELSE 0 END),0) AS "GRP15_BLINKIT_Y_OTHERS",
-- COALESCE(SUM(CASE WHEN main_category IS NULL OR main_category NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others') THEN metric ELSE 0 END),0) AS "GRP15_BLINKIT_Y_UNMAPPED",
COALESCE(SUM(metric), 0) AS "BLINKIT_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_ZEPTO as (
  WITH base AS (
    SELECT 
      order_date as order_date, main_category,
     COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) = 'KARNATAKA'), 0) AS Karnataka,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('DELHI','UTTARAKHAND','UTTAR PRADESH','HARYANA')), 0) AS Delhi_UP_H,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('TAMIL NADU','PUDUCHERRY')), 0) AS Tamil_Nadu,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('GUJARAT','DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) = 'WEST BENGAL'), 0) AS West_Bengal,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) = 'RAJASTHAN'), 0) AS Rajasthan,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) = 'KERALA'), 0) AS Kerala,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) = 'ODISHA'), 0) AS Odisha,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('HIMACHAL PRADESH','CHANDIGARH','PUNJAB','JAMMU AND KASHMIR','JAMMU & KASHMIR')), 0) AS PB_HP_JK,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('GOA','MAHARASHTRA')), 0) AS Maha,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('TELANGANA','ANDHRA PRADESH')), 0) AS APT,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('BIHAR','JHARKHAND')), 0) AS BiharJ,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('CHHATTISGARH','MADHYA PRADESH')), 0) AS MP,
	COALESCE(SUM(QUANTITY) FILTER (WHERE trim(upper(state)) IN ('ASSAM','MEGHALAYA','TRIPURA','ARUNACHAL PRADESH','MANIPUR','SIKKIM','NAGALAND','MIZORAM')), 0) AS NE
FROM pilgrim_orders.pilgrim_ZEPTO_orders 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, main_category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", main_category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', main_category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', main_category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', main_category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', main_category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', main_category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', main_category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', main_category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', main_category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', main_category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', main_category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', main_category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', main_category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', main_category, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 COALESCE(SUM(CASE WHEN main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP16_ZEPTO_Y_SKIN_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP16_ZEPTO_Y_HAIR_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP16_ZEPTO_Y_MAKEUP",
COALESCE(SUM(CASE WHEN main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP16_ZEPTO_Y_FRAGRANCE",
COALESCE(SUM(CASE WHEN main_category = 'Others' THEN metric ELSE 0 END),0) AS "GRP16_ZEPTO_Y_OTHERS",
COALESCE(SUM(CASE WHEN main_category IS NULL OR main_category NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others') THEN metric ELSE 0 END),0) AS "GRP16_ZEPTO_Y_UNMAPPED",
COALESCE(SUM(metric), 0) AS "ZEPTO_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_INSTAMART as (
  WITH base AS (
    SELECT 
      order_date as order_date, main_category,
     COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) = 'KARNATAKA'), 0) AS Karnataka,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('DELHI','UTTARAKHAND','UTTAR PRADESH','HARYANA')), 0) AS Delhi_UP_H,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('TAMIL NADU','PUDUCHERRY')), 0) AS Tamil_Nadu,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('GUJARAT','DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) = 'WEST BENGAL'), 0) AS West_Bengal,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) = 'RAJASTHAN'), 0) AS Rajasthan,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) = 'KERALA'), 0) AS Kerala,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) = 'ODISHA'), 0) AS Odisha,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('HIMACHAL PRADESH','CHANDIGARH','PUNJAB','JAMMU AND KASHMIR','JAMMU & KASHMIR')), 0) AS PB_HP_JK,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('GOA','MAHARASHTRA')), 0) AS Maha,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('TELANGANA','ANDHRA PRADESH')), 0) AS APT,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('BIHAR','JHARKHAND')), 0) AS BiharJ,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('CHHATTISGARH','MADHYA PRADESH')), 0) AS MP,
	COALESCE(SUM(TOTAL_QUANTITY) FILTER (WHERE trim(upper(state)) IN ('ASSAM','MEGHALAYA','TRIPURA','ARUNACHAL PRADESH','MANIPUR','SIKKIM','NAGALAND','MIZORAM')), 0) AS NE
FROM pilgrim_orders.pilgrim_instamart_orders_jan2024_15feb2026 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, main_category
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", main_category, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', main_category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', main_category, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', main_category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', main_category, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', main_category, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', main_category, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', main_category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', main_category, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', main_category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', main_category, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', main_category, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', main_category, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', main_category, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 COALESCE(SUM(CASE WHEN main_category = 'Skin Care' THEN metric ELSE 0 END),0) AS "GRP17_INSTAMART_Y_SKIN_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Hair Care' THEN metric ELSE 0 END),0) AS "GRP17_INSTAMART_Y_HAIR_CARE",
COALESCE(SUM(CASE WHEN main_category = 'Makeup' THEN metric ELSE 0 END),0) AS "GRP17_INSTAMART_Y_MAKEUP",
-- COALESCE(SUM(CASE WHEN main_category = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP17_INSTAMART_Y_FRAGRANCE",
-- COALESCE(SUM(CASE WHEN main_category = 'Others' THEN metric ELSE 0 END),0) AS "GRP17_INSTAMART_Y_OTHERS",
COALESCE(SUM(CASE WHEN main_category IS NULL OR main_category NOT IN ('Skin Care','Hair Care','Makeup') THEN metric ELSE 0 END),0) AS "GRP17_INSTAMART_Y_UNMAPPED",
COALESCE(SUM(metric), 0) AS "INSTAMART_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table ds_AJIO as (
 select 
 ORDER_dATE AS "Date" ,
 COALESCE(SUM(quantity) FILTER (WHERE MAIN_CATEGORY = 'Skin Care'),0)  AS "GRP18_AJIO_Y_SKIN_CARE_NOGEO",
COALESCE(SUM(quantity) FILTER (WHERE MAIN_CATEGORY = 'Hair Care'),0)  AS "GRP18_AJIO_Y_HAIR_CARE_NOGEO",
COALESCE(SUM(quantity) FILTER (WHERE MAIN_CATEGORY = 'Makeup'),0)  AS "GRP18_AJIO_Y_MAKEUP_NOGEO",
COALESCE(SUM(quantity) FILTER (WHERE MAIN_CATEGORY = 'Fragrance'),0)  AS "GRP18_AJIO_Y_FRAGRANCE_NOGEO",
COALESCE(SUM(quantity) FILTER (WHERE MAIN_CATEGORY = 'Others'),0)  AS "GRP18_AJIO_Y_OTHERS_NOGEO",
coalesce(SUM(quantity) FILTER (WHERE MAIN_CATEGORY IS NULL OR MAIN_CATEGORY NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others')),0)  AS "GRP18_AJIO_Y_UNMAPPED_NOGEO",
COALESCE(SUM(quantity),0) AS "AJIO_Y_NOGEO_ALL"
from pilgrim_orders.pilgrim_ajio_reliance_orders
WHERE ORDER_dATE BETWEEN '2024-01-01' AND '2026-01-31' and order_date is not null 
 GROUP BY "Date"
  ORDER BY "Date"
)

create table DS_flipkart_discount as (
  WITH base AS (
    SELECT 
      clean_date as order_date, main_category,
     COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(sum(abs(total_discount)) FILTER (WHERE customer_billing_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(price_before_discount) FILTER (WHERE customer_billing_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
      FROM pilgrim_orders.pilgrim_flipkart_orders 
    WHERE clean_date BETWEEN '2024-01-01' AND '2026-01-31' and event_type = 'Sale' AND clean_date is not null AND main_category is not null 
    GROUP BY clean_date, main_category
  )
  ,unpivoted AS (
    select order_date AS "Date",  'APT' AS "Geo",main_category,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        main_category, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   main_category, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  main_category, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  main_category, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     main_category, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', main_category, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  main_category, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     main_category, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         main_category, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     main_category, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   main_category, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         main_category, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     main_category, BiharJ_discount,      BiharJ_mrp      FROM base
 )
 select 
 "Date",
 "Geo",
 COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Skin Care') * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Skin Care'),0),0) AS "GRP20_FLIPKART_Y_SKIN_CARE_DISCOUNT_PCT",
COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Hair Care') * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Hair Care'),0),0) AS "GRP20_FLIPKART_Y_HAIR_CARE_DISCOUNT_PCT",
COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Makeup') * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Makeup'),0),0) AS "GRP20_FLIPKART_Y_MAKEUP_DISCOUNT_PCT",
COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Fragrance') * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Fragrance'),0),0) AS "GRP20_FLIPKART_Y_FRAGRANCE_DISCOUNT_PCT",
COALESCE(SUM(discount_metric) FILTER (WHERE main_category = 'Others') * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE main_category = 'Others'),0),0) AS "GRP20_FLIPKART_Y_OTHERS_DISCOUNT_PCT",
COALESCE(SUM(discount_metric) FILTER (WHERE main_category IS NULL OR main_category NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others')) * 100.0 / NULLIF(SUM(mrp_metric) FILTER (WHERE main_category IS NULL OR main_category NOT IN ('Skin Care','Hair Care','Makeup','Fragrance','Others')),0),0) AS "GRP20_FLIPKART_Y_UNMAPPED_DISCOUNT_PCT",
COALESCE(SUM(discount_metric) * 100.0 / NULLIF(SUM(mrp_metric),0),0) AS "FLIPKART_Y_ALL_DISCOUNT_PCT"from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table DS_FK_MINUTES as (
  WITH base AS (
    SELECT 
      order_date as order_date, product_title,
     COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) = 'KARNATAKA'), 0) AS Karnataka,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('DELHI','UTTARAKHAND','UTTAR PRADESH','HARYANA')), 0) AS Delhi_UP_H,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('TAMIL NADU','PUDUCHERRY')), 0) AS Tamil_Nadu,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('GUJARAT','DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) = 'WEST BENGAL'), 0) AS West_Bengal,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) = 'RAJASTHAN'), 0) AS Rajasthan,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) = 'KERALA'), 0) AS Kerala,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) = 'ODISHA'), 0) AS Odisha,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('HIMACHAL PRADESH','CHANDIGARH','PUNJAB','JAMMU AND KASHMIR','JAMMU & KASHMIR')), 0) AS PB_HP_JK,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('GOA','MAHARASHTRA')), 0) AS Maha,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('TELANGANA','ANDHRA PRADESH')), 0) AS APT,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('BIHAR','JHARKHAND')), 0) AS BiharJ,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('CHHATTISGARH','MADHYA PRADESH')), 0) AS MP,
	COALESCE(SUM(units) FILTER (WHERE trim(upper(state)) IN ('ASSAM','MEGHALAYA','TRIPURA','ARUNACHAL PRADESH','MANIPUR','SIKKIM','NAGALAND','MIZORAM')), 0) AS NE
FROM pilgrim_orders.pilgrim_fk_minutes_orders
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-31' 
    GROUP BY order_date, product_title
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', product_title, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', product_title, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
COALESCE(SUM(CASE WHEN (product_title ILIKE '%Hair%' OR product_title ILIKE '%shampo%' ) THEN metric ELSE 0 END),0) AS "GRP19_FK_MINUTES_Y_HAIR_CARE",
 COALESCE(SUM(CASE WHEN (product_title ILIKE '%skin%' or product_title ILIKE '%face%' or product_title ILIKE '%Niacinamide%') THEN metric ELSE 0 END),0) AS "GRP19_FK_MINUTES_Y_SKIN_CARE",
COALESCE(SUM(CASE WHEN (product_title ILIKE '%lip%' or product_title ILIKE '%foundation%') THEN metric ELSE 0 END),0) AS "GRP19_FK_MINUTES_Y_MAKEUP",
-- COALESCE(SUM(CASE WHEN product_title = 'Fragrance' THEN metric ELSE 0 END),0) AS "GRP19_FK_MINUTES_Y_FRAGRANCE",
-- COALESCE(SUM(CASE WHEN product_title = 'Others' THEN metric ELSE 0 END),0) AS "GRP19_FK_MINUTES_Y_OTHERS",
-- COALESCE(SUM(CASE WHEN product_title IS NULL OR product_title NOT IN ('Skin Care','Hair Care','Makeup') THEN metric ELSE 0 END),0) AS "GRP19_FK_MINUTES_Y_UNMAPPED",
COALESCE(SUM(metric), 0) AS "FK_MINUTES_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_NYKAA_discount as (
SELECT 
ORDER_DATE AS "Date",
COALESCE(SUM(DISCOUNT) FILTER (WHERE main_category_MAP = 'Skin Care'),0) / NULLIF(COALESCE(SUM(MRP) FILTER (WHERE main_category_MAP = 'Skin Care'),0),0) * 100 AS "GRP21_NYKAA_NMD_SKIN_CARE_DISCOUNT_PCT_NOGEO",
COALESCE(SUM(DISCOUNT) FILTER (WHERE main_category_MAP = 'Hair Care'),0) / NULLIF(COALESCE(SUM(MRP) FILTER (WHERE main_category_MAP = 'Hair Care'),0),0) * 100 AS "GRP21_NYKAA_NMD_HAIR_CARE_DISCOUNT_PCT_NOGEO",
COALESCE(SUM(DISCOUNT) FILTER (WHERE main_category_MAP = 'Makeup'),0) / NULLIF(COALESCE(SUM(MRP) FILTER (WHERE main_category_MAP = 'Makeup'),0),0) * 100 AS "GRP21_NYKAA_NMD_MAKEUP_DISCOUNT_PCT_NOGEO",
COALESCE(SUM(DISCOUNT) FILTER (WHERE main_category_MAP = 'Fragrance'),0) / NULLIF(COALESCE(SUM(MRP) FILTER (WHERE main_category_MAP = 'Fragrance'),0),0) * 100 AS "GRP21_NYKAA_NMD_FRAGRANCE_DISCOUNT_PCT_NOGEO",
COALESCE(SUM(DISCOUNT) FILTER (WHERE main_category_MAP = 'Others'),0) / NULLIF(COALESCE(SUM(MRP) FILTER (WHERE main_category_MAP = 'Others'),0),0) * 100 AS "GRP21_NYKAA_NMD_OTHERS_DISCOUNT_PCT_NOGEO",
COALESCE(SUM(DISCOUNT),0) / NULLIF(COALESCE(SUM(MRP),0),0) * 100 AS "NYKAA_NMD_DISCOUNT_PCT_NOGEO_ALL"
FROM pilgrim_orders.pilgrim_nykaa_orders
WHERE ORDER_DATE BETWEEN '2024-01-01' AND '2026-01-31' 
AND main_category_MAP IS NOT NULL 
AND MRP::INTEGER != 0
GROUP BY "Date"
ORDER BY "Date"
);

