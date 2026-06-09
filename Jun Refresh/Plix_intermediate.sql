-- Google Channel
create table ds_google_e as(
WITH geo_data AS (
    SELECT 
      campaign_date,
      campaign_type,
      campaign_name,
      spend,
      COALESCE(geo_state, geo_region) AS geo
    FROM plix_gads.plix_gads_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-02-25'
  ),
  base AS (
    SELECT 
      campaign_date,
      campaign_name, campaign_type,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Karnataka','Karnataka Urban')), 0) AS Karnataka,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Uttarakhand','Uttarakhand Urban','Uttar Pradesh','Uttar Pradesh Urban','Delhi','Haryana','Haryana Urban')), 0) AS Delhi_UP_H,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Chandigarh','Chandigarh Urban','Punjab','Punjab Urban','Jammu and Kashmir','Jammu and Kashmir Urban','Himachal Pradesh','Himachal Pradesh Urban')), 0) AS PB_HP_JK,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Tamil Nadu','Tamil Nadu Urban','Puducherry','Puducherry Urban')), 0) AS Tamil_Nadu,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Gujarat','Gujarat Urban','Dadra and Nagar Haveli and Daman and Diu')), 0) AS Gujarat,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('West Bengal','West Bengal Urban')), 0) AS West_Bengal,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Rajasthan','Rajasthan Urban')), 0) AS Rajasthan,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Kerala','Kerala Urban')), 0) AS Kerala,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Odisha','Odisha Urban')), 0) AS Odisha,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Goa','Goa Urban','Maharashtra','Maharashtra Urban')), 0) AS Maha,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Telangana','Telangana Urban','Andhra Pradesh','Andhra Pradesh Urban')), 0) AS APT,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Bihar','Bihar Urban','Jharkhand','Jharkhand Urban')), 0) AS BiharJ,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Chhattisgarh','Chhattisgarh Urban','Madhya Pradesh','Madhya Pradesh Urban')), 0) AS MP,
      COALESCE(SUM(spend) FILTER (WHERE geo IN ('Assam','Assam Urban','Meghalaya','Meghalaya Urban','Tripura','Tripura Urban','Arunachal Pradesh','Manipur','Manipur Urban','Nagaland','Nagaland Urban','Sikkim','Sikkim Urban','Mizoram','Mizoram Urban')), 0) AS NE
    FROM geo_data
    GROUP BY campaign_date, campaign_name, campaign_type
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_name, campaign_type, APT AS metric FROM base
    UNION ALL SELECT campaign_date, 'Maha', campaign_name, campaign_type, Maha FROM base
    UNION ALL SELECT campaign_date, 'Karnataka', campaign_name, campaign_type, Karnataka FROM base
    UNION ALL SELECT campaign_date, 'Delhi_UP_H', campaign_name, campaign_type, Delhi_UP_H FROM base
    UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_name, campaign_type, Tamil_Nadu FROM base
    UNION ALL SELECT campaign_date, 'Gujarat', campaign_name, campaign_type, Gujarat FROM base
    UNION ALL SELECT campaign_date, 'West_Bengal', campaign_name, campaign_type, West_Bengal FROM base
    UNION ALL SELECT campaign_date, 'PB_HP_JK', campaign_name, campaign_type, PB_HP_JK FROM base
    UNION ALL SELECT campaign_date, 'Rajasthan', campaign_name, campaign_type, Rajasthan FROM base
    UNION ALL SELECT campaign_date, 'Kerala', campaign_name, campaign_type, Kerala FROM base
    UNION ALL SELECT campaign_date, 'MP', campaign_name, campaign_type, MP FROM base
    UNION ALL SELECT campaign_date, 'Odisha', campaign_name, campaign_type, Odisha FROM base
    UNION ALL SELECT campaign_date, 'NE', campaign_name, campaign_type, NE FROM base
    UNION ALL SELECT campaign_date, 'BiharJ', campaign_name, campaign_type, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
        WHEN campaign_type = 'SEARCH' then 'SEARCH'
        WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
        WHEN campaign_type = 'VIDEO' then 'VIDEO'
        ELSE 'other'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_PERF_MAX",
    COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_SEARCH",
    COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_DEMAND_GEN",
    COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_VIDEO",
    COALESCE(SUM(metric), 0) AS "GOOGLE_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
)

