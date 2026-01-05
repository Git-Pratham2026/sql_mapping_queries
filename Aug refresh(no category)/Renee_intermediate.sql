create view DS_FB_2 as (
WITH base AS (
  SELECT 
    campaign_date,
    ad_name,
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
  FROM renee_fb_ads.renee_fb_ad_dims_measures_jan2024_aug2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY campaign_date,  ad_name
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", ad_name, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', ad_name, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', ad_name, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi', ad_name, Delhi FROM base
  UNION ALL SELECT campaign_date, 'UPUtk', ad_name, UPUtk FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', ad_name, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', ad_name, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'Haryana', ad_name, Haryana FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', ad_name, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PbC', ad_name, PbC FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', ad_name, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', ad_name, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', ad_name, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', ad_name, Odisha FROM base
  UNION ALL SELECT campaign_date, 'Himachal_Pradesh', ad_name, Himachal_Pradesh FROM base
  UNION ALL SELECT campaign_date, 'NE', ad_name, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', ad_name, BiharJ FROM base
  UNION ALL SELECT campaign_date, 'JKashmir', ad_name, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
        WHEN ad_name ILIKE '%princess%' THEN 'princess'
        WHEN ad_name ILIKE '%frozen%' THEN 'princess'
        WHEN ad_name ILIKE '%unicorn%' THEN 'princess'

        WHEN ad_name ILIKE '%body mist%' THEN 'Body_mist'
        WHEN ad_name ILIKE '%bollywood filter%' THEN 'Bollywood_filter'
        WHEN ad_name ILIKE '%bollywood%' THEN 'Bollywood'
        WHEN ad_name ILIKE '%brush%' THEN 'Brush'
        WHEN ad_name ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN ad_name ILIKE '%Dream kit%' THEN 'Combo'
        WHEN ad_name ILIKE '%combos%' THEN 'Combos'
        WHEN ad_name ILIKE '%Cover up%' THEN 'Cover_up'
        WHEN ad_name ILIKE '%creme mini 1%' THEN 'Creme'
        WHEN ad_name ILIKE '%Everstay%' THEN 'Everstay'
        WHEN ad_name ILIKE '%Everyday%' and ad_name not ILIKE '%face bright%' THEN 'Everyday'
        WHEN ad_name ILIKE '%face bright%' THEN 'Everyday_face_bright'
        WHEN ad_name ILIKE '%Eyeliner%' THEN 'Eyeliner'
        WHEN ad_name ILIKE '%Fab 5%' or ad_name ILIKE '%Fab 10%' THEN 'Fab 5'
        WHEN ad_name ILIKE '%Face gloss%' THEN 'Face_gloss'
        WHEN ad_name ILIKE '%Fearless%' THEN 'Fearless'
        WHEN ad_name ILIKE '%fragrance%' or ad_name ILIKE '%villain%' or ad_name ILIKE '%perfume%'  THEN 'fragrances'
        WHEN ad_name ILIKE '%Frizz free%' THEN 'Frizz_free'
        WHEN ad_name ILIKE '%Glam%' THEN 'Glam'
        WHEN ad_name ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN ad_name ILIKE '%H2O%' THEN 'H2O'
        WHEN ad_name ILIKE '%bold 4%' THEN 'Kajal'
        WHEN ad_name ILIKE '%Lip drip%' THEN 'Lip_drip'
        WHEN ad_name ILIKE '%define matte%' THEN 'Lip_liner'
        WHEN ad_name ILIKE '%lumi glow%' THEN 'Lumi_glow'
        WHEN ad_name ILIKE '%madness%' THEN 'Madness'
        WHEN ad_name ILIKE '%Makeup%' THEN 'Makeup'
        WHEN ad_name ILIKE '%Volumax Mascara%' or ad_name ILIKE '%Volumax%' THEN 'Mascara'
        WHEN ad_name ILIKE '%Matte Lipstick%' or ad_name ILIKE '%Very Matte%' THEN 'Matte_lipstick'
        WHEN ad_name ILIKE '%Midnight%' THEN 'Midnight'
        WHEN ad_name ILIKE '%Palmonas%' THEN 'Palmonas'
        WHEN ad_name ILIKE '%Pink therapy%' THEN 'Pink_therapy'
        WHEN ad_name ILIKE '%pri Matte%' THEN 'Prime_matte'
        WHEN ad_name ILIKE '%Pro hd%' THEN 'Pro_hd'
        WHEN ad_name ILIKE '%See me shine%' THEN 'See_me_shine'
        WHEN ad_name ILIKE '%korean%' or ad_name ilike '%Skincare__24K Gold %' THEN 'Serum'
        WHEN ad_name ILIKE '%shine forever%' THEN 'Shine_forever'
        WHEN ad_name ILIKE '%Liquid Sindoor%' THEN 'Liquid_sindoor'
        WHEN ad_name ILIKE '%Stay forever%' THEN 'Stay_forever'
        WHEN ad_name ILIKE '%Stay with me%' THEN 'Stay_with_me'
        WHEN ad_name ILIKE '%sucker%' THEN 'Sucker'
        WHEN ad_name ILIKE '%spf%' and ad_name ILIKE '%sunscreen%' THEN 'Sunscreen'
        WHEN ad_name ILIKE '%tip tip%' THEN 'Tip_tip'
        WHEN ad_name ILIKE '%toner%' THEN 'Toner'
        WHEN ad_name ILIKE '%You are blushing%' THEN 'You_are_blushing'
        WHEN ad_name ILIKE '%Glowing Liquid Highlighter%' THEN 'You_are_glowing'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS Meta_princess,
  COALESCE(SUM(CASE WHEN campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS Meta_Body_mist,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS Meta_Bollywood_filter,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS Meta_Bollywood,
  COALESCE(SUM(CASE WHEN campaign_group = 'Brush' THEN metric ELSE 0 END), 0) AS Meta_Brush,
  COALESCE(SUM(CASE WHEN campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS Meta_Color_fix,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS Meta_Combo,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS Meta_Combos,
  COALESCE(SUM(CASE WHEN campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS Meta_Cover_up,
  COALESCE(SUM(CASE WHEN campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS Meta_Creme,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS Meta_Everstay,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS Meta_Everyday,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS Meta_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS Meta_Eyeliner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fab 5' THEN metric ELSE 0 END), 0) AS Meta_Fab5,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS Meta_Face_gloss,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS Meta_Fearless,
  COALESCE(SUM(CASE WHEN campaign_group = 'fragrances' THEN metric ELSE 0 END), 0) AS Meta_fragrances,
  COALESCE(SUM(CASE WHEN campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS Meta_Frizz_free,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS Meta_Glam,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS Meta_Glitterish,
  COALESCE(SUM(CASE WHEN campaign_group = 'H2O' THEN metric ELSE 0 END), 0) AS Meta_H2O,
  COALESCE(SUM(CASE WHEN campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS Meta_Kajal,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_drip' THEN metric ELSE 0 END), 0) AS Meta_Lip_drip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS Meta_Lip_liner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS Meta_Lumi_glow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS Meta_Madness,
  COALESCE(SUM(CASE WHEN campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS Meta_Makeup,
  COALESCE(SUM(CASE WHEN campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS Meta_Mascara,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS Meta_Matte_lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS Meta_Midnight,
  COALESCE(SUM(CASE WHEN campaign_group = 'Palmonas' THEN metric ELSE 0 END), 0) AS Meta_Palmonas,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS Meta_Pink_therapy,
  COALESCE(SUM(CASE WHEN campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS Meta_Prime_matte,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS Meta_Pro_hd,
  COALESCE(SUM(CASE WHEN campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS Meta_See_me_shine,
  COALESCE(SUM(CASE WHEN campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS Meta_Serum,
  COALESCE(SUM(CASE WHEN campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS Meta_Shine_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Liquid_sindoor' THEN metric ELSE 0 END), 0) AS Meta_Liquid_sindoor,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS Meta_Stay_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS Meta_Stay_with_me,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS Meta_Sucker,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS Meta_Sunscreen,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS Meta_Tip_tip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS Meta_Toner,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS Meta_You_are_blushing,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS Meta_You_are_glowing,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS Meta_others_unmapped,
  sum(metric) as Meta_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create table DS_GADS_2 as (
WITH geo_data AS (
  SELECT 
    campaign_date,
    campaign_type,
    spend,campaign_name,
    COALESCE(geo_state, geo_region) AS geo
  FROM renee_gads.renee_gads_cmp_geo_2022_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-08-31'
),
base AS (
  SELECT 
    campaign_date,
    campaign_type,campaign_name,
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
  GROUP BY campaign_date, campaign_type, campaign_name
),
unpivoted AS (
  SELECT campaign_name,campaign_date AS "Date", 'APT' AS "Geo", campaign_type, APT AS metric FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Maha', campaign_type, Maha FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Karnataka', campaign_type, Karnataka FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Delhi_UP_H', campaign_type, Delhi_UP_H FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Tamil_Nadu', campaign_type, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Gujarat', campaign_type, Gujarat FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'West_Bengal', campaign_type, West_Bengal FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'PB_HP_JK', campaign_type, PB_HP_JK FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Rajasthan', campaign_type, Rajasthan FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Kerala', campaign_type, Kerala FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'MP', campaign_type, MP FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'Odisha', campaign_type, Odisha FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'NE', campaign_type, NE FROM base
  UNION ALL SELECT campaign_name,campaign_date, 'BiharJ', campaign_type, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE
      WHEN campaign_type = 'SEARCH' and campaign_name ILIKE '%brand%' THEN 'google_search_brand'
      WHEN campaign_type = 'SEARCH' and campaign_name not ILIKE '%brand%' THEN 'google_search_non_brand'
	    WHEN campaign_type = 'DEMAND_GEN' and campaign_name ILIKE '%video%' THEN 'google_dg_video'
      WHEN campaign_type = 'DEMAND_GEN' and campaign_name not ILIKE '%video%' THEN 'google_dg_non_video'
      else 'NA'
    END AS google_search,
    CASE 
      WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
      WHEN campaign_type = 'VIDEO' then 'VIDEO'
      WHEN campaign_type = 'SEARCH' then 'SEARCH'
      WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
      WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
      WHEN campaign_type = 'MULTI_CHANNEL' then 'MULTI_CHANNEL'
      WHEN campaign_type = 'DISPLAY' then 'DISPLAY'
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
  COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS Google_SHOPPING,
  COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS Google_others,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_brand' THEN metric ELSE 0 END), 0) AS Google_search_brand,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_non_brand' THEN metric ELSE 0 END), 0) AS Google_search_non_brand,
  COALESCE(SUM(CASE WHEN google_search = 'google_dg_video' THEN metric ELSE 0 END), 0) AS Google_dg_video,
  COALESCE(SUM(CASE WHEN google_search = 'google_dg_non_video' THEN metric ELSE 0 END), 0) AS Google_dg_non_video,
  sum(metric) as Google_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS_ALL_MP_2 as (
WITH base AS (
  SELECT 
    marketplace,
    order_date,
    sku_name,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) = 'KARNATAKA'), 0) AS Karnataka,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('UTTARAKHAND', 'UTTAR PRADESH','DELHI','HARYANA')), 0) AS Delhi_UP_H,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('GUJARAT', 'DAMAN AND DIU')), 0) AS Gujarat,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) = 'WEST BENGAL'), 0) AS West_Bengal,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) = 'RAJASTHAN'), 0) AS Rajasthan,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) = 'KERALA'), 0) AS Kerala,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) = 'ODISHA'), 0) AS Odisha,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('TELANGANA', 'ANDRA PRADESH', 'ANDHRA PRADESH')), 0) AS APT,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('CHATTISGARH', 'MADHYA PRADESH')), 0) AS MP,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('CHANDIGARH', 'PUNJAB','JAMMU & KASHMIR','HIMACHAL PRADESH')), 0) AS PB_HP_JK,
    COALESCE(SUM(total_qty) FILTER (WHERE TRIM(state) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'MIZORAM', 'SIKKIM', 'NAGALAND')), 0) AS NE
  FROM renee_orders.renee_all_market_orders_may2025_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date, sku_name, marketplace
),
unpivoted AS (
  SELECT marketplace, order_date AS "Date", 'APT' AS "Geo", sku_name, APT AS metric FROM base
  UNION ALL SELECT marketplace, order_date, 'Maha', sku_name, Maha FROM base
  UNION ALL SELECT marketplace, order_date, 'Karnataka', sku_name, Karnataka FROM base
  UNION ALL SELECT marketplace, order_date, 'Delhi_UP_H', sku_name, Delhi_UP_H FROM base
  UNION ALL SELECT marketplace, order_date, 'Tamil_Nadu', sku_name, Tamil_Nadu FROM base
  UNION ALL SELECT marketplace, order_date, 'Gujarat', sku_name, Gujarat FROM base
  UNION ALL SELECT marketplace, order_date, 'West_Bengal', sku_name, West_Bengal FROM base
  UNION ALL SELECT marketplace, order_date, 'PB_HP_JK', sku_name, PB_HP_JK FROM base
  UNION ALL SELECT marketplace, order_date, 'Rajasthan', sku_name, Rajasthan FROM base
  UNION ALL SELECT marketplace, order_date, 'Kerala', sku_name, Kerala FROM base
  UNION ALL SELECT marketplace, order_date, 'MP', sku_name, MP FROM base
  UNION ALL SELECT marketplace, order_date, 'Odisha', sku_name, Odisha FROM base
  UNION ALL SELECT marketplace, order_date, 'NE', sku_name, NE FROM base
  UNION ALL SELECT marketplace, order_date, 'BiharJ', sku_name, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    marketplace,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON'  THEN metric ELSE 0 END), 0) AS AMAZON_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET'  THEN metric ELSE 0 END), 0) AS BIGBASKET_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'BLINKIT'  THEN metric ELSE 0 END), 0) AS BLINKIT_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART'  THEN metric ELSE 0 END), 0) AS FLIPKART_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO'  THEN metric ELSE 0 END), 0) AS MEESHO_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA'  THEN metric ELSE 0 END), 0) AS MYNTRA_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA'  THEN metric ELSE 0 END), 0) AS NYKAA_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C'  THEN metric ELSE 0 END), 0) AS OTHER_B2C_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE'  THEN metric ELSE 0 END), 0) AS PURPLLE_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE'  THEN metric ELSE 0 END), 0) AS RELIANCE_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'SWIGGY'  THEN metric ELSE 0 END), 0) AS SWIGGY_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE'  THEN metric ELSE 0 END), 0) AS WEBSITE_orders,
  COALESCE(SUM(CASE WHEN marketplace = 'ZEPTO'  THEN metric ELSE 0 END), 0) AS ZEPTO_orders
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

