create view DS1 as (
WITH base AS (
  SELECT 
    campaign_date,
    ad_name,objective,region,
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
  FROM nveda_fb_ads.nveda_fb_ad_dims_measures_2024_jun2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-06-30'
  GROUP BY campaign_date, ad_name, objective, region
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", ad_name,objective,region, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', ad_name,objective,region, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', ad_name,objective,region, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi', ad_name,objective,region, Delhi FROM base
  UNION ALL SELECT campaign_date, 'UPUtk', ad_name,objective,region, UPUtk FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', ad_name,objective,region, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', ad_name,objective,region, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'Haryana', ad_name,objective,region, Haryana FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', ad_name,objective,region, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PbC', ad_name,objective,region, PbC FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', ad_name,objective,region, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', ad_name,objective,region, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', ad_name,objective,region, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', ad_name,objective,region, Odisha FROM base
  UNION ALL SELECT campaign_date, 'Himachal_Pradesh', ad_name,objective,region, Himachal_Pradesh FROM base
  UNION ALL SELECT campaign_date, 'NE', ad_name,objective,region, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', ad_name,objective,region, BiharJ FROM base
  UNION ALL SELECT campaign_date, 'JKashmir', ad_name,objective,region, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
	    WHEN ad_name ilike '%Calcium%' or ad_name ilike '%Magnesium%' or ad_name ilike '%Zinc%' or 
      ad_name ilike '%Vit D3%' or ad_name ilike '%Vit B 12 Tablets%' THEN 'Calcium_Complex'
      WHEN ad_name ilike '%Multi Product%' THEN 'Multi_Product'
      WHEN ad_name ilike '%Joint Support%' or ad_name ilike '%JS%' THEN 'Joint_Support'
      WHEN ad_name ilike '%PCOD%' THEN 'Ayurvedic'
      WHEN ad_name ilike '%Omega%' THEN 'Omega-3_Fish_Oil'
      WHEN ad_name ilike '%Sugar Management%' or ad_name ilike '%SMB%' THEN 'Ayurvedic'
      WHEN ad_name ilike '%B Capsules%' or ad_name ilike '%B - CAPS%' OR ad_name ILIKE '%shilajit%' OR 
      ad_name ILIKE '%ashwagandha%' OR ad_name ILIKE '%testoblaze%' THEN 'Ayurvedic'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'Calcium_Complex' THEN metric ELSE 0 END), 0) AS Meta_Calcium_Complex,
  COALESCE(SUM(CASE WHEN campaign_group = 'Multi_Product' THEN metric ELSE 0 END), 0) AS Meta_Multi_Product,
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN metric ELSE 0 END), 0) AS Meta_Joint_Support,
  COALESCE(SUM(CASE WHEN campaign_group = 'Ayurvedic' THEN metric ELSE 0 END), 0) AS Meta_Ayurvedic,
  COALESCE(SUM(CASE WHEN campaign_group = 'Omega-3_Fish_Oil' THEN metric ELSE 0 END), 0) AS Meta_Omega_3_Fish_Oil,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS Meta_unmapped
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS2 as (
WITH base AS (
  SELECT 
    campaign_date,
    campaign_type,
    campaign_name,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Delhi'), 0) AS Delhi,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Gujarat', 'Dadra and Nagar Haveli and Daman and Diu', 'Daman and Diu')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Jammu and Kashmir'), 0) AS JKashmir,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Chandigarh', 'Punjab')), 0) AS PbC,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Nagaland', 'Sikkim', 'Mizoram')), 0) AS NE
  FROM nveda_gads.nveda_gads_cmp_geo_2022_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-06-30'
  GROUP BY campaign_date, campaign_type, campaign_name
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_type, campaign_name, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', campaign_type, campaign_name, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', campaign_type, campaign_name, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi', campaign_type, campaign_name, Delhi FROM base
  UNION ALL SELECT campaign_date, 'UPUtk', campaign_type, campaign_name, UPUtk FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_type, campaign_name, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', campaign_type, campaign_name, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'Haryana', campaign_type, campaign_name, Haryana FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign_type, campaign_name, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PbC', campaign_type, campaign_name, PbC FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign_type, campaign_name, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', campaign_type, campaign_name, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', campaign_type, campaign_name, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', campaign_type, campaign_name, Odisha FROM base
  UNION ALL SELECT campaign_date, 'Himachal_Pradesh', campaign_type, campaign_name, Himachal_Pradesh FROM base
  UNION ALL SELECT campaign_date, 'NE', campaign_type, campaign_name, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', campaign_type, campaign_name, BiharJ FROM base
  UNION ALL SELECT campaign_date, 'JKashmir', campaign_type, campaign_name, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
    WHEN campaign_name ilike '%Joint Support%' or campaign_name ilike '%Joint_Support%' or 
	  campaign_name ilike '%JointSupport%' or campaign_name ilike '%JS%' THEN 'Joint_Support'
    else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN metric ELSE 0 END), 0) AS Google_Joint_Support_regional,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS Google_unmapped_cmp_grp_regional
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS3 as (
WITH base AS (
  SELECT 
    campaign_date,
    campaign_type,
    campaign_name,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Delhi'), 0) AS Delhi,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Gujarat', 'Dadra and Nagar Haveli and Daman and Diu', 'Daman and Diu')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Jammu and Kashmir'), 0) AS JKashmir,
    COALESCE(SUM(spend) FILTER (WHERE geo_region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Chandigarh', 'Punjab')), 0) AS PbC,
    COALESCE(SUM(spend) FILTER (WHERE geo_region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Nagaland', 'Sikkim', 'Mizoram')), 0) AS NE
  FROM nveda_gads.nveda_gads_cmp_geo_2022_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-06-30'
  GROUP BY campaign_date, campaign_type, campaign_name
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_type, campaign_name, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', campaign_type, campaign_name, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', campaign_type, campaign_name, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi', campaign_type, campaign_name, Delhi FROM base
  UNION ALL SELECT campaign_date, 'UPUtk', campaign_type, campaign_name, UPUtk FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_type, campaign_name, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', campaign_type, campaign_name, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'Haryana', campaign_type, campaign_name, Haryana FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign_type, campaign_name, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PbC', campaign_type, campaign_name, PbC FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign_type, campaign_name, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', campaign_type, campaign_name, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', campaign_type, campaign_name, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', campaign_type, campaign_name, Odisha FROM base
  UNION ALL SELECT campaign_date, 'Himachal_Pradesh', campaign_type, campaign_name, Himachal_Pradesh FROM base
  UNION ALL SELECT campaign_date, 'NE', campaign_type, campaign_name, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', campaign_type, campaign_name, BiharJ FROM base
  UNION ALL SELECT campaign_date, 'JKashmir', campaign_type, campaign_name, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN campaign_type = 'PERFORMANCE_MAX' THEN 'g_perf_max'
      else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'g_perf_max' THEN metric ELSE 0 END), 0) AS Google_Perf_Max_regional,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS Google_unmapped_cmp_type_regional
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

create view DS4 as (
WITH base AS (
  SELECT 
    order_date,
    itemname,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'KARNATAKA'), 0) AS Karnataka,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'DELHI'), 0) AS Delhi,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('GUJARAT', 'DAMAN & DIU')), 0) AS Gujarat,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'HARYANA'), 0) AS Haryana,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'WEST BENGAL'), 0) AS West_Bengal,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'RAJASTHAN'), 0) AS Rajasthan,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'KERALA'), 0) AS Kerala,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'ODISHA'), 0) AS Odisha,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'HIMACHAL PRADESH'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename = 'JAMMU & KASHMIR'), 0) AS JKashmir,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('TELANGANA', 'ANDRA PRADESH', 'ANDHRA PRADESH')), 0) AS APT,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('CHATTISGARH', 'MADHYA PRADESH')), 0) AS MP,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('UTTARAKHAND', 'UTTAR PRADESH')), 0) AS UPUtk,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('CHANDIGARH', 'PUNJAB')), 0) AS PbC,
    COALESCE(SUM(orderquantity) FILTER (WHERE statename IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'MIZORAM', 'SIKKIM', 'NAGALAND')), 0) AS NE
  FROM nveda_orders.nveda_amzn_orders
  WHERE order_date BETWEEN '2024-01-01' AND '2025-06-30'
  GROUP BY order_date, itemname
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", itemname, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', itemname, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', itemname, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi', itemname, Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk', itemname, UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', itemname, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', itemname, Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana', itemname, Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal', itemname, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC', itemname, PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan', itemname, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', itemname, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', itemname, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', itemname, Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh', itemname, Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE', itemname, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', itemname, BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir', itemname, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN itemname ilike '%Nveda Calcium%' or itemname ilike '%Magnesium%' or itemname ilike '%Zinc%' or 
      itemname ilike '%Vit D3%' or itemname ilike '%Vit B 12 Tablets%' THEN 'Calcium_Complex'
      WHEN itemname ilike '%Multi Product%' THEN 'Multi_Product'
      WHEN itemname ilike '%Joint Support%' or itemname ilike '%JS%' THEN 'Joint_Support'
      WHEN itemname ilike '%PCOD Care%' THEN 'Ayurvedic'
      WHEN itemname ilike '%Omega%' THEN 'Omega-3_Fish_Oil'
      WHEN itemname ilike '%Sugar Management%' or itemname ilike '%Balance%' THEN 'Ayurvedic'
      WHEN itemname ilike '%B Capsules%'  or itemname ilike '%Shilajit%'  or itemname ilike '%Testoblaze%'  
      or itemname ilike '%Ashwagandha%' or itemname ilike '%BP%' THEN 'Ayurvedic'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)

SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'Calcium_Complex' THEN metric ELSE 0 END), 0) AS amzn_orders_Calcium_Complex,
  COALESCE(SUM(CASE WHEN campaign_group = 'Multi_Product' THEN metric ELSE 0 END), 0) AS amzn_orders_Multi_Product,
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN metric ELSE 0 END), 0) AS amzn_orders_Joint_Support,
  COALESCE(SUM(CASE WHEN campaign_group = 'Ayurvedic' THEN metric ELSE 0 END), 0) AS amzn_orders_Ayurvedic,
  COALESCE(SUM(CASE WHEN campaign_group = 'Omega-3_Fish_Oil' THEN metric ELSE 0 END), 0) AS amzn_orders_Omega_3_Fish_Oil,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS amzn_orders_unmapped
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

create view DS5 as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Delhi','New Delhi')), 0) AS Delhi,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry','Pondicherry', 'Tamilnadu')), 0) AS Tamil_Nadu,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli', 'Dadra & Nagar Haveli', 'Daman and Diu', 'Daman & Diu')), 0) AS Gujarat,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region = 'Haryana'), 0) AS Haryana,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region = 'Kerala'), 0) AS Kerala,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Jammu and Kashmir', 'Jammu & Kashmir', 'Ladakh','JAMMU & KASHMIR')), 0) AS JKashmir,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra', 'orlem market')), 0) AS Maha,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Chandigarh', 'Punjab')), 0) AS PbC,
    COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE shipping_region IN ('Assam', 'Megalaya', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM nveda_orders.nveda_d2c_orders_jan2023_jul2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-06-30' and orders != '0'
  GROUP BY order_date, product_title
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi', product_title, Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk', product_title, UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana', product_title, Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC', product_title, PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh', product_title, Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir', product_title, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN product_title ilike '%Calcium%' or product_title ilike '%Magnesium%' or product_title ilike '%Zinc%' or 
      product_title ilike '%Vit D3%' or product_title ilike '%Vit B 12 Tablets%' THEN 'Calcium_Complex'
      WHEN product_title ilike '%Multi Product%' THEN 'Multi_Product'
      WHEN product_title ilike '%Joint Support%' THEN 'Joint_Support'
      WHEN product_title ilike '%PCOD%' THEN 'Ayurvedic'
      WHEN product_title ilike '%Omega%' THEN 'Omega-3_Fish_Oil'
      WHEN product_title ilike '%Sugar Management%' or product_title ilike '%SMB%' THEN 'Ayurvedic'
      WHEN product_title ilike '%B Capsules%' or product_title ilike '%BP%' THEN 'Ayurvedic'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)

SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'Calcium_Complex' THEN metric ELSE 0 END), 0) AS d2c_orders_Calcium_Complex,
  COALESCE(SUM(CASE WHEN campaign_group = 'Multi_Product' THEN metric ELSE 0 END), 0) AS d2c_orders_Multi_Product,
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN metric ELSE 0 END), 0) AS d2c_orders_Joint_Support,
  COALESCE(SUM(CASE WHEN campaign_group = 'Ayurvedic' THEN metric ELSE 0 END), 0) AS d2c_orders_Ayurvedic,
  COALESCE(SUM(CASE WHEN campaign_group = 'Omega-3_Fish_Oil' THEN metric ELSE 0 END), 0) AS d2c_orders_Omega_3_Fish_Oil,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS d2c_orders_unmapped
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

create view DS6 as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Delhi','New Delhi')), 0) AS Delhi,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry','Pondicherry', 'Tamilnadu')), 0) AS Tamil_Nadu,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli', 'Dadra & Nagar Haveli', 'Daman and Diu', 'Daman & Diu')), 0) AS Gujarat,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Jammu and Kashmir', 'Jammu & Kashmir', 'Ladakh','JAMMU & KASHMIR')), 0) AS JKashmir,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra', 'orlem market')), 0) AS Maha,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Chandigarh', 'Punjab')), 0) AS PbC,
    COALESCE(SUM(gross_sales) FILTER (WHERE shipping_region IN ('Assam', 'Megalaya', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM nveda_orders.nveda_d2c_orders_jan2023_jul2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-06-30' and orders != '0'
  GROUP BY order_date, product_title
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi', product_title, Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk', product_title, UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana', product_title, Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC', product_title, PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh', product_title, Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir', product_title, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN product_title ilike '%Calcium%' or product_title ilike '%Magnesium%' or product_title ilike '%Zinc%' or 
      product_title ilike '%Vit D3%' or product_title ilike '%Vit B 12 Tablets%' THEN 'Calcium_Complex'
      WHEN product_title ilike '%Multi Product%' THEN 'Multi_Product'
      WHEN product_title ilike '%Joint Support%' THEN 'Joint_Support'
      WHEN product_title ilike '%PCOD%' THEN 'Ayurvedic'
      WHEN product_title ilike '%Omega%' THEN 'Omega-3_Fish_Oil'
      WHEN product_title ilike '%Sugar Management%' or product_title ilike '%SMB%' THEN 'Ayurvedic'
      WHEN product_title ilike '%B Capsules%' or product_title ilike '%BP%' THEN 'Ayurvedic'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)

SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'Calcium_Complex' THEN metric ELSE 0 END), 0) AS d2c_orders_Calcium_Complex,
  COALESCE(SUM(CASE WHEN campaign_group = 'Multi_Product' THEN metric ELSE 0 END), 0) AS d2c_orders_Multi_Product,
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN metric ELSE 0 END), 0) AS d2c_orders_Joint_Support,
  COALESCE(SUM(CASE WHEN campaign_group = 'Ayurvedic' THEN metric ELSE 0 END), 0) AS d2c_orders_Ayurvedic,
  COALESCE(SUM(CASE WHEN campaign_group = 'Omega-3_Fish_Oil' THEN metric ELSE 0 END), 0) AS d2c_orders_Omega_3_Fish_Oil,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS d2c_orders_unmapped
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS7 as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Delhi','New Delhi')), 0) AS Delhi,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry','Pondicherry', 'Tamilnadu')), 0) AS Tamil_Nadu,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli', 'Dadra & Nagar Haveli', 'Daman and Diu', 'Daman & Diu')), 0) AS Gujarat,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region = 'Haryana'), 0) AS Haryana,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Jammu and Kashmir', 'Jammu & Kashmir', 'Ladakh','JAMMU & KASHMIR')), 0) AS JKashmir,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region = 'Himachal Pradesh'), 0) AS Himachal_Pradesh,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra', 'orlem market')), 0) AS Maha,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh')), 0) AS UPUtk,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Chandigarh', 'Punjab')), 0) AS PbC,
    COALESCE(SUM(net_sales) FILTER (WHERE shipping_region IN ('Assam', 'Megalaya', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM nveda_orders.nveda_d2c_orders_jan2023_jul2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-06-30' and orders != '0'
  GROUP BY order_date, product_title
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi', product_title, Delhi FROM base
  UNION ALL SELECT order_date, 'UPUtk', product_title, UPUtk FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'Haryana', product_title, Haryana FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PbC', product_title, PbC FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'Himachal_Pradesh', product_title, Himachal_Pradesh FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
  UNION ALL SELECT order_date, 'JKashmir', product_title, JKashmir FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN product_title ilike '%Calcium%' or product_title ilike '%Magnesium%' or product_title ilike '%Zinc%' or 
      product_title ilike '%Vit D3%' or product_title ilike '%Vit B 12 Tablets%' THEN 'Calcium_Complex'
      WHEN product_title ilike '%Multi Product%' THEN 'Multi_Product'
      WHEN product_title ilike '%Joint Support%' THEN 'Joint_Support'
      WHEN product_title ilike '%PCOD%' THEN 'Ayurvedic'
      WHEN product_title ilike '%Omega%' THEN 'Omega-3_Fish_Oil'
      WHEN product_title ilike '%Sugar Management%' or product_title ilike '%SMB%' THEN 'Ayurvedic'
      WHEN product_title ilike '%B Capsules%' or product_title ilike '%BP%' THEN 'Ayurvedic'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)

SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'Calcium_Complex' THEN metric ELSE 0 END), 0) AS d2c_orders_Calcium_Complex,
  COALESCE(SUM(CASE WHEN campaign_group = 'Multi_Product' THEN metric ELSE 0 END), 0) AS d2c_orders_Multi_Product,
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN metric ELSE 0 END), 0) AS d2c_orders_Joint_Support,
  COALESCE(SUM(CASE WHEN campaign_group = 'Ayurvedic' THEN metric ELSE 0 END), 0) AS d2c_orders_Ayurvedic,
  COALESCE(SUM(CASE WHEN campaign_group = 'Omega-3_Fish_Oil' THEN metric ELSE 0 END), 0) AS d2c_orders_Omega_3_Fish_Oil,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS d2c_orders_unmapped
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);