-- Meta 
create table ds_meta_e as (
WITH base AS (
    SELECT 
      campaign_date,
      ad_name,objective,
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
    FROM plix_fb_ads.plix_fb_dims_measures_2024_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-02-25'
    GROUP BY campaign_date, ad_name, objective
  )
  ,unpivoted AS (
    SELECT objective,campaign_date AS "Date", 'APT' AS "Geo", ad_name, APT AS metric FROM base
    UNION ALL SELECT objective,campaign_date, 'Maha', ad_name, Maha FROM base
    UNION ALL SELECT objective,campaign_date, 'Karnataka', ad_name, Karnataka FROM base
    UNION ALL SELECT objective,campaign_date, 'Delhi_UP_H', ad_name, Delhi_UP_H FROM base
    UNION ALL SELECT objective,campaign_date, 'Tamil_Nadu', ad_name, Tamil_Nadu FROM base
    UNION ALL SELECT objective,campaign_date, 'Gujarat', ad_name, Gujarat FROM base
    UNION ALL SELECT objective,campaign_date, 'West_Bengal', ad_name, West_Bengal FROM base
    UNION ALL SELECT objective,campaign_date, 'PB_HP_JK', ad_name, PB_HP_JK FROM base
    UNION ALL SELECT objective,campaign_date, 'Rajasthan', ad_name, Rajasthan FROM base
    UNION ALL SELECT objective,campaign_date, 'Kerala', ad_name, Kerala FROM base
    UNION ALL SELECT objective,campaign_date, 'MP', ad_name, MP FROM base
    UNION ALL SELECT objective,campaign_date, 'Odisha', ad_name, Odisha FROM base
    UNION ALL SELECT objective,campaign_date, 'NE', ad_name, NE FROM base
    UNION ALL SELECT objective,campaign_date, 'BiharJ', ad_name, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
    CASE 
      when ad_name ilike '%byob%' then 'byob'
	    when ad_name ilike '%rosemary%' then 'rosemary'
	    when ad_name ilike '%acv%' then 'acv'
	    when ad_name ilike '%pineapple%' then 'pineapple'
	    when ad_name ilike '%jamun%'or ad_name ilike '%active%' then 'jamun'
	    when ad_name ilike '%pomegranate%' then 'pomegranate'
	    when ad_name ilike '%glutathione%' or ad_name ilike '%gluta%' then 'glutathione'
	    when ad_name ilike '%weightloss%' then 'weightloss'
	    when ad_name ilike '%jamun%' or ad_name ilike '%acnemark%' then 'jamun_acne'
	    when ad_name ilike '%guava%' then 'guava'
	    when ad_name ilike '%hibiscus%' then 'hibiscus'
	    when ad_name ilike '%neem%' then 'neem'
	    when ad_name ilike '%watermelon%' then 'watermelon'
	    when ad_name ilike '%peache%' then 'peache_lemon'
	    when ad_name ilike '%other%' then 'others'
	    when ad_name ilike '%brand%' then 'brand'
	    else 'other_unmapped'
    END AS ad_category,
    objective,
      metric
    FROM unpivoted
  )
   SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN ad_category = 'byob' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN ad_category = 'rosemary' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN ad_category = 'acv' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN ad_category = 'pineapple' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN ad_category = 'jamun' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN ad_category = 'pomegranate' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_POMEGRANATE",
    COALESCE(SUM(CASE WHEN ad_category = 'glutathione' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN ad_category = 'weightloss' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_WEIGHTLOSS",
    COALESCE(SUM(CASE WHEN ad_category = 'jamun_acne' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_JAMUN_ACNEMARK",
    COALESCE(SUM(CASE WHEN ad_category = 'guava' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN ad_category = 'hibiscus' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_HIBISCUS",
    COALESCE(SUM(CASE WHEN ad_category = 'neem' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN ad_category = 'watermelon' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN ad_category = 'peache_lemon' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN ad_category = 'others' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN ad_category = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN ad_category = 'brand' THEN metric ELSE 0 END), 0) AS "GRP2_META_PRODUCT_BRAND",
    COALESCE(SUM(metric), 0) AS "META_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"

)

-- d2c 
create table ds_d2c_e as(
WITH base AS (
    SELECT 
      order_date, sub_category, New_repeat,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) = 'karnataka'), 0) AS karnataka,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('delhi','uttarakhand','uttar pradesh','haryana')), 0) AS  delhi_up_h,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('tamil nadu','puducherry')), 0) AS tamil_nadu,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('gujarat','dadra and nagar haveli')), 0) AS gujarat,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) = 'west bengal'), 0) AS west_bengal,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) = 'rajasthan'), 0) AS rajasthan,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) = 'kerala'), 0) AS kerala,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) = 'odisha'), 0) AS odisha,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('himachal pradesh','chandigarh','punjab','jammu & kashmir','jammu and kashmir','ladakh')), 0) AS pb_hp_jk,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('goa','maharashtra')), 0) AS maha,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('telangana','andhra pradesh')), 0) AS apt,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('bihar','jharkhand')), 0) AS biharj,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('chhattisgarh','madhya pradesh')), 0) AS mp,
        COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('assam','meghalaya','tripura','arunachal pradesh','manipur','sikkim','nagaland','mizoram')), 0) AS ne
    FROM plix_orders.plix_d2c_orders_jan2024_25feb2025 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-02-25'
     and is_cancelled = 0 and gross_Sales > 0
    GROUP BY order_date, sub_category, New_repeat
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", sub_category, New_repeat, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', sub_category, New_repeat, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', sub_category, New_repeat, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', sub_category, New_repeat, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', sub_category, New_repeat, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', sub_category, New_repeat, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', sub_category, New_repeat, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', sub_category, New_repeat, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', sub_category, New_repeat, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', sub_category, New_repeat, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', sub_category, New_repeat, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', sub_category, New_repeat, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', sub_category, New_repeat, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', sub_category, New_repeat, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
    CASE 
      when sub_category ilike '%byob%' then 'byob'
	    when sub_category ilike '%rosemary%' then 'rosemary'
	    when sub_category ilike '%Apple Cider Vinegar%' or sub_category ilike '%acv%' then 'acv'
	    when sub_category ilike '%pineapple%' then 'pineapple'
	    when sub_category ilike '%jamun active%' then 'jamun'
	    when sub_category ilike '%pomegranate%' then 'pomegranate'
	    when sub_category ilike '%glutathione%' or sub_category ilike '%gluta%' then 'glutathione'
	    when sub_category ilike '%weight loss%' then 'weightloss'
	    when sub_category ilike '%jamun acne%' then 'jamun_acne'
	    when sub_category ilike '%guava%' then 'guava'
	    when sub_category ilike '%hibiscus%' then 'hibiscus'
	    when sub_category ilike '%neem%' then 'neem'
	    when sub_category ilike '%watermelon%' then 'watermelon'
	    when sub_category ilike '%peach%' then 'peache_lemon'
	    when sub_category ilike '%other%' then 'others'
	    else 'other_unmapped'
    END AS product_category,
    case
    	when New_repeat=1 then 'new'
    	when New_repeat=0 then 'repeat'
    end as nr,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN product_category = 'byob' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP3_D2C_Y_OTHER_UNMAPPED",
    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_BYOB_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_ROSEMARY_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and nr='new'THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_ACV_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_PINEAPPLE_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'jamun' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_JAMUN_ACTIVEACNE_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_POMEGRANATE_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_GLUTATHIONE_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and nr='new'THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_WEIGHT_LOSS_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_JAMUN_ACNEMARKS_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_GUAVA_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_HIBISCUS_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'neem' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_NEEM_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_WATERMELON_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_PEACHES_LEMON_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'others'and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_PRODUCT_OTHERS_NEW",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' and nr='new' THEN metric ELSE 0 END), 0) AS "GRP4_D2C_Y_OTHER_UNMAPPED_NEW",
    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_BYOB_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_ROSEMARY_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and nr='repeat'THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_ACV_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_PINEAPPLE_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'jamun' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_JAMUN_ACTIVEACNE_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_POMEGRANATE_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_GLUTATHIONE_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and nr='repeat'THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_WEIGHT_LOSS_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_JAMUN_ACNEMARKS_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_GUAVA_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_HIBISCUS_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'neem' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_NEEM_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_WATERMELON_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_PEACHES_LEMON_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'others'and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_PRODUCT_OTHERS_REPEAT",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' and nr='repeat' THEN metric ELSE 0 END), 0) AS "GRP5_D2C_Y_OTHER_UNMAPPED_REPEAT",
    
    COALESCE(SUM(CASE WHEN nr = 'new' THEN metric ELSE 0 END), 0) AS "D2C_Y_NEW_ALL",
    COALESCE(SUM(CASE WHEN nr = 'repeat' THEN metric ELSE 0 END), 0) AS "D2C_Y_REPEAT_ALL",

    SUM(metric) AS "D2C_Y_ALL"
    FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
)