create table DS_D2C_COSMETICS_2 as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry','Pondicherry', 'Tamilnadu')), 0) AS Tamil_Nadu,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli', 'Dadra & Nagar Haveli', 'Daman and Diu', 'Daman & Diu')), 0) AS Gujarat,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Kerala'), 0) AS Kerala,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra', 'orlem market')), 0) AS Maha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Assam', 'Megalaya', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM renee_orders.renee_d2c_cosmetics_orders_jan2023_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_or_return = 'order' and orders != '0'
  GROUP BY order_date, product_title
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi_UP_H', product_title, Delhi_UP_H FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PB_HP_JK', product_title, PB_HP_JK FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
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
  sum(metric) as d2c_cosmetics
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create table DS_D2C_PRINCESS_2 as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
     COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry','Pondicherry', 'Tamilnadu')), 0) AS Tamil_Nadu,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli', 'Dadra & Nagar Haveli', 'Daman and Diu', 'Daman & Diu')), 0) AS Gujarat,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Kerala'), 0) AS Kerala,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra', 'orlem market')), 0) AS Maha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Assam', 'Megalaya', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM renee_orders.renee_d2c_princess_orders_jan2023_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and order_or_return = 'order' and orders != '0'
  GROUP BY order_date, product_title
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi_UP_H', product_title, Delhi_UP_H FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PB_HP_JK', product_title, PB_HP_JK FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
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
  sum(metric) as D2C_Y_princess_Princess
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS_DISCOUNT_2 as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'KARNATAKA'), 0) AS Karnataka,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('UTTARAKHAND', 'UTTAR PRADESH','DELHI','HARYANA')), 0) AS Delhi_UP_H,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('TAMIL NADU', 'PUDUCHERRY')), 0) AS Tamil_Nadu,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('GUJARAT', 'THE DADRA AND NAGAR HAVELI AND DAMAN AND DIU')), 0) AS Gujarat,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'WEST BENGAL'), 0) AS West_Bengal,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'RAJASTHAN'), 0) AS Rajasthan,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'KERALA'), 0) AS Kerala,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'ODISHA'), 0) AS Odisha,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('TELANGANA', 'ANDHRA PRADESH')), 0) AS APT,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('CHHATTISGARH', 'MADHYA PRADESH')), 0) AS MP,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('CHANDIGARH', 'PUNJAB','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS PB_HP_JK,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 
    'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM', 'ANDAMAN AND NICOBAR ISLANDS')), 0) AS NE
  FROM renee_orders.renee_sales_discount_marketing
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31'
  GROUP BY order_date, product_title
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi_UP_H', product_title, Delhi_UP_H FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PB_HP_JK', product_title, PB_HP_JK FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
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
  sum(metric) as discounts
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);





