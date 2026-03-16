create table DS_fb_ads as (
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
    FROM thrive_fb_ads.thrive_fb_merge_dims_measures_2024_2025
    WHERE campaign_date BETWEEN '2024-01-01' AND '2025-12-31'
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
        WHEN ad_name ILIKE '%HGS%' or ad_name ilike '%hair growth serum%' THEN 'hgs'
        WHEN ad_name ILIKE '%HPS%' THEN 'hps'
        WHEN ad_name ILIKE '%DPC%' THEN 'dpc'
        WHEN ad_name ILIKE '%Color%' THEN 'color'
        WHEN ad_name ILIKE '%Rosemary%' or ad_name ilike'%rose%' THEN 'rosemary'
        WHEN ad_name ILIKE '%Stretch%Mark%' THEN 'stretchmarks'
        WHEN ad_name ILIKE '%Crazy%' THEN 'bundles'
        WHEN ad_name ILIKE '%shampo%' THEN 'shampoo'
        ELSE 'other' 
    END AS ad_category,
    objective,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN ad_category = 'hgs' THEN metric ELSE 0 END), 0) AS grp1_meta_product_HGS,
    COALESCE(SUM(CASE WHEN ad_category = 'hps' THEN metric ELSE 0 END), 0) AS grp1_meta_product_HPS,
    COALESCE(SUM(CASE WHEN ad_category = 'dpc' THEN metric ELSE 0 END), 0) AS grp1_meta_product_DPC,
    COALESCE(SUM(CASE WHEN ad_category = 'color' THEN metric ELSE 0 END), 0) AS grp1_meta_product_Color,
    COALESCE(SUM(CASE WHEN ad_category = 'rosemary' THEN metric ELSE 0 END), 0) AS grp1_meta_product_Rosemary,
    COALESCE(SUM(CASE WHEN ad_category = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp1_meta_product_stretchmarks,
    COALESCE(SUM(CASE WHEN ad_category = 'bundles' THEN metric ELSE 0 END), 0) AS grp1_meta_product_bundles,
    COALESCE(SUM(CASE WHEN ad_category = 'shampoo' THEN metric ELSE 0 END), 0) AS grp1_meta_product_shampoo,
    COALESCE(SUM(CASE WHEN ad_category = 'other' THEN metric ELSE 0 END), 0) AS grp1_meta_product_Other,
    COALESCE(SUM(CASE WHEN objective = 'OUTCOME_AWARENESS' THEN metric ELSE 0 END), 0) AS grp_meta_OBJ_OUTCOME_AWARENESS,
  coalesce(sum(metric),0) as meta_all 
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
      COALESCE(geo_state, geo_region) AS geo
    FROM thrive_gads.thrive_gads_cmp_geo_jun2022_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2025-12-31'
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
        WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
        WHEN campaign_type = 'SEARCH' then 'SEARCH'
        WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
        WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
        WHEN campaign_type = 'VIDEO' then 'VIDEO'
        ELSE 'other'
      END AS campaign_group,
      case
        WHEN campaign_name ILIKE '%hgs%' OR campaign_name ilike '%hair growth serum%' THEN 'hgs'
        WHEN campaign_name ILIKE '%hps%' THEN 'hps'
        WHEN campaign_name ILIKE '%dpc%' or campaign_name ILIKE '%dark%patch%corrector%' THEN 'dpc'
        WHEN campaign_name ILIKE '%Color%' THEN 'color'
        WHEN campaign_name ILIKE '%Rosemary%' THEN 'rosemary'
        WHEN campaign_name ILIKE '%Stretch%Mark%' THEN 'stretchmarks'
        WHEN campaign_name ILIKE '%shampo%' THEN 'shampoo'
        ELSE 'other' 
      end as ad_category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
  COALESCE(SUM(CASE WHEN ad_category = 'hgs' THEN metric ELSE 0 END), 0) AS grp2_google_product_hgs,
    COALESCE(SUM(CASE WHEN ad_category = 'hps' THEN metric ELSE 0 END), 0) AS grp2_google_product_hps,
    COALESCE(SUM(CASE WHEN ad_category = 'dpc' THEN metric ELSE 0 END), 0) AS grp2_google_product_dpc,
    COALESCE(SUM(CASE WHEN ad_category = 'color' THEN metric ELSE 0 END), 0) AS grp2_google_product_color,
    COALESCE(SUM(CASE WHEN ad_category = 'rosemary' THEN metric ELSE 0 END), 0) AS grp2_google_product_rosemary,
    COALESCE(SUM(CASE WHEN ad_category = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp2_google_product_stretchmarks,
    COALESCE(SUM(CASE WHEN ad_category = 'shampoo' THEN metric ELSE 0 END), 0) AS grp2_google_product_shampoo,
    COALESCE(SUM(CASE WHEN ad_category = 'other' THEN metric ELSE 0 END), 0) AS grp2_google_product_Other,
    COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS grp3_google_cmp_type_SHOPPING,
    COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS grp3_google_cmp_type_Search,
    COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS grp3_google_cmp_type_Perf_Max,
    COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS grp3_google_cmp_type_Demand_gen,
    COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS grp3_google_cmp_type_VIDEO,
    COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS grp3_google_cmp_type_other,
    COALESCE(SUM(metric), 0) AS Google_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_d2c as (
  WITH base AS (
    SELECT 
      order_date, lineitem_name,New_repeat,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir', 'Jammu and Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(lineitem_quantity) FILTER (WHERE new_state_shipping IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM thrive_orders.thrive_d2c_orders 
    WHERE order_date BETWEEN '2024-01-01' AND '2025-12-31' and UPPER(status) = 'DELIVERED' and lineitem_price > 0
    GROUP BY order_date, lineitem_name,New_repeat
  )
  ,unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", lineitem_name,New_repeat, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', lineitem_name,New_repeat, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', lineitem_name,New_repeat, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', lineitem_name,New_repeat, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', lineitem_name,New_repeat, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', lineitem_name,New_repeat, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', lineitem_name,New_repeat, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', lineitem_name,New_repeat, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', lineitem_name,New_repeat, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', lineitem_name,New_repeat, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', lineitem_name,New_repeat, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', lineitem_name,New_repeat, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', lineitem_name,New_repeat, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', lineitem_name,New_repeat, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
    CASE 
	  WHEN lineitem_name ILIKE '%Hair Growth Serum%' THEN 'hgs'
    WHEN lineitem_name ILIKE '%Hair Prime Serum%' THEN 'hps'
    WHEN lineitem_name ILIKE '%dark patches corrector%' THEN 'dpc'

    -- Stretch marks
    WHEN lineitem_name ILIKE '%Stretch Mark%' THEN 'stretchmarks'

    -- Color
    WHEN lineitem_name ILIKE '%Color%' 
         OR lineitem_name ILIKE '%root touch up%' THEN 'color'

    -- Rosemary
    WHEN lineitem_name ILIKE '%Rosemary%' THEN 'rosemary'

    -- Bundles
    WHEN lineitem_name ILIKE '%Bestselling Combos%'
      OR lineitem_name ILIKE '%Pair Up & Save Combo%'
      OR lineitem_name ILIKE '%Hair + Skin%'
      OR lineitem_name ILIKE '%buy%' THEN 'bundles'

    -- Supplements
    WHEN lineitem_name ILIKE '%supplement%' THEN 'supplements'

    -- Scalp care
    WHEN lineitem_name ILIKE '%Scalp Exfoliating Scrub%'
    OR  lineitem_name ILIKE '%Exfoliating Scalp Scrub%'
      OR lineitem_name ILIKE '%scalp clear%'
      THEN 'anti-dandruff'

    -- Shampoo
    WHEN lineitem_name ILIKE '%shampo%' THEN 'shampoo'

    -- Skin care (ingredients / concerns)
    WHEN lineitem_name ILIKE '%Niacinamide%'
      OR lineitem_name ILIKE '%Vitamin C%'
      OR lineitem_name ILIKE '%Goodbye Acne%'
      THEN 'skin serum'

    ELSE 'other'
    END AS product_category,
	    New_repeat,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'hgs' THEN metric ELSE 0 END), 0) AS grp4_d2c_hgs_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'hps' THEN metric ELSE 0 END), 0) AS grp4_d2c_hps_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'dpc' THEN metric ELSE 0 END), 0) AS grp4_d2c_dpc_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp4_d2c_stretchmarks_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'color' THEN metric ELSE 0 END), 0) AS grp4_d2c_color_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'rosemary' THEN metric ELSE 0 END), 0) AS grp4_d2c_rosemary_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'bundles' THEN metric ELSE 0 END), 0) AS grp4_d2c_bundles_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'supplements' THEN metric ELSE 0 END), 0) AS grp4_d2c_supplements_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp4_d2c_anti_dandruff_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'shampoo' THEN metric ELSE 0 END), 0) AS grp4_d2c_shampoo_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'skin serum' THEN metric ELSE 0 END), 0) AS grp4_d2c_skin_serum_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'New' AND product_category = 'other' THEN metric ELSE 0 END), 0) AS grp4_d2c_other_New,
    
    -- Repeat customer metrics by product category
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'hgs' THEN metric ELSE 0 END), 0) AS grp4_d2c_hgs_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'hps' THEN metric ELSE 0 END), 0) AS grp4_d2c_hps_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'dpc' THEN metric ELSE 0 END), 0) AS grp4_d2c_dpc_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp4_d2c_stretchmarks_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'color' THEN metric ELSE 0 END), 0) AS grp4_d2c_color_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'rosemary' THEN metric ELSE 0 END), 0) AS grp4_d2c_rosemary_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'bundles' THEN metric ELSE 0 END), 0) AS grp4_d2c_bundles_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'supplements' THEN metric ELSE 0 END), 0) AS grp4_d2c_supplements_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp4_d2c_anti_dandruff_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'shampoo' THEN metric ELSE 0 END), 0) AS grp4_d2c_shampoo_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'skin serum' THEN metric ELSE 0 END), 0) AS grp4_d2c_skin_serum_repeat,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' AND product_category = 'other' THEN metric ELSE 0 END), 0) AS grp4_d2c_other_repeat,
    
    -- Total metrics by product category (New + repeat)
    COALESCE(SUM(CASE WHEN product_category = 'hgs' THEN metric ELSE 0 END), 0) AS grp5_d2c_hgs,
    COALESCE(SUM(CASE WHEN product_category = 'hps' THEN metric ELSE 0 END), 0) AS grp5_d2c_hps,
    COALESCE(SUM(CASE WHEN product_category = 'dpc' THEN metric ELSE 0 END), 0) AS grp5_d2c_dpc,
    COALESCE(SUM(CASE WHEN product_category = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp5_d2c_stretchmarks,
    COALESCE(SUM(CASE WHEN product_category = 'color' THEN metric ELSE 0 END), 0) AS grp5_d2c_color,
    COALESCE(SUM(CASE WHEN product_category = 'rosemary' THEN metric ELSE 0 END), 0) AS grp5_d2c_rosemary,
    COALESCE(SUM(CASE WHEN product_category = 'bundles' THEN metric ELSE 0 END), 0) AS grp5_d2c_bundles,
    COALESCE(SUM(CASE WHEN product_category = 'supplements' THEN metric ELSE 0 END), 0) AS grp5_d2c_supplements,
    COALESCE(SUM(CASE WHEN product_category = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp5_d2c_anti_dandruff,
    COALESCE(SUM(CASE WHEN product_category = 'shampoo' THEN metric ELSE 0 END), 0) AS grp5_d2c_shampoo,
    COALESCE(SUM(CASE WHEN product_category = 'skin serum' THEN metric ELSE 0 END), 0) AS grp5_d2c_skin_serum,
    COALESCE(SUM(CASE WHEN product_category = 'other' THEN metric ELSE 0 END), 0) AS grp5_d2c_other,
    
    -- Overall totals
    COALESCE(SUM(CASE WHEN New_repeat = 'New' THEN metric ELSE 0 END), 0) AS grp6_d2c_New,
    COALESCE(SUM(CASE WHEN New_repeat = 'Returning' THEN metric ELSE 0 END), 0) AS grp6_d2c_repeat,

    SUM(metric) AS d2c_all 
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_d2c_discounts as (
  WITH ordered_data AS (
    SELECT order_Date,new_repeat,name,new_state_shipping,sum(discount_amount) as discount_amount,sum(lineitem_price*lineitem_quantity) as mrp
    FROM thrive_orders.thrive_d2c_orders 
    WHERE order_date BETWEEN '2024-01-01' AND '2025-12-31' and UPPER(status) = 'DELIVERED' and lineitem_price > 0
    group by order_Date,new_repeat,name,new_state_shipping
  ),  
  base AS (
    SELECT 
      order_date,New_repeat,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir', 'Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(mrp) FILTER (WHERE new_state_shipping IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir', 'Jammu and Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discount_amount) FILTER (WHERE new_state_shipping IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount
    FROM ordered_data
    group by order_date,New_repeat
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", New_repeat, APT_mrp AS mrp_metric, APT_discount as discount_metric FROM base
    UNION ALL SELECT order_date, 'Maha', New_repeat, Maha_mrp, Maha_discount FROM base
    UNION ALL SELECT order_date, 'Karnataka', New_repeat, Karnataka_mrp, Karnataka_discount FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', New_repeat, Delhi_UP_H_mrp, Delhi_UP_H_discount FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', New_repeat, Tamil_Nadu_mrp, Tamil_Nadu_discount FROM base
    UNION ALL SELECT order_date, 'Gujarat', New_repeat, Gujarat_mrp, Gujarat_discount FROM base
    UNION ALL SELECT order_date, 'West_Bengal', New_repeat, West_Bengal_mrp, West_Bengal_discount FROM base
    UNION ALL SELECT order_date, 'Rajasthan', New_repeat, Rajasthan_mrp, Rajasthan_discount FROM base
    UNION ALL SELECT order_date, 'Kerala', New_repeat, Kerala_mrp, Kerala_discount FROM base
    UNION ALL SELECT order_date, 'MP', New_repeat, MP_mrp, MP_discount FROM base
    UNION ALL SELECT order_date, 'Odisha', New_repeat, Odisha_mrp, Odisha_discount FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', New_repeat, PB_HP_JK_mrp, PB_HP_JK_discount FROM base
    UNION ALL SELECT order_date, 'NE', New_repeat, NE_mrp, NE_discount FROM base
    UNION ALL SELECT order_date, 'BiharJ', New_repeat, BiharJ_mrp, BiharJ_discount FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
	    New_repeat,
      mrp_metric,
      discount_metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",

    COALESCE(SUM(discount_metric) FILTER (WHERE lower(New_repeat) = 'new') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE lower(New_repeat) = 'new'), 0), 0) AS grp7_d2c_discount_pct_new,
    COALESCE(SUM(discount_metric) FILTER (WHERE lower(New_repeat) = 'returning') * 100.0 / 
    NULLIF(SUM(mrp_metric) FILTER (WHERE lower(New_repeat) = 'returning'), 0), 0) AS grp7_d2c_discount_pct_repeat,

    COALESCE(SUM(discount_metric) * 100.0 / 
    NULLIF(SUM(mrp_metric), 0), 0) AS d2c_discount_pct_all  
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_all_MP_orders as (
  WITH base AS (
    SELECT 
      order_date,
      channel,product_name,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('karnataka')), 0) AS karnataka,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('uttarakhand','uttar pradesh','delhi','haryana','new delhi')), 0) AS delhi_up_h,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('chandigarh','punjab','jammu and kashmir','himachal pradesh')), 0) AS pb_hp_jk,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('tamil nadu','puducherry','pondicherry')), 0) AS tamil_nadu,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('gujarat','dadra and nagar haveli')), 0) AS gujarat,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('west bengal')), 0) AS west_bengal,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('rajasthan')), 0) AS rajasthan,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('kerala')), 0) AS kerala,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('odisha')), 0) AS odisha,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('goa','maharashtra','maharshatra')), 0) AS maha,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('telangana','andhra pradesh')), 0) AS apt,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('bihar','jharkhand')), 0) AS biharj,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('chhattisgarh','chattisgarh','madhya pradesh')), 0) AS mp,
      COALESCE(SUM(qty) FILTER (WHERE lower(state) IN ('assam','meghalaya','tripura','arunachal pradesh','manipur','sikkim','nagaland','mizoram')), 0) AS ne
    FROM thrive_orders.thrive_all_marketplace_orders_jan2024_dec2025
    WHERE order_Date BETWEEN '2024-01-01' AND '2025-12-31'
    GROUP BY order_Date,  channel, product_name
  )
  ,unpivoted AS (
    SELECT product_name, channel,order_date AS "Date", 'APT' AS "Geo",  APT AS metric FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Maha',  Maha FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Karnataka',  Karnataka FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Delhi_UP_H',  Delhi_UP_H FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Tamil_Nadu',  Tamil_Nadu FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Gujarat',  Gujarat FROM base
    UNION ALL SELECT product_name, channel,order_date, 'West_Bengal',  West_Bengal FROM base
    UNION ALL SELECT product_name, channel,order_date, 'PB_HP_JK',  PB_HP_JK FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Rajasthan',  Rajasthan FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Kerala',  Kerala FROM base
    UNION ALL SELECT product_name, channel,order_date, 'MP',  MP FROM base
    UNION ALL SELECT product_name, channel,order_date, 'Odisha',  Odisha FROM base
    UNION ALL SELECT product_name, channel,order_date, 'NE',  NE FROM base
    UNION ALL SELECT product_name, channel,order_date, 'BiharJ',  BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE
        WHEN product_name ILIKE '%hair growth serum%' OR (product_name ILIKE '%growth%' and product_name not ILIKE '%supplement%') OR product_name ILIKE '%2.0%' OR product_name ILIKE '%hgs%' THEN 'hgs'
        WHEN product_name ILIKE '%hair prime serum%' OR product_name ILIKE '%prime%' OR product_name ILIKE '%antigray%' OR product_name ILIKE '%hps%' THEN 'hps'
        WHEN product_name ILIKE '%rosemary%' THEN 'rosemary'
        WHEN product_name ILIKE '%root touch up%' OR product_name ILIKE '%color%' THEN 'color'
        WHEN product_name ILIKE '%dark patches corrector%' OR product_name ILIKE '%dpc%' THEN 'dpc'
        WHEN product_name ILIKE '%stretch mark%' OR product_name ILIKE '%stretchmarks%' THEN 'stretchmarks'
        WHEN product_name ILIKE '%supplement%' OR product_name ILIKE '%supplements%' THEN 'supplements'
        WHEN product_name ILIKE '%vitamin c%' or product_name ilike '%Niacinamide%' or product_name ilike '%Goodbye Acne%' THEN 'skin serum'
        WHEN product_name ILIKE '%Scalp Exfoliating Scrub%' OR  product_name ILIKE '%Exfoliating Scalp Scrub%' OR product_name ILIKE '%scalp clear%' THEN 'anti-dandruff'
        WHEN product_name ILIKE '%shampo%' THEN 'shampoo'
        ELSE 'other'
      END as product_group,
      CASE
        WHEN channel NOT IN ('Amazon in','Flipkart','Nykaa','Blinkit','Zepto','Cred','Myntra','Meesho','Swiggy') THEN 'Other_MP'
        else channel
      END as channel_clean,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Flipkart_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Blinkit_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Zepto_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Cred_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Myntra_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Meesho_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Swiggy_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_hgs,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_hps,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_dpc,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_stretchmarks,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_color,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_rosemary,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_supplements,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_anti_dandruff,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_shampoo,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_skin_serum,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Other_MP_other,

    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' THEN metric ELSE 0 END), 0) AS grp9_MP__Amazon_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Flipkart' THEN metric ELSE 0 END), 0) AS grp9_MP__Flipkart_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' THEN metric ELSE 0 END), 0) AS grp9_MP__Nykaa_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Blinkit' THEN metric ELSE 0 END), 0) AS grp9_MP__Blinkit_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Zepto' THEN metric ELSE 0 END), 0) AS grp9_MP__Zepto_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Cred' THEN metric ELSE 0 END), 0) AS grp9_MP__Cred_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Myntra' THEN metric ELSE 0 END), 0) AS grp9_MP__Myntra_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Meesho' THEN metric ELSE 0 END), 0) AS grp9_MP__Meesho_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Swiggy' THEN metric ELSE 0 END), 0) AS grp9_MP__Swiggy_all,
    COALESCE(SUM(CASE WHEN channel_clean = 'Other_MP' THEN metric ELSE 0 END), 0) AS grp9_MP__Other_MP_all

  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_amazon_telegram_orders as (
  WITH categorized AS (
    SELECT 
      order_date as "Date",
      CASE
        WHEN product_name ILIKE '%hair growth serum%' OR (product_name ILIKE '%growth%' and product_name not ILIKE '%supplement%') OR product_name ILIKE '%2.0%' OR product_name ILIKE '%hgs%' THEN 'hgs'
        WHEN product_name ILIKE '%hair prime serum%' OR product_name ILIKE '%prime%' OR product_name ILIKE '%antigray%' OR product_name ILIKE '%hps%' THEN 'hps'
        WHEN product_name ILIKE '%rosemary%' THEN 'rosemary'
        WHEN product_name ILIKE '%root touch up%' OR product_name ILIKE '%color%' THEN 'color'
        WHEN product_name ILIKE '%dark patches corrector%' OR product_name ILIKE '%dpc%' or product_name ILIKE '%Dark Patch%' THEN 'dpc'
        WHEN product_name ILIKE '%stretch mark%' OR product_name ILIKE '%stretchmarks%' THEN 'stretchmarks'
        WHEN product_name ILIKE '%supplement%' OR product_name ILIKE '%supplements%' THEN 'supplements'
        WHEN product_name ILIKE '%vitamin c%' or product_name ilike '%Niacinamide%' or product_name ilike '%Goodbye Acne%' THEN 'skin serum'
        WHEN product_name ILIKE '%Scalp Exfoliating Scrub%' OR  product_name ILIKE '%Exfoliating Scalp Scrub%' OR product_name ILIKE '%scalp clear%' THEN 'anti-dandruff'
        WHEN product_name ILIKE '%shampo%' THEN 'shampoo'
      ELSE 'other'
      END as product_group,
      qty as metric
    FROM thrive_orders.thrive_amazon_telegram_orders_06oct2024_28dec2025
    WHERE order_Date BETWEEN '2024-01-01' AND '2025-12-31'
  )
  SELECT 
    "Date",
    COALESCE(SUM(CASE WHEN product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_hgs,
    COALESCE(SUM(CASE WHEN product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_hps,
    COALESCE(SUM(CASE WHEN product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_dpc,
    COALESCE(SUM(CASE WHEN product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_stretchmarks,
    COALESCE(SUM(CASE WHEN product_group = 'color' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_color,
    COALESCE(SUM(CASE WHEN product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_rosemary,
    COALESCE(SUM(CASE WHEN product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_supplements,
    COALESCE(SUM(CASE WHEN product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_anti_dandruff,
    COALESCE(SUM(CASE WHEN product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_shampoo,
    COALESCE(SUM(CASE WHEN product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_skin_serum,
    COALESCE(SUM(CASE WHEN product_group = 'other' THEN metric ELSE 0 END), 0) AS grp10_Amazon_telegram_orders_other,

    COALESCE(SUM(metric), 0) AS grp_Amazon_telegram_orders_all
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);

create table DS_flipkart_telegram_orders as (
  WITH categorized AS (
    SELECT 
      order_date as "Date",
      CASE
        WHEN product_name ILIKE '%hair growth serum%' OR (product_name ILIKE '%growth%' and product_name not ILIKE '%supplement%') OR product_name ILIKE '%2.0%' OR product_name ILIKE '%hgs%' THEN 'hgs'
        WHEN product_name ILIKE '%hair prime serum%' OR product_name ILIKE '%prime%' OR product_name ILIKE '%antigray%' OR product_name ILIKE '%hps%' THEN 'hps'
        WHEN product_name ILIKE '%rosemary%' THEN 'rosemary'
        WHEN product_name ILIKE '%root touch up%' OR product_name ILIKE '%color%' THEN 'color'
        WHEN product_name ILIKE '%dark patches corrector%' OR product_name ILIKE '%dpc%' or product_name ILIKE '%Dark Patch%' THEN 'dpc'
        WHEN product_name ILIKE '%stretch mark%' OR product_name ILIKE '%stretchmarks%' THEN 'stretchmarks'
        WHEN product_name ILIKE '%supplement%' OR product_name ILIKE '%supplements%' THEN 'supplements'
        WHEN product_name ILIKE '%vitamin c%' or product_name ilike '%Niacinamide%' or product_name ilike '%Goodbye Acne%' THEN 'skin serum'
        WHEN product_name ILIKE '%Scalp Exfoliating Scrub%' OR  product_name ILIKE '%Exfoliating Scalp Scrub%' OR product_name ILIKE '%scalp clear%' THEN 'anti-dandruff'
        WHEN product_name ILIKE '%shampo%' THEN 'shampoo'
      ELSE 'other'
      END as product_group,
      qty as metric
    FROM thrive_orders.thrive_flipkart_telegram_orders_jan2025_28dec2025
    WHERE order_Date BETWEEN '2024-01-01' AND '2025-12-31'
  )
  SELECT 
    "Date",
    COALESCE(SUM(CASE WHEN product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_hgs,
    COALESCE(SUM(CASE WHEN product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_hps,
    COALESCE(SUM(CASE WHEN product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_dpc,
    COALESCE(SUM(CASE WHEN product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_stretchmarks,
    COALESCE(SUM(CASE WHEN product_group = 'color' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_color,
    COALESCE(SUM(CASE WHEN product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_rosemary,
    COALESCE(SUM(CASE WHEN product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_supplements,
    COALESCE(SUM(CASE WHEN product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_anti_dandruff,
    COALESCE(SUM(CASE WHEN product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_shampoo,
    COALESCE(SUM(CASE WHEN product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_skin_serum,
    COALESCE(SUM(CASE WHEN product_group = 'other' THEN metric ELSE 0 END), 0) AS grp11_flipkart_telegram_orders_other,

    COALESCE(SUM(metric), 0) AS grp_flipkart_telegram_orders_all
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);

create table DS_all_mp_spends as (
  SELECT 
    campaign_Date as "Date",
    sum(amazon) as grp12_amazon_spends,
    sum(flipkart) as grp13_flipkart_spends,
    sum(nykaa) as grp14_nykaa_Spends,
    sum(blinkit) as grp15_blinkit_spends,
    sum(zepto) as grp16_zepto_spends,
    sum(myntra + smythn + swiggy + meesho + purplle) as grp17_other_mp_spends
    FROM thrive_other_ads.thrive_all_marketplace_ads_jan2024_dec2025
    WHERE campaign_Date BETWEEN '2024-01-01' AND '2025-12-31'
  GROUP BY "Date"
  ORDER BY "Date"
);

create table DS_telegram_spends as (
  SELECT 
    campaign_Date as "Date",
    sum(amazon_telegram) as grp18_amazon_telegram_spends,
    sum(flipkart_telegram) as grp19_flipkart_telegram_spends
    FROM thrive_other_ads.thrive_telegram_ads_jan2024_dec2025
    WHERE campaign_Date BETWEEN '2024-01-01' AND '2025-12-31'
  GROUP BY "Date"
  ORDER BY "Date"
);

create table DS_all_MP_orders_national as (
  WITH base AS (
    SELECT 
      order_date as "Date",
      channel,product_name,sum(qty) as metric
    FROM thrive_orders.thrive_all_marketplace_orders_jan2024_dec2025
    WHERE order_Date BETWEEN '2024-01-01' AND '2025-12-31' and state is null
    GROUP BY order_Date,  channel, product_name
  ),
  categorized AS (
    SELECT 
      "Date",
      CASE
        WHEN product_name ILIKE '%hair growth serum%' OR (product_name ILIKE '%growth%' and product_name not ILIKE '%supplement%') OR product_name ILIKE '%2.0%' OR product_name ILIKE '%hgs%' THEN 'hgs'
        WHEN product_name ILIKE '%hair prime serum%' OR product_name ILIKE '%prime%' OR product_name ILIKE '%antigray%' OR product_name ILIKE '%hps%' THEN 'hps'
        WHEN product_name ILIKE '%rosemary%' THEN 'rosemary'
        WHEN product_name ILIKE '%root touch up%' OR product_name ILIKE '%color%' THEN 'color'
        WHEN product_name ILIKE '%dark patches corrector%' OR product_name ILIKE '%dpc%' THEN 'dpc'
        WHEN product_name ILIKE '%stretch mark%' OR product_name ILIKE '%stretchmarks%' THEN 'stretchmarks'
        WHEN product_name ILIKE '%supplement%' OR product_name ILIKE '%supplements%' THEN 'supplements'
        WHEN product_name ILIKE '%vitamin c%' or product_name ilike '%Niacinamide%' or product_name ilike '%Goodbye Acne%' THEN 'skin serum'
        WHEN product_name ILIKE '%Scalp Exfoliating Scrub%' OR  product_name ILIKE '%Exfoliating Scalp Scrub%' OR product_name ILIKE '%scalp clear%' THEN 'anti-dandruff'
        WHEN product_name ILIKE '%shampo%' THEN 'shampoo'
        ELSE 'other'
      END as product_group,
      channel as channel_clean,
      metric
    FROM base
  )
  SELECT 
    "Date",
    
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_hgs_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_hps_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_dpc_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_stretchmarks_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_color_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_rosemary_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_supplements_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_anti_dandruff_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_shampoo_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_skin_serum_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Amazon_other_national,

    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'hgs' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_hgs_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'hps' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_hps_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'dpc' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_dpc_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'stretchmarks' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_stretchmarks_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'color' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_color_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'rosemary' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_rosemary_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'supplements' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_supplements_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'anti-dandruff' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_anti_dandruff_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'shampoo' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_shampoo_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'skin serum' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_skin_serum_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' AND product_group = 'other' THEN metric ELSE 0 END), 0) AS grp8_MP_Nykaa_other_national,


    COALESCE(SUM(CASE WHEN channel_clean = 'Amazon in' THEN metric ELSE 0 END), 0) AS grp9_MP__Amazon_all_national,
    COALESCE(SUM(CASE WHEN channel_clean = 'Nykaa' THEN metric ELSE 0 END), 0) AS grp9_MP__Nykaa_all_national

  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);