create view DS8 as (with categorized as(SELECT 
    campaign_date,campaign_name,campaign_type,
    CASE 
      WHEN campaign_name ilike '%Joint Support%' or campaign_name ilike '%Joint_Support%' or 
	    campaign_name ilike '%JointSupport%' or campaign_name ilike '%JS%' THEN 'Joint_Support'
      else 'others_unmapped'
    END AS campaign_group,
    spend
  FROM nveda_gads.nveda_gads_cmp_geo_2022_2025
  where campaign_date between '2024-01-01' and '2025-06-30' and (geo_region = 'India Urban' or geo_region is null))
SELECT 
  campaign_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN spend ELSE 0 END), 0) AS Google_Joint_Support_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN spend ELSE 0 END), 0) AS Google_unmapped_cmp_grp_national
FROM categorized
GROUP BY campaign_date
ORDER BY campaign_date);

create view DS9 as (with categorized as(SELECT 
    campaign_date,campaign_name,campaign_type,
    CASE 
      WHEN campaign_type = 'PERFORMANCE_MAX' THEN 'g_perf_max'
      WHEN campaign_type = 'SHOPPING' THEN 'g_shopping'
      WHEN campaign_type = 'DEMAND_GEN' THEN 'g_dem_gen'
      else 'others_unmapped'
    END AS campaign_group,
    spend
  FROM nveda_gads.nveda_gads_cmp_geo_2022_2025
  where campaign_date between '2024-01-01' and '2025-06-30' and (geo_region = 'India Urban' or geo_region is null))
SELECT 
  campaign_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'g_perf_max' THEN spend ELSE 0 END), 0) AS Google_Perf_Max_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'g_shopping' THEN spend ELSE 0 END), 0) AS Google_Shopping_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'g_dem_gen' THEN spend ELSE 0 END), 0) AS Google_Dem_Gen_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN spend ELSE 0 END), 0) AS Google_unmapped_cmp_grp_national