create view DS_DA_2 as (
  SELECT order_date as "Date",sum(orders) as OTH_Y_DailyAlliance
  FROM renee_orders.renee_daily_alliance_may2024_jul2025
  where order_date between '2024-01-01' and '2025-08-31'
  GROUP BY "Date"
  ORDER BY "Date"
);


create view DS_website_affiliates_2 as (
  select campaign_date as "Date",
  sum(website_affiliates) as OTH_NMD_DailyAlliance,
  sum(amazon_total_spend) as AMAZON_NMD_AmazonAds,
  sum(flipkart_total_spend) as FLIPKART_NMD_FlipkartAds
  FROM renee_other_ads.renee_ads_data
  where campaign_date between '2024-01-01' and '2025-08-31'
  GROUP BY "Date"
  ORDER BY "Date"
);


create view DS_google_nogeo_2 as (with categorized as(SELECT 
	campaign_date as "Date",
    CASE
      WHEN campaign_type = 'SEARCH' and campaign_name ILIKE '%brand%' THEN 'google_search_brand'
      WHEN campaign_type = 'SEARCH' and campaign_name not ILIKE '%brand%' THEN 'google_search_non_brand'
	  WHEN campaign_type = 'DEMAND_GEN' and campaign_name ILIKE '%video%' THEN 'google_dg_video'
      WHEN campaign_type = 'DEMAND_GEN' and campaign_name not ILIKE '%video%' THEN 'google_dg_non_video'
      else 'NA'
    END AS google_search,
    CASE 
      WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
      WHEN campaign_type = 'VIDEO' then 'VIDEO'
      WHEN campaign_type = 'SEARCH' then 'SEARCH'
      WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
      WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
      WHEN campaign_type = 'MULTI_CHANNEL' then 'MULTI_CHANNEL'
      WHEN campaign_type = 'DISPLAY' then 'DISPLAY'
      ELSE 'others'
    END AS campaign_group,
    spend as metric
  FROM renee_gads.renee_gads_cmp_geo_2022_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-08-31' and (geo_state is null and geo_region = 'India Urban'))
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS Google_Demand_gen_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'DISPLAY' THEN metric ELSE 0 END), 0) AS Google_DISPLAY_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'MULTI_CHANNEL' THEN metric ELSE 0 END), 0) AS Google_UAC_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS Google_Perf_Max_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS Google_Search_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS Google_SHOPPING_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS Google_others_national,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_brand' THEN metric ELSE 0 END), 0) AS Google_search_brand_national,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_non_brand' THEN metric ELSE 0 END), 0) AS Google_search_non_brand_national,
  COALESCE(SUM(CASE WHEN google_search = 'google_dg_video' THEN metric ELSE 0 END), 0) AS Google_dg_video_national,
  COALESCE(SUM(CASE WHEN google_search = 'google_dg_non_video' THEN metric ELSE 0 END), 0) AS Google_dg_non_video_national,
  sum(metric) as Google_all_national