--Flipkart Orders
create table ds_flipkart_orders_e as (
WITH base AS (
    SELECT 
      order_date,
      product_combo,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('karnataka')), 0) AS karnataka,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('uttarakhand','uttar pradesh','delhi','haryana','new delhi')), 0) AS delhi_up_h,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('chandigarh','punjab','jammu and kashmir','himachal pradesh')), 0) AS pb_hp_jk,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('tamil nadu','puducherry','pondicherry')), 0) AS tamil_nadu,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('gujarat','dadra and nagar haveli')), 0) AS gujarat,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('west bengal')), 0) AS west_bengal,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('rajasthan')), 0) AS rajasthan,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('kerala')), 0) AS kerala,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('odisha')), 0) AS odisha,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('goa','maharashtra','maharshatra')), 0) AS maha,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('telangana','andhra pradesh')), 0) AS apt,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('bihar','jharkhand')), 0) AS biharj,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('chhattisgarh','chattisgarh','madhya pradesh')), 0) AS mp,
      COALESCE(SUM(adjusted_orders) FILTER (WHERE lower(state) IN ('assam','meghalaya','tripura','arunachal pradesh','manipur','sikkim','nagaland','mizoram')), 0) AS ne
    FROM plix_orders.plix_flipkart_adjusted_data_jan2024_feb2026
    WHERE order_Date BETWEEN '2024-01-01' AND '2026-02-25'
    GROUP BY order_Date,   product_combo
  )
  ,unpivoted AS (
    SELECT product_combo, order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
    UNION ALL SELECT product_combo, order_date, 'Maha',  Maha FROM base
    UNION ALL SELECT product_combo, order_date, 'Karnataka',  Karnataka FROM base
    UNION ALL SELECT product_combo, order_date, 'Delhi_UP_H',  Delhi_UP_H FROM base
    UNION ALL SELECT product_combo, order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
    UNION ALL SELECT product_combo, order_date, 'Gujarat',  Gujarat FROM base
    UNION ALL SELECT product_combo, order_date, 'West_Bengal',  West_Bengal FROM base
    UNION ALL SELECT product_combo, order_date, 'PB_HP_JK',  PB_HP_JK FROM base
    UNION ALL SELECT product_combo, order_date, 'Rajasthan',  Rajasthan FROM base
    UNION ALL SELECT product_combo, order_date, 'Kerala',  Kerala FROM base
    UNION ALL SELECT product_combo, order_date, 'MP',  MP FROM base
    UNION ALL SELECT product_combo, order_date, 'Odisha',  Odisha FROM base
    UNION ALL SELECT product_combo, order_date, 'NE',  NE FROM base
    UNION ALL SELECT product_combo, order_date, 'BiharJ',  BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        when product_combo ilike '%byob%' then 'byob'
	    when product_combo ilike '%rosemary%' then 'rosemary'
	    when product_combo ilike '%Apple Cider Vinegar%' then 'acv'
	    when product_combo ilike '%pineapple%' then 'pineapple'
	    when product_combo ilike '%jamun active%' then 'jamun'
	    when product_combo ilike '%pomegranate%' then 'pomegranate'
	    when product_combo ilike '%glutathione%' or product_combo ilike '%gluta%' then 'glutathione'
	    when product_combo ilike '%weight loss%' then 'weightloss'
	    when product_combo ilike '%jamun acne%' then 'jamun_acne'
	    when product_combo ilike '%guava%' then 'guava'
	    when product_combo ilike '%hibiscus%' then 'hibiscus'
	    when product_combo ilike '%neem%' then 'neem'
	    when product_combo ilike '%watermelon%' then 'watermelon'
	    when product_combo ilike '%peach%' then 'peache_lemon'
	    when product_combo ilike '%other%' then 'others'
	    else 'other_unmapped'
      END AS product_category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN product_category = 'byob' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP6_FLIPKART_Y_OTHER_UNMAPPED",
    COALESCE(SUM(metric), 0) AS "FLIPKART_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
    
  )