FROM categorized
GROUP BY campaign_date
ORDER BY campaign_date);



create view DS10 as (with categorized as(SELECT 
    campaign_date,
    CASE 
	    when campaign_name ilike '%BloodPressure%' THEN 'Ayurvedic'
        when campaign_name ilike '%Calcium%' THEN 'Calcium_Complex'
        when campaign_name ilike '%Omega%' or campaign_name ilike '%O3%' THEN 'Omega-3_Fish_Oil'
        when campaign_name ilike '%PCOS%' or campaign_name ilike '%PCOD%' or campaign_name ilike '%SMB%' THEN 'Ayurvedic'
        when (campaign_name ilike '%Joint%' and campaign_name ilike '%Support%') or campaign_name ilike '%JS%' THEN 'Joint_Support'
	else 'other_unmapped'
	END AS campaign_group,
    spend
  FROM nveda_other_ads.nveda_amzn_cmp_oct2024_jul2025
  where campaign_date between '2024-01-01' and '2025-06-30')
SELECT 
  campaign_date as "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'Calcium_Complex' THEN spend ELSE 0 END), 0) AS amzn_ads_Calcium_Complex,
  COALESCE(SUM(CASE WHEN campaign_group = 'Joint_Support' THEN spend ELSE 0 END), 0) AS amzn_ads_Joint_Support,
  COALESCE(SUM(CASE WHEN campaign_group = 'Ayurvedic' THEN spend ELSE 0 END), 0) AS amzn_ads_Ayurvedic,
  COALESCE(SUM(CASE WHEN campaign_group = 'Omega-3_Fish_Oil' THEN spend ELSE 0 END), 0) AS amzn_ads_Omega_3_Fish_Oil,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN spend ELSE 0 END), 0) AS amzn_ads_unmapped
FROM categorized
GROUP BY campaign_date
ORDER BY campaign_date);