FROM categorized
GROUP BY "Date"
ORDER BY "Date");

create view DS_all_mp_nogeo_2 as (with categorized as(SELECT 
    order_date as "Date",
    marketplace,
    total_qty as metric
  FROM renee_orders.renee_all_market_orders_may2025_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-08-31' and (state is null or state = '0'))
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON'  THEN metric ELSE 0 END), 0) AS AMAZON_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET'  THEN metric ELSE 0 END), 0) AS BIGBASKET_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BLINKIT'  THEN metric ELSE 0 END), 0) AS BLINKIT_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART'  THEN metric ELSE 0 END), 0) AS FLIPKART_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO'  THEN metric ELSE 0 END), 0) AS MEESHO_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA'  THEN metric ELSE 0 END), 0) AS MYNTRA_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA'  THEN metric ELSE 0 END), 0) AS NYKAA_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C'  THEN metric ELSE 0 END), 0) AS OTHER_B2C_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE'  THEN metric ELSE 0 END), 0) AS PURPLLE_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE'  THEN metric ELSE 0 END), 0) AS RELIANCE_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'SWIGGY'  THEN metric ELSE 0 END), 0) AS SWIGGY_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE'  THEN metric ELSE 0 END), 0) AS WEBSITE_orders_national,
  COALESCE(SUM(CASE WHEN marketplace = 'ZEPTO'  THEN metric ELSE 0 END), 0) AS ZEPTO_orders_national
FROM categorized
GROUP BY "Date"
ORDER BY "Date");

create view DS_blinkit_2 as (
  select campaign_date as "Date",
  sum(spend) as blinkit_spend
  FROM renee_other_ads."renee.blinkit_jan2025_aug2025"
  where campaign_date between '2024-01-01' and '2025-08-31'
  GROUP BY "Date"
  ORDER BY "Date"
);

create view DS_swiggy_2 as (
  select campaign_date as "Date",
  sum(spend) as swiggy_spend
  from renee_other_ads.renee_swiggy_jan2025_aug2025
  where campaign_date between '2024-01-01' and '2025-08-31'
  GROUP BY "Date"
  ORDER BY "Date"
);

create view DS_zepto_2 as (
  select date as "Date",
  sum(spend) as zepto_spend
  FROM renee_other_ads.renee_zepto_jan2025_nov2025
  where date between '2024-01-01' and '2025-08-31'
  GROUP BY "Date"
  ORDER BY "Date"
);



