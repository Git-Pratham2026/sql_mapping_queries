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
    WHERE order_date BETWEEN '2024-01-01' AND '2025-12-31' and UPPER(status) = 'DELIVERED'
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
    WHERE order_date BETWEEN '2024-01-01' AND '2025-12-31' and UPPER(status) = 'DELIVERED'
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