--  mp orders (Blinkit & Zepto no geo)
  create table ds_mp_e as (
  WITH base AS (
    SELECT 
      order_date,
      sales_channel,product_combo,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('karnataka')), 0) AS karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('uttarakhand','uttar pradesh','delhi','haryana','new delhi')), 0) AS delhi_up_h,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('chandigarh','punjab','jammu and kashmir','himachal pradesh')), 0) AS pb_hp_jk,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('tamil nadu','puducherry','pondicherry')), 0) AS tamil_nadu,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('gujarat','dadra and nagar haveli')), 0) AS gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('west bengal')), 0) AS west_bengal,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('rajasthan')), 0) AS rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('kerala')), 0) AS kerala,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('odisha')), 0) AS odisha,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('goa','maharashtra','maharshatra')), 0) AS maha,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('telangana','andhra pradesh')), 0) AS apt,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('bihar','jharkhand')), 0) AS biharj,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('chhattisgarh','chattisgarh','madhya pradesh')), 0) AS mp,
      COALESCE(SUM(quantity) FILTER (WHERE lower(state) IN ('assam','meghalaya','tripura','arunachal pradesh','manipur','sikkim','nagaland','mizoram')), 0) AS ne
    FROM plix_orders.plix_all_mp_jan2024_feb2026
    WHERE order_Date BETWEEN '2024-01-01' AND '2026-02-25'
    GROUP BY order_Date,  sales_channel, product_combo
  )
  ,unpivoted AS (
    SELECT product_combo, sales_channel,order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Maha',  Maha FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Karnataka',  Karnataka FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Delhi_UP_H',  Delhi_UP_H FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Gujarat',  Gujarat FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'West_Bengal',  West_Bengal FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'PB_HP_JK',  PB_HP_JK FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Rajasthan',  Rajasthan FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Kerala',  Kerala FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'MP',  MP FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'Odisha',  Odisha FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'NE',  NE FROM base
    UNION ALL SELECT product_combo, sales_channel,order_date, 'BiharJ',  BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        when product_combo ilike '%byob%' then 'byob'
	    when product_combo ilike '%rosemary%' then 'rosemary'
	    when product_combo ilike '%Apple Cider Vinegar%' or product_combo ilike '%acv%'then 'acv'
	    when product_combo ilike '%pineapple%' then 'pineapple'
	    when product_combo ilike '%jamun active%' then 'jamun'
	    when product_combo ilike '%pomegranate%' then 'pomegranate'
	    when product_combo ilike '%glutathione%' or product_combo ilike '%gluta%' then 'glutathione'
	    when product_combo ilike '%weight loss%' then 'weightloss'
	    when product_combo ilike '%jamun acne%' then 'jamun_acne'
	    when product_combo ilike '%guava%' then 'guava'
	    when product_combo ilike '%hibiscus%' then 'hibiscus'
	    when product_combo ilike '%neem%' then 'neem'
	    when product_combo ilike '%watermelon%' then 'watermelon'
	    when product_combo ilike '%peach%' then 'peache_lemon'
	    when product_combo ilike '%other%' then 'others'
	    else 'other_unmapped'
      END AS product_category,  
      CASE
        WHEN sales_channel in ('Meesho','Meesho Warehouse') then 'meesho'    
        WHEN sales_channel in ('Myntra','Myntra Warehouse') then 'myntra'    
        WHEN sales_channel in ('CRED','Firstcry','Tata Cliq','Jio Mart','Vanity Wagon','Swiggy Instamart') then 'other_mp'
        else sales_channel
      END as channel,
      metric
    FROM unpivoted
  )
  select 
  "Date","Geo",
  COALESCE(SUM(CASE WHEN product_category = 'byob' and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'meesho'THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and channel= 'meesho'THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'meesho'THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'meesho'THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'meesho' THEN metric ELSE 0 END), 0) AS "GRP7_MEESHO_Y_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN channel = 'meesho' THEN metric ELSE 0 END), 0) AS "MEESHO_Y_ALL",

    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'Amazon'THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and channel= 'Amazon'THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'Amazon'THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'Amazon'THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'Amazon' THEN metric ELSE 0 END), 0) AS "GRP8_AMAZON_Y_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN channel = 'Amazon' THEN metric ELSE 0 END), 0) AS "AMAZON_Y_ALL",
    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'Nykaa'THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and channel= 'Nykaa'THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'Nykaa'THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'Nykaa'THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'Nykaa' THEN metric ELSE 0 END), 0) AS "GRP9_NYKAA_Y_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN channel = 'Nykaa' THEN metric ELSE 0 END), 0) AS "NYKAA_Y_ALL",
    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'myntra'THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and channel= 'myntra'THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'myntra'THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'myntra'THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'myntra' THEN metric ELSE 0 END), 0) AS "GRP10_MYNTRA_Y_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN channel = 'myntra' THEN metric ELSE 0 END), 0) AS "MYNTRA_Y_ALL",
    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'HYPD'THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and channel= 'HYPD'THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'HYPD'THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'HYPD'THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP11_HYPD_Y_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN channel = 'HYPD' THEN metric ELSE 0 END), 0) AS "HYPD_Y_ALL",
    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'Snapdeal'THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and channel= 'Snapdeal'THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'Snapdeal'THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'Snapdeal'THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'Snapdeal' THEN metric ELSE 0 END), 0) AS "GRP12_SNAPDEAL_Y_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN channel = 'Snapdeal' THEN metric ELSE 0 END), 0) AS "SNAPDEAL_Y_ALL",
    
    COALESCE(SUM(CASE WHEN product_category = 'byob' and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_BYOB",
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'other_mp'THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_ROSEMARY",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_ACV",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_PINEAPPLE",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_JAMUN_ACTIVEACNE",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_POMEGRANATE",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_GLUTATHIONE",
    COALESCE(SUM(CASE WHEN product_category = 'weightloss' and channel= 'other_mp'THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_WEIGHT_LOSS",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_JAMUN_ACNEMARKS",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'other_mp'THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_GUAVA",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'other_mp'THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_HIBISCUS",
    COALESCE(SUM(CASE WHEN product_category = 'neem'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_NEEM",
    COALESCE(SUM(CASE WHEN product_category = 'watermelon'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_WATERMELON",
    COALESCE(SUM(CASE WHEN product_category = 'peache_lemon'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_PEACHES_LEMON",
    COALESCE(SUM(CASE WHEN product_category = 'others'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_PRODUCT_OTHERS",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'other_mp' THEN metric ELSE 0 END), 0) AS "GRP13_OTHERMP_Y_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN channel = 'other_mp' THEN metric ELSE 0 END), 0) AS "OTHERMP_Y_ALL"
    
    FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"

)

-- No geo mp  orders
create table ds_nogeo_mp_e as(
WITH base AS (
    SELECT 
      order_date as "Date",
      CASE 
        when product_combo ilike '%rosemary%' then 'rosemary'
	    when product_combo ilike '%Apple Cider Vinegar%' or product_combo ilike '%acv%'then 'acv'
	    when product_combo ilike '%pineapple%' then 'pineapple'
	    when product_combo ilike '%jamun active%' then 'jamun'
	    when product_combo ilike '%pomegranate%' then 'pomegranate'
	    when product_combo ilike '%glutathione%' or product_combo ilike '%gluta%' then 'glutathione'
	    
	    when product_combo ilike '%jamun acne%' then 'jamun_acne'
	    when product_combo ilike '%guava%' then 'guava'
	    when product_combo ilike '%hibiscus%' then 'hibiscus'
	    else 'other_unmapped'
      END AS product_category,  
      CASE
        WHEN sales_channel in ('Meesho','Meesho Warehouse') then 'meesho'    
        WHEN sales_channel in ('Myntra','Myntra Warehouse') then 'myntra'    
        WHEN sales_channel in ('CRED','Firstcry','Tata Cliq','Jio Mart','Vanity Wagon','Swiggy Instamart') then 'other_mp' 
        else sales_channel
      END as channel,   
      quantity as metric
    FROM plix_orders.plix_all_mp_jan2024_feb2026
    WHERE order_Date BETWEEN '2024-01-01' AND '2026-02-25'
    
    )
    select 
    "Date",
   
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'Blinkit'THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_PRODUCT_ROSEMARY_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'Blinkit' THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_PRODUCT_ACV_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'Blinkit' THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_PRODUCT_PINEAPPLE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'Blinkit' THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_PRODUCT_JAMUN_ACTIVEACNE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'Blinkit' THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_POMEGRANATE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'Blinkit' THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_GLUTATHIONE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'Blinkit' THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_JAMUN_ACNEMARKS_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'Blinkit'THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_PRODUCT_GUAVA_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'Blinkit'THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_HIBISCUS_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'Blinkit' THEN metric ELSE 0 END), 0) AS "GRP14_BLINKIT_Y_OTHER_UNMAPPED_NOGEO",
    COALESCE(SUM(CASE WHEN channel = 'Blinkit' THEN metric ELSE 0 END), 0) AS "BLINKIT_Y_ALL_NOGEO",
    
   
    COALESCE(SUM(CASE WHEN product_category = 'rosemary'and channel= 'Zepto'THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_PRODUCT_ROSEMARY_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'acv' and channel= 'Zepto' THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_PRODUCT_ACV_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'pineapple'and channel= 'Zepto' THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_PRODUCT_PINEAPPLE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'jamun'and channel= 'Zepto' THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_PRODUCT_JAMUN_ACTIVEACNE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'pomegranate'and channel= 'Zepto' THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_POMEGRANATE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'glutathione'and channel= 'Zepto' THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_GLUTATHIONE_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'jamun_acne'and channel= 'Zepto' THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_JAMUN_ACNEMARKS_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'guava' and channel= 'Zepto'THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_PRODUCT_GUAVA_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'hibiscus' and channel= 'Zepto'THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_HIBISCUS_NOGEO",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped'and channel= 'Zepto' THEN metric ELSE 0 END), 0) AS "GRP15_ZEPTO_Y_OTHER_UNMAPPED_NOGEO",
    COALESCE(SUM(CASE WHEN channel = 'Zepto' THEN metric ELSE 0 END), 0) AS "ZEPTO_Y_ALL_NOGEO"
    FROM base
  GROUP BY "Date"
  ORDER BY "Date"
  )
  
--  retail 
  
  create table ds_sec_ret_e as (
  WITH base AS (
    SELECT 
      order_date,
      product,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) = 'karnataka'), 0) AS karnataka,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('uttarakhand', 'uttar pradesh', 'delhi', 'haryana', 'haryana state')), 0) AS delhi_up_h,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('chandigarh', 'punjab', 'jammu and kashmir', 'himachal pradesh', 'jammu & kashmir')), 0) AS pb_hp_jk,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('tamil nadu', 'puducherry')), 0) AS tamil_nadu,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('gujarat', 'dadra and nagar haveli')), 0) AS gujarat,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('west bengal', 'kolkata')), 0) AS west_bengal,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) = 'rajasthan'), 0) AS rajasthan,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) = 'kerala'), 0) AS kerala,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) = 'odisha'), 0) AS odisha,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('goa', 'maharashtra')), 0) AS maha,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('telangana', 'andhra pradesh', 'hyderabad')), 0) AS apt,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('bihar', 'jharkhand')), 0) AS biharj,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('chhattisgarh', 'madhya pradesh', 'cg_chhattisgarh')), 0) AS mp,
        COALESCE(SUM(qty_stdunit) FILTER (WHERE LOWER(state) IN ('assam', 'meghalaya', 'tripura', 'arunachal pradesh', 'manipur', 'sikkim', 'nagaland', 'mizoram')), 0) AS ne
    FROM plix_orders.plix_sec_retail_jan2024_feb2026
    WHERE order_date BETWEEN '2024-01-01' AND '2026-02-25'
    GROUP BY order_date, product
  )
  ,unpivoted AS (
    SELECT product,order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
    UNION ALL SELECT product,order_date, 'Maha',  Maha FROM base
    UNION ALL SELECT product,order_date, 'Karnataka',  Karnataka FROM base
    UNION ALL SELECT product,order_date, 'Delhi_UP_H',  Delhi_UP_H FROM base
    UNION ALL SELECT product,order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
    UNION ALL SELECT product,order_date, 'Gujarat',  Gujarat FROM base
    UNION ALL SELECT product,order_date, 'West_Bengal',  West_Bengal FROM base
    UNION ALL SELECT product,order_date, 'PB_HP_JK',  PB_HP_JK FROM base
    UNION ALL SELECT product,order_date, 'Rajasthan',  Rajasthan FROM base
    UNION ALL SELECT product,order_date, 'Kerala',  Kerala FROM base
    UNION ALL SELECT product,order_date, 'MP',  MP FROM base
    UNION ALL SELECT product,order_date, 'Odisha',  Odisha FROM base
    UNION ALL SELECT product,order_date, 'NE',  NE FROM base
    UNION ALL SELECT product,order_date, 'BiharJ',  BiharJ FROM base
  ), categorized AS (
    SELECT 
      "Date",
      "Geo",
    CASE 
     when product ilike '%byob%' then 'byob'
	    when product ilike '%rosemary%' then 'rosemary'
	    when product ilike '%Apple Cider Vinegar%' or product ilike '%acv%'then 'acv'
	    when product ilike '%pineapple%' then 'pineapple'
	    when product ilike '%jamun active%' then 'jamun'
	    when product ilike '%pomegranate%' then 'pomegranate'
	    when product ilike '%glutathione%' or product ilike '%gluta%' then 'glutathione'
	    when product ilike '%weight loss%' then 'weightloss'
	    when product ilike '%jamun acne%' then 'jamun_acne'
	    when product ilike '%guava%' then 'guava'
	    when product ilike '%hibiscus%' then 'hibiscus'
	    when product ilike '%neem%' then 'neem'
	    when product ilike '%watermelon%' then 'watermelon'
	    when product ilike '%Peach%' then 'peache_lemon'
	    when product ilike '%other%' then 'others'
	    else 'other_unmapped'
    END AS product_cat,
    product,
      metric
    FROM unpivoted
   ) 
   select 
   "Date","Geo",
    COALESCE(SUM(CASE WHEN product_cat = 'rosemary'THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_ROSEMARY_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'acv'  THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_ACV_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pineapple' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_PINEAPPLE_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_JAMUN_ACTIVEACNE_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pomegranate' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_POMEGRANATE_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'glutathione' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_GLUTATHIONE_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'weightloss' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_WEIGHT_LOSS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun_acne' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_JAMUN_ACNEMARKS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'guava' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_GUAVA_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'hibiscus' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_HIBISCUS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'neem'THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_NEEM_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'watermelon' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_WATERMELON_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'peache_lemon' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_PEACHES_LEMON_NOGEO",
     COALESCE(SUM(CASE WHEN product_cat = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP16_SEC_RETAIL_PRODUCT_OTHER_UNMAPPED_NOGEO",
    COALESCE(SUM(metric), 0) AS "SEC_RETAIL_ALL"
    
    from categorized
  GROUP BY "Date","Geo"
  ORDER BY "Date","Geo"
)

--  discounts d2c
create table ds_d2c_discounts_e as(
  WITH base AS (
    SELECT 
      order_date,New_repeat,sub_category,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) = 'karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('delhi','uttarakhand','uttar pradesh','haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('tamil nadu','puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('gujarat','dadra and nagar haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) = 'west bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) = 'rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) = 'kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) = 'odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('himachal pradesh','chandigarh','punjab','jammu & kashmir','jammu and kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('goa','maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('telangana','andhra pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('bihar','jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('chhattisgarh','madhya pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(gross_sales) FILTER (WHERE lower(state) IN ('assam','meghalaya','tripura','arunachal pradesh','manipur','sikkim','nagaland','mizoram')), 0) AS NE_mrp,

      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) = 'karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('delhi','uttarakhand','uttar pradesh','haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('tamil nadu','puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('gujarat','dadra and nagar haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) = 'west bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) = 'rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) = 'kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) = 'odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('himachal pradesh','chandigarh','punjab','jammu & kashmir','jammu and kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('goa','maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('telangana','andhra pradesh')), 0) AS APT_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('bihar','jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('chhattisgarh','madhya pradesh')), 0) AS MP_discount,
      COALESCE(SUM(abs(discounts)) FILTER (WHERE lower(state) IN ('assam','meghalaya','tripura','arunachal pradesh','manipur','sikkim','nagaland','mizoram')), 0) AS NE_discount
    FROM plix_orders.plix_d2c_orders_jan2024_25feb2025 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-02-25'
 and is_cancelled = 0 and gross_sales > 0
    group by order_Date,new_repeat,sub_category
  ),
  unpivoted AS (
    SELECT sub_category, order_date AS "Date", 'APT' AS "Geo", New_repeat, APT_mrp AS mrp_metric, APT_discount as discount_metric FROM base
    UNION ALL SELECT sub_category, order_date, 'Maha', New_repeat, Maha_mrp, Maha_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'Karnataka', New_repeat, Karnataka_mrp, Karnataka_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'Delhi_UP_H', New_repeat, Delhi_UP_H_mrp, Delhi_UP_H_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'Tamil_Nadu', New_repeat, Tamil_Nadu_mrp, Tamil_Nadu_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'Gujarat', New_repeat, Gujarat_mrp, Gujarat_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'West_Bengal', New_repeat, West_Bengal_mrp, West_Bengal_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'Rajasthan', New_repeat, Rajasthan_mrp, Rajasthan_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'Kerala', New_repeat, Kerala_mrp, Kerala_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'MP', New_repeat, MP_mrp, MP_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'Odisha', New_repeat, Odisha_mrp, Odisha_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'PB_HP_JK', New_repeat, PB_HP_JK_mrp, PB_HP_JK_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'NE', New_repeat, NE_mrp, NE_discount FROM base
    UNION ALL SELECT sub_category, order_date, 'BiharJ', New_repeat, BiharJ_mrp, BiharJ_discount FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
	    CASE 
        when sub_category ilike '%byob%' then 'byob'
	    when sub_category ilike '%rosemary%' then 'rosemary'
	    when sub_category ilike '%Apple Cider Vinegar%' or sub_category ilike '%acv%'then 'acv'
	    when sub_category ilike '%pineapple%' then 'pineapple'
	    when sub_category ilike '%jamun active%' then 'jamun'
	    when sub_category ilike '%pomegranate%' then 'pomegranate'
	    when sub_category ilike '%glutathione%' or sub_category ilike '%gluta%' then 'glutathione'
	    when sub_category ilike '%weight loss%' then 'weightloss'
	    when sub_category ilike '%jamun acne%' then 'jamun_acne'
	    when sub_category ilike '%guava%' then 'guava'
	    when sub_category ilike '%hibiscus%' then 'hibiscus'
	    when sub_category ilike '%neem%' then 'neem'
	    when sub_category ilike '%watermelon%' then 'watermelon'
	    when sub_category ilike '%Peach%' then 'peache_lemon'
	    when sub_category ilike '%other%' then 'others'
	    else 'other_unmapped'
        END AS product_category,
	    new_repeat,
      mrp_metric,
      discount_metric
    FROM unpivoted
    )
    select 
    "Date","Geo",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'byob') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'byob'),0),0)*100 AS "GRP17_BYOB_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'rosemary') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'rosemary'),0),0)*100 AS "GRP17_ROSEMARY_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'acv') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'acv'),0),0)*100 AS "GRP17_ACV_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'pineapple') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'pineapple'),0),0)*100 AS "GRP17_PINEAPPLE_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'jamun_active') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'jamun_active'),0),0)*100 AS "GRP17_JAMUN_ACTIVE_ACNE_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'pomegranate') / NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'pomegranate'),0),0)*100 AS "GRP17_POMEGRANATE_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'glutathione') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'glutathione'),0),0)*100 AS "GRP17_GLUTATHIONE_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'weight_loss') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'weight_loss'),0),0)*100 AS "GRP17_WEIGHT_LOSS_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'jamun_acne') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'jamun_acne_marks'),0),0)*100 AS "GRP17_JAMUN_ACNE_MARKS_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'guava') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'guava'),0),0)*100 AS "GRP17_GUAVA_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'hibiscus') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'hibiscus'),0),0)*100 AS "GRP17_HIBISCUS_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'neem') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'neem'),0),0)*100 AS "GRP17_NEEM_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'watermelon') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'watermelon'),0),0)*100 AS "GRP17_WATERMELON_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'peache_lemon') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'peache_lemon'),0),0)*100 AS "GRP17_PEACHES_LEMON_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'others') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'others'),0),0)*100 AS "GRP17_OTHERS_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'other_unmapped') /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'other_unmapped'),0),0)*100 AS "GRP17_OTHER_UNMAPPED_DISCOUNT_PCT",
    
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'byob'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'byob'and new_repeat=1),0),0)*100 AS "GRP17_BYOB_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'rosemary' and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'rosemary'and new_repeat=1),0),0)*100 AS "GRP17_ROSEMARY_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'acv' and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'acv'and new_repeat=1),0),0)*100 AS "GRP17_ACV_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'pineapple'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'pineapple'and new_repeat=1),0),0)*100 AS "GRP17_PINEAPPLE_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'jamun_active' and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'jamun_active'and new_repeat=1),0),0)*100 AS "GRP17_JAMUN_ACTIVE_ACNE_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'pomegranate' and new_repeat=1) / NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'pomegranate'and new_repeat=1),0),0)*100 AS "GRP17_POMEGRANATE_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'glutathione'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'glutathione'and new_repeat=1),0),0)*100 AS "GRP17_GLUTATHIONE_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'weight_loss'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'weight_loss'and new_repeat=1),0),0)*100 AS "GRP17_WEIGHT_LOSS_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'jamun_acne'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'jamun_acne_marks'and new_repeat=1),0),0)*100 AS "GRP17_JAMUN_ACNE_MARKS_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'guava'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'guava'and new_repeat=1),0),0)*100 AS "GRP17_GUAVA_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'hibiscus'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'hibiscus'and new_repeat=1),0),0)*100 AS "GRP17_HIBISCUS_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'neem'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'neem'and new_repeat=1),0),0)*100 AS "GRP17_NEEM_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'watermelon'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'watermelon'and new_repeat=1),0),0)*100 AS "GRP17_WATERMELON_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'peache_lemon'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'peache_lemon'and new_repeat=1),0),0)*100 AS "GRP17_PEACHES_LEMON_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'others'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'others'and new_repeat=1),0),0)*100 AS "GRP17_OTHERS_DISCOUNT_PCT_NEW",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'other_unmapped'and new_repeat=1) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'other_unmapped'and new_repeat=1),0),0)*100 AS "GRP17_OTHER_UNMAPPED_DISCOUNT_PCT_NEW",
    
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'byob'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'byob'and new_repeat=0),0),0)*100 AS "GRP17_BYOB_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'rosemary' and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'rosemary'and new_repeat=0),0),0)*100 AS "GRP17_ROSEMARY_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'acv' and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'acv'and new_repeat=0),0),0)*100 AS "GRP17_ACV_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'pineapple'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'pineapple'and new_repeat=0),0),0)*100 AS "GRP17_PINEAPPLE_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'jamun_active' and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'jamun_active'and new_repeat=0),0),0)*100 AS "GRP17_JAMUN_ACTIVE_ACNE_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'pomegranate' and new_repeat=0) / NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'pomegranate'and new_repeat=0),0),0)*100 AS "GRP17_POMEGRANATE_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'glutathione'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'glutathione'and new_repeat=0),0),0)*100 AS "GRP17_GLUTATHIONE_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'weight_loss'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'weight_loss'and new_repeat=0),0),0)*100 AS "GRP17_WEIGHT_LOSS_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'jamun_acne'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'jamun_acne_marks'and new_repeat=0),0),0)*100 AS "GRP17_JAMUN_ACNE_MARKS_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'guava'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'guava'and new_repeat=0),0),0)*100 AS "GRP17_GUAVA_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'hibiscus'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'hibiscus'and new_repeat=0),0),0)*100 AS "GRP17_HIBISCUS_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'neem'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'neem'and new_repeat=0),0),0)*100 AS "GRP17_NEEM_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'watermelon'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'watermelon'and new_repeat=0),0),0)*100 AS "GRP17_WATERMELON_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'peache_lemon'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'peache_lemon'and new_repeat=0),0),0)*100 AS "GRP17_PEACHES_LEMON_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'others'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'others'and new_repeat=0),0),0)*100 AS "GRP17_OTHERS_DISCOUNT_PCT_REPEAT",
    COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'other_unmapped'and new_repeat=0) /NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'other_unmapped'and new_repeat=0),0),0)*100 AS "GRP17_OTHER_UNMAPPED_DISCOUNT_PCT_REPEAT",
    
    COALESCE(SUM(discount_metric) FILTER (WHERE new_repeat = 0) /NULLIF(SUM(mrp_metric) FILTER (WHERE new_repeat = 0),0),0)*100 AS "GRP17_REPEAT_DISCOUNT_PCT",
    COALESCE(SUM(discount_metric) FILTER (WHERE new_repeat = 1) /NULLIF(SUM(mrp_metric) FILTER (WHERE new_repeat = 1),0),0)*100 AS "GRP17_NEW_DISCOUNT_PCT",

    COALESCE(SUM(discount_metric) * 100.0 / NULLIF(SUM(mrp_metric), 0), 0) AS "D2C_DISCOUNT_PCT_ALL" 

  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
)

-- mp spents
create table ds_other_ads as (
SELECT 
    campaign_date as "Date",
     COALESCE(SUM(spend) FILTER (WHERE lower(datasource) = 'dv 360'), 0) AS "GRP18_DV360_MD_SPENDS_ALL",
    
    COALESCE(SUM(spend) FILTER (WHERE lower(datasource) = 'hypd'), 0) AS "GRP19_HYPD_MD_SPENDS_ALL",
    
    COALESCE(SUM(spend) FILTER (WHERE lower(datasource) = 'flipkart'), 0) AS "GRP20_FLIPKART_MD_SPENDS_ALL",
    
    COALESCE(SUM(spend) FILTER (WHERE lower(datasource) = 'retention'), 0) AS "GRP21_RETENTION_MD_SPENDS_ALL",
    
    COALESCE(SUM(spend) FILTER (WHERE lower(datasource) = 'adwords'), 0) AS "GRP22_ADWORDS_MD_SPENDS_ALL",
    
    COALESCE(SUM(spend) FILTER (WHERE lower(datasource) = 'amazon'), 0) AS "GRP23_AMAZON_MD_SPENDS_ALL",
    
    COALESCE(SUM(spend) FILTER (
        WHERE lower(datasource) IN (
            'blinkit','meesho','myntra','offline shoots',
            'nykaa','zepto','swiggy instamart','samples','tata cliq'
        )
    ), 0) AS "GRP24_OTHER_MP_SPENDS_ALL"

  FROM plix_other_ads.plix_all_mp_spends_jan2024_25feb2026
  GROUP BY "Date"
  ORDER BY "Date" 
)


--Influencers spend

create table ds_ig_influencer_spend_e as(
with base as(
select
live_date as "Date",
spend as metric,
CASE 
     when product ilike '%byob%' then 'byob'
	    when product ilike '%rosemary%' then 'rosemary'
	    when product ilike '%Apple Cider Vinegar%' or product ilike '%acv%'then 'acv'
	    when product ilike '%pineapple%' then 'pineapple'
	    when product ilike '%jamun active%' then 'jamun'
	    when product ilike '%pomegranate%' then 'pomegranate'
	    when product ilike '%glutathione%' or product ilike '%gluta%' then 'glutathione'
	    when product ilike '%weight loss%' then 'weightloss'
	    when product ilike '%jamun acne%' then 'jamun_acne'
	    when product ilike '%guava%' then 'guava'
	    when product ilike '%hibiscus%' then 'hibiscus'
	    when product ilike '%neem%' then 'neem'
	    when product ilike '%watermelon%' then 'watermelon'
	    when product ilike '%Peach%' then 'peache_lemon'
	    when product ilike '%all products%' then 'horizontal'
	    when product ilike '%other%' then 'others'
	    else 'other_unmapped'
    END AS product_cat,type
   
   from plix_other_ads.plix_influencer_spends_new
   where live_date between '2024-01-01' and '2026-02-25'
)select 
"Date",
COALESCE(SUM(CASE WHEN product_cat = 'byob' and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_BYOB_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'rosemary'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_ROSEMARY_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'acv' and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_ACV_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pineapple'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_PINEAPPLE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_JAMUN_ACTIVEACNE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pomegranate'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_POMEGRANATE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'glutathione'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_GLUTATHIONE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'weightloss' and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_WEIGHT_LOSS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun_acne'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_JAMUN_ACNEMARKS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'guava' and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_GUAVA_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'hibiscus' and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_HIBISCUS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'neem'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_NEEM_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'watermelon'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_WATERMELON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'peache_lemon'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_PEACHES_LEMON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'others'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_OTHERS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'horizontal'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_PRODUCT_HORIZONTAL_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'other_unmapped'and type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "GRP25_INSTAGRAM_INFLUENCER_MD_OTHER_UNMAPPED_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN type in ('Instagram','instagram') THEN metric ELSE 0 END), 0) AS "INSTAGRAM_INFLUENCER_MD__SPENDS_NOGEO_ALL",

    COALESCE(SUM(CASE WHEN product_cat = 'byob' and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_BYOB_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'rosemary'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_ROSEMARY_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'acv' and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_ACV_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pineapple'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_PINEAPPLE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_JAMUN_ACTIVEACNE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pomegranate'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_POMEGRANATE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'glutathione'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_GLUTATHIONE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'weightloss' and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_WEIGHT_LOSS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun_acne'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_JAMUN_ACNEMARKS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'guava' and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_GUAVA_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'hibiscus' and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_HIBISCUS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'neem'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_NEEM_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'watermelon'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_WATERMELON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'peache_lemon'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_PEACHES_LEMON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'others'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_OTHERS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'horizontal'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_PRODUCT_HORIZONTAL_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'other_unmapped'and type ilike ('%you%') THEN metric ELSE 0 END), 0) AS "GRP26_YOUTUBE_INFLUENCER_MD_OTHER_UNMAPPED_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN type in ('Youtube','You Tube') THEN metric ELSE 0 END), 0) AS "YOUTUBE_INFLUENCER_MD__SPENDS_NOGEO_ALL",
   
    COALESCE(SUM(CASE WHEN product_cat = 'byob' and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_BYOB_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'rosemary'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_ROSEMARY_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'acv' and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_ACV_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pineapple'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_PINEAPPLE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_JAMUN_ACTIVEACNE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pomegranate'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_POMEGRANATE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'glutathione'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_GLUTATHIONE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'weightloss' and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_WEIGHT_LOSS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun_acne'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_JAMUN_ACNEMARKS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'guava' and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_GUAVA_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'hibiscus' and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_HIBISCUS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'neem'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_NEEM_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'watermelon'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_WATERMELON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'peache_lemon'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_PEACHES_LEMON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'others'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_OTHERS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'horizontal'and type ='HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_PRODUCT_HORIZONTAL_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'other_unmapped'and type = 'HYPD' THEN metric ELSE 0 END), 0) AS "GRP27_HYPD_INFLUENCER_MD_OTHER_UNMAPPED_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN type ='HYPD' THEN metric ELSE 0 END), 0) AS "HYPD_INFLUENCER_MD__SPENDS_NOGEO_ALL",
    
    COALESCE(SUM(CASE WHEN product_cat = 'byob' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_BYOB_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'rosemary'  THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_ROSEMARY_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'acv'  THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_ACV_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pineapple' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_PINEAPPLE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_JAMUN_ACTIVEACNE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'pomegranate' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_POMEGRANATE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'glutathione' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_GLUTATHIONE_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'weightloss'  THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_WEIGHT_LOSS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'jamun_acne' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_JAMUN_ACNEMARKS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'guava'  THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_GUAVA_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'hibiscus' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_HIBISCUS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'neem' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_NEEM_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'watermelon' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_WATERMELON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'peache_lemon' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_PEACHES_LEMON_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'others' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_OTHERS_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'horizontal' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_PRODUCT_HORIZONTAL_SPENDS_NOGEO",
    COALESCE(SUM(CASE WHEN product_cat = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP28_INFLUENCERS_MD_OTHER_UNMAPPED_SPENDS_NOGEO",
    sum(metric) AS "INFLUENCERS_MD__SPENDS_NOGEO_ALL"
    from base
    group by "Date"
    order by "Date"
 )

-- google national
create table ds_google_national_e as (
WITH geo_data AS (
    SELECT 
      campaign_date as "Date",
      campaign_type,
      campaign_name,
      spend as metric,
      COALESCE(geo_state, geo_region) AS geo
    FROM plix_gads.plix_gads_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-02-25'
  ),
  categorized AS (
    SELECT 
      "Date",
      CASE 
        WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
        WHEN campaign_type = 'SEARCH' then 'SEARCH'
        WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
        WHEN campaign_type = 'VIDEO' then 'VIDEO'
        ELSE 'other'
      END AS campaign_group,
      metric
    FROM geo_data
    where geo = 'India Urban'
  )
  SELECT 
    "Date",
    COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_PERF_MAX_NATIONAL",
    COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_SEARCH_NATIONAL",
    COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_DEMAND_GEN_NATIONAL",
    COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS "GRP1_GOOGLE_CMP_TYPE_VIDEO_NATIONAL",
    COALESCE(SUM(metric), 0) AS "GOOGLE_ALL_NATIONAL_ALL"
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
)
