  create table DS6_BLINKIT_orders as (
  WITH base AS (
    SELECT 
      date as order_date, category1,subcategory,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and platform = 'Blinkit'
    GROUP BY date, category1,subcategory
  ),unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category1,subcategory, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category1,subcategory, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category1,subcategory, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category1,subcategory, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category1,subcategory, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category1,subcategory, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category1,subcategory, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category1,subcategory, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category1,subcategory, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category1,subcategory, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category1,subcategory, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category1,subcategory, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category1,subcategory, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category1,subcategory, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_CHIPS_AND_WAFERS",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_NAMKEEN_SNACKS",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_INDIAN_SWEETS",
COALESCE(SUM(CASE WHEN category1 in ('Others','Gift Box') THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_OTHERS",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__BANANA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__POTATO_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_NAMKEEN_SNACKS__MURUKKU",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_NAMKEEN_SNACKS__MIXTURE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__CHIKKI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__MYSOREPAK",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__BURFI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__LADDU",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__OTHERS_UNMAPPED",

-- Bhujia & Mixtures
COALESCE(SUM(CASE WHEN category1 in ('Others','Gift Box') THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_OTHERS__OTHERS_UNMAPPED",

COALESCE(SUM(metric), 0) AS "TOTAL_BLINKIT_Y_ALL"

from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


  create table DS7_INSTAMART as (
  WITH base AS (
    SELECT 
      date as order_date, category1,subcategory,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and platform = 'Instamart'
    GROUP BY date, category1,subcategory
  ),unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category1,subcategory, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category1,subcategory, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category1,subcategory, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category1,subcategory, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category1,subcategory, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category1,subcategory, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category1,subcategory, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category1,subcategory, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category1,subcategory, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category1,subcategory, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category1,subcategory, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category1,subcategory, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category1,subcategory, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category1,subcategory, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_CHIPS_AND_WAFERS",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_NAMKEEN_SNACKS",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_INDIAN_SWEETS",
COALESCE(SUM(CASE WHEN category1 in ('Others','Festive Hampers','Beverages') THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_OTHERS",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__BANANA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__POTATO_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_NAMKEEN_SNACKS__MURUKKU",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_NAMKEEN_SNACKS__MIXTURE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__CHIKKI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__MYSOREPAK",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__BURFI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__LADDU",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__OTHERS_UNMAPPED",

-- Bhujia & Mixtures
COALESCE(SUM(CASE WHEN category1 in ('Others','Festive Hampers','Beverages') THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_OTHERS__OTHERS_UNMAPPED",

COALESCE(SUM(metric), 0) AS "TOTAL_INSTAMART_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



 create table DS8_ZEPTO as (
  WITH base AS (
    SELECT 
      date as order_date, category1,subcategory,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and platform = 'Zepto'
    GROUP BY date, category1,subcategory
  ),unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category1,subcategory, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category1,subcategory, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category1,subcategory, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category1,subcategory, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category1,subcategory, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category1,subcategory, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category1,subcategory, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category1,subcategory, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category1,subcategory, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category1,subcategory, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category1,subcategory, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category1,subcategory, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category1,subcategory, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category1,subcategory, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_CHIPS_AND_WAFERS",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_NAMKEEN_SNACKS",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_INDIAN_SWEETS",
COALESCE(SUM(CASE WHEN category1 in ('Others','Beverages') THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_OTHERS",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__BANANA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__POTATO_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_NAMKEEN_SNACKS__MURUKKU",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_NAMKEEN_SNACKS__MIXTURE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__CHIKKI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__MYSOREPAK",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__BURFI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__LADDU",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__OTHERS_UNMAPPED",

-- Bhujia & Mixtures
COALESCE(SUM(CASE WHEN category1 in ('Others','Beverages') AND subcategory in  ('others_unmapped','Coffee') THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_OTHERS__OTHERS_UNMAPPED",

COALESCE(SUM(metric), 0) AS "TOTAL_ZEPTO_Y_ALL"

from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


  create table DS11_BBNOW as (
  WITH base AS (
    SELECT 
      date as order_date, category1,subcategory,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(offtake_qty) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and platform = 'BBNow'
    GROUP BY date, category1,subcategory
  ),unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category1,subcategory, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha', category1,subcategory, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka', category1,subcategory, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H', category1,subcategory, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu', category1,subcategory, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat', category1,subcategory, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal', category1,subcategory, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan', category1,subcategory, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala', category1,subcategory, Kerala FROM base
    UNION ALL SELECT order_date, 'MP', category1,subcategory, MP FROM base
    UNION ALL SELECT order_date, 'Odisha', category1,subcategory, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK', category1,subcategory, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE', category1,subcategory, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ', category1,subcategory, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP10_BBNOW_Y_CHIPS_AND_WAFERS",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP10_BBNOW_Y_NAMKEEN_SNACKS",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP10_BBNOW_Y_INDIAN_SWEETS",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__BANANA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__POTATO_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_NAMKEEN_SNACKS__MURUKKU",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_NAMKEEN_SNACKS__MIXTURE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__CHIKKI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__MYSOREPAK",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__BURFI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__LADDU",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__OTHERS_UNMAPPED",


COALESCE(SUM(metric), 0) AS "TOTAL_BBNOW_Y_ALL"

from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


  create table DS10_AMAZON_VENDORS as (
  WITH base AS (
    SELECT 
      order_date::date as order_date,category1,subcategory,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM("item_orderedQuantity_amount") FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM skc_orders.skc_amazon_vendor_order_data 
    WHERE order_date::date BETWEEN '2025-01-01' AND '2026-06-30' 
    GROUP BY order_date::Date,category1,subcategory
  ),unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo",category1,subcategory, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category1,subcategory, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category1,subcategory, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category1,subcategory, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category1,subcategory, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category1,subcategory, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal',category1,subcategory, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category1,subcategory, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category1,subcategory, Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category1,subcategory, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category1,subcategory, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category1,subcategory, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE',category1,subcategory, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category1,subcategory, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP12_AMAZON_VENDORS_Y_CHIPS_AND_WAFERS",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP12_AMAZON_VENDORS_Y_NAMKEEN_SNACKS",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP12_AMAZON_VENDORS_Y_INDIAN_SWEETS",
COALESCE(SUM(CASE WHEN category1 = 'Others' THEN metric ELSE 0 END),0) AS "GRP12_AMAZON_VENDORS_Y_OTHERS",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_CHIPS_AND_WAFERS__BANANA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_CHIPS_AND_WAFERS__POTATO_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_NAMKEEN_SNACKS__MURUKKU",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_NAMKEEN_SNACKS__MIXTURE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_INDIAN_SWEETS__CHIKKI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_INDIAN_SWEETS__MYSOREPAK",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_INDIAN_SWEETS__BURFI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_INDIAN_SWEETS__LADDU",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_INDIAN_SWEETS__OTHERS_UNMAPPED",

-- Bhujia & Mixtures
COALESCE(SUM(CASE WHEN category1 in ('Others','others_unmapped') AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP13_AMAZON_VENDORS_Y_OTHERS__OTHERS_UNMAPPED",

COALESCE(SUM(metric), 0) AS "TOTAL_AMAZON_VENDORS_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

CREATE table public.DS4_INSTAMART_MD_ADS_nogeo AS (
 WITH base AS (
    SELECT 
	 metrics_date as "Date",campaign_name ,sum(total_budget_burnt ) as metric
    FROM skc_other_ads.skc_INSTAMART_ADS_feb2025_june2026
    WHERE metrics_date BETWEEN '2025-01-01' AND '2026-06-30'
    group by 1,2
  ),
  categorized AS (
    SELECT
    "Date",
    CASE
        WHEN campaign_name ILIKE '%chips%'
          OR campaign_name ILIKE '%tapioca%'
        THEN 'Chips & Wafers'

       

        WHEN campaign_name ILIKE '%snacks%'
          OR campaign_name ILIKE '%kodubale%'
          OR campaign_name ILIKE '%murukku%'
          OR campaign_name ILIKE '%pakoda%'
          OR campaign_name ILIKE '%mixture%'
          OR campaign_name ILIKE '%bhujia%'
        THEN 'Namkeen Snacks'

        WHEN campaign_name ILIKE '%chikki%'
          OR campaign_name ILIKE '%laddu%'
          OR campaign_name ILIKE '%sweet%'
          OR campaign_name ILIKE '%mysore pak%'
          OR campaign_name ILIKE '%mysorepak%'
        THEN 'Indian Sweets'

        ELSE 'Others'
    END AS campaign_group,
    metric
FROM base
  )
  SELECT
    "Date",
    COALESCE(SUM(CASE WHEN campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP14_INSTAMART_MD_ADS_CATEGORY_CHIPS_WAFERS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP14_INSTAMART_MD_ADS_CATEGORY_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP14_INSTAMART_MD_ADS_CATEGORY_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP14_INSTAMART_MD_ADS_CATEGORY_UNMAPPED_NOGEO",
    COALESCE(SUM(metric), 0) AS "TOTAL_INSTAMART_MD_ADS_ALL_NOGEO"
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
)
  

 CREATE table public.DS5_AMAZON_MD_ADS_nogeo AS (
 WITH base AS (
   select campaign_date as "Date",campaigns as campaign_name ,sum(spend) as metric  from skc_other_ads.skc_AMAZON_ADS_may2025_may2026 
	group by 1,2
	union all
	select campaign_date,campaign_name ,sum(spend ) as spend from skc_other_ads.skc_AMAZON_ADS_spend 
	where campaign_date  between '2026-06-01' and '2026-06-30'
	group by 1,2
--	order by 2 desc
  ),
  categorized AS (
    SELECT
    "Date",
    CASE
        WHEN campaign_name ILIKE '%chips%'
          OR campaign_name ILIKE '%tapioca%'
        THEN 'Chips & Wafers'


        WHEN campaign_name ILIKE '%snacks%'
          OR campaign_name ILIKE '%kodubale%'
          OR campaign_name ILIKE '%murukku%'
          OR campaign_name ILIKE '%pakoda%'
          OR campaign_name ILIKE '%namkeen%'
          OR campaign_name ILIKE '%mixture%'
          OR campaign_name ILIKE '%bhujia%'
        THEN 'Namkeen Snacks'

        WHEN campaign_name ILIKE '%chikki%'
          OR campaign_name ILIKE '%laddu%'
          OR campaign_name ILIKE '%sweet%'
          OR campaign_name ILIKE '%mysore pak%'
          OR campaign_name ILIKE '%mysorepak%'
        THEN 'Indian Sweets'

        ELSE 'Others'
    END AS campaign_group,
    metric
FROM base
  )
  SELECT
    "Date",
    COALESCE(SUM(CASE WHEN campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP15_AMAZON_MD_ADS_CATEGORY_CHIPS_WAFERS_NOGEO",
     COALESCE(SUM(CASE WHEN campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP15_AMAZON_MD_ADS_CATEGORY_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP15_AMAZON_MD_ADS_CATEGORY_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP15_AMAZON_MD_ADS_CATEGORY_UNMAPPED_NOGEO",
    COALESCE(SUM(metric), 0) AS "TOTAL_AMAZON_MD_ADS_ALL_NOGEO"
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
)

create table public.DS9_D2C as (
  WITH base AS (
    SELECT 
      order_date::date as order_date,category1,subcategory,product_type,customer_type,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(quantity) FILTER (WHERE SHIPPING_PROVINCE IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM skc_orders.skc_shopify_orders
    WHERE order_date::date BETWEEN '2025-01-01' AND '2026-06-30' and cancelled_at is null
    GROUP BY order_date::Date,category1,subcategory,product_type,customer_type
  ),unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo",category1,subcategory,product_type,customer_type, APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category1,subcategory,product_type,customer_type, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category1,subcategory,product_type,customer_type, Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category1,subcategory,product_type,customer_type, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category1,subcategory,product_type,customer_type, Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category1,subcategory,product_type,customer_type, Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal',category1,subcategory,product_type,customer_type, West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category1,subcategory,product_type,customer_type, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category1,subcategory,product_type,customer_type, Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category1,subcategory,product_type,customer_type, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category1,subcategory,product_type,customer_type, Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category1,subcategory,product_type,customer_type, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE',category1,subcategory,product_type,customer_type, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category1,subcategory,product_type,customer_type, BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 -- group 16 - category
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_CHIPS_AND_WAFERS",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_NAMKEEN_SNACKS",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_INDIAN_SWEETS",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_BEVERAGES",
COALESCE(SUM(CASE WHEN category1 = 'Papads' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_PAPADS",
COALESCE(SUM(CASE WHEN category1 in ('Others','Rice Mix','Pickles & Pastes') THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_OTHERS",

-- grp 21 - category x freebie
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_CHIPS_AND_WAFERS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_NAMKEEN_SNACKS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_INDIAN_SWEETS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_BEVERAGES_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_PAPADS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes') AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_OTHERS_FREEBIE",

-- ALL freebie
COALESCE(SUM(CASE WHEN  product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP24_D2C_NMD_FREEBIE_all",

--  cat x cust
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_CHIPS_AND_WAFERS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_CHIPS_AND_WAFERS_RETURNING",
-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_NAMKEEN_SNACKS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_NAMKEEN_SNACKS_RETURNING",
-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_INDIAN_SWEETS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_INDIAN_SWEETS_RETURNING",
-- Beverages
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_BEVERAGES_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_BEVERAGES_RETURNING",
-- Papads
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_PAPADS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_PAPADS_RETURNING",
-- Others
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes') AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_OTHERS_NEW",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes') AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_OTHERS_RETURNING",

-- cat x freebie x cust

COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_CHIPS_AND_WAFERS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_CHIPS_AND_WAFERS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_NAMKEEN_SNACKS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_NAMKEEN_SNACKS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_INDIAN_SWEETS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_INDIAN_SWEETS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_BEVERAGES_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_BEVERAGES_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_PAPADS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_PAPADS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes') AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_OTHERS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes') AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_OTHERS_FREEBIE_RETURNING",

-- freebie x cust
COALESCE(SUM(CASE WHEN product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP25_D2C_NMD_FREEBIE_ALL_NEW",
COALESCE(SUM(CASE WHEN product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP25_D2C_NMD_FREEBIE_ALL_RETURNING",

--- grp17 category x subcatgory
-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__BANANA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__POTATO_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED",
-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_NAMKEEN_SNACKS__MURUKKU",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_NAMKEEN_SNACKS__MIXTURE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory in ('others_unmapped','Thattai','Seedai','Boondi') THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_NAMKEEN_SNACKS__OTHERS",
-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__CHIKKI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__MYSOREPAK",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__BURFI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__LADDU",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN category1 in ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers')  THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_OTHERS__OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_PAPADS__PAPADS",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_PAPADS__OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_BEVERAGES__MILK_MIX",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_BEVERAGES__COFFEE",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_BEVERAGES__OTHERS_UNMAPPED",

-- CAT X SUB X CUST

COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_RETURNING",
-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MURUKKU_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MURUKKU_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MIXTURE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MIXTURE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__OTHERS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__OTHERS_RETURNING",
-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__CHIKKI_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__CHIKKI_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__MYSOREPAK_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__MYSOREPAK_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__BURFI_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__BURFI_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__LADDU_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__LADDU_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_RETURNING",
-- Miscellaneous/Others
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_OTHERS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_OTHERS__OTHERS_UNMAPPED_RETURNING",
-- Papads
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__PAPADS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__PAPADS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__OTHERS_UNMAPPED_RETURNING",
-- Beverages
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__MILK_MIX_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__MILK_MIX_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__COFFEE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__COFFEE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__OTHERS_UNMAPPED_RETURNING",

-- cust 
COALESCE(SUM(CASE WHEN  customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP27_D2C_Y_ALL_NEW",
COALESCE(SUM(CASE WHEN  customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP27_D2C_Y_ALL_RETURNING",

COALESCE(SUM(metric), 0) AS "TOTAL_D2C_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


CREATE table public.DS3_BLINKIT_MD_ads_nogeo AS (
 WITH base AS (
   select campaign_date as "Date",campaign_name,ad_type ,sum(estimated_budget_consumed) as metric  
	 from skc_other_ads.skc_BLINKIT_ads_jan2025_june2026
	where campaign_date  between '2025-01-01' and '2026-06-30'
	group by 1,2,3
--	order by 2 desc
  ),
  categorized AS (
    SELECT
    "Date",
    CASE
        WHEN campaign_name ILIKE '%chips%'
          OR campaign_name ILIKE '%tapioca%'
        THEN 'Chips & Wafers'


        WHEN campaign_name ILIKE '%snacks%'
          OR campaign_name ILIKE '%kodubale%'
          OR campaign_name ILIKE '%murukku%'
          OR campaign_name ILIKE '%pakoda%'
          OR campaign_name ILIKE '%namkeen%'
          OR campaign_name ILIKE '%mixture%'
          OR campaign_name ILIKE '%bhujia%'
        THEN 'Namkeen Snacks'

        WHEN campaign_name ILIKE '%chikki%'
          OR campaign_name ILIKE '%laddu%'
          OR campaign_name ILIKE '%sweet%'
          OR campaign_name ILIKE '%mysore pak%'
          OR campaign_name ILIKE '%mysorepak%'
        THEN 'Indian Sweets'

        ELSE 'Others'
    END AS campaign_group,
    CASE
    WHEN ad_type = 'PRODUCT_LISTING' THEN 'PRODUCT_LISTING'
    WHEN ad_type = 'PRODUCT_RECOMMENDATION' THEN 'PRODUCT_RECOMMENDATION'
    WHEN ad_type = 'Keyword Targeting' THEN 'Keyword Targeting'
    WHEN ad_type = 'Category Targeting' THEN 'Category Targeting'
    ELSE 'Others_ads'
END AS ad_type_group,
    metric
FROM base
  )
  SELECT
    "Date",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_LISTING' THEN metric ELSE 0 END), 0) AS "GRP18_BLINKIT_MD_PRODUCT_LISTING_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_RECOMMENDATION' THEN metric ELSE 0 END), 0) AS "GRP18_BLINKIT_MD_PRODUCT_RECOMMENDATION_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Keyword Targeting' THEN metric ELSE 0 END), 0) AS "GRP18_BLINKIT_MD_KEYWORD_TARGETING_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Category Targeting' THEN metric ELSE 0 END), 0) AS "GRP18_BLINKIT_MD_CATEGORY_TARGETING_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Others_ads' THEN metric ELSE 0 END), 0) AS "GRP18_BLINKIT_MD_OTHERS_NOGEO",

    COALESCE(SUM(CASE WHEN campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP19_BLINKIT_MD_CHIPS_WAFERS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP19_BLINKIT_MD_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP19_BLINKIT_MD_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP19_BLINKIT_MD_UNMAPPED_NOGEO",

    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_LISTING' AND campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_LISTING_CHIPS_WAFERS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_LISTING' AND campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_LISTING_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_LISTING' AND campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_LISTING_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_LISTING' AND campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_LISTING_UNMAPPED_NOGEO",

    -- PRODUCT_RECOMMENDATION
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_RECOMMENDATION' AND campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_RECOMMENDATION_CHIPS_WAFERS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_RECOMMENDATION' AND campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_RECOMMENDATION_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_RECOMMENDATION' AND campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_RECOMMENDATION_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'PRODUCT_RECOMMENDATION' AND campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_PRODUCT_RECOMMENDATION_UNMAPPED_NOGEO",

    -- KEYWORD TARGETING
    COALESCE(SUM(CASE WHEN ad_type_group = 'Keyword Targeting' AND campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_KEYWORD_TARGETING_CHIPS_WAFERS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Keyword Targeting' AND campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_KEYWORD_TARGETING_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Keyword Targeting' AND campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_KEYWORD_TARGETING_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Keyword Targeting' AND campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_KEYWORD_TARGETING_UNMAPPED_NOGEO",

    -- CATEGORY TARGETING
    COALESCE(SUM(CASE WHEN ad_type_group = 'Category Targeting' AND campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_CATEGORY_TARGETING_CHIPS_WAFERS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Category Targeting' AND campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_CATEGORY_TARGETING_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Category Targeting' AND campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_CATEGORY_TARGETING_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Category Targeting' AND campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_CATEGORY_TARGETING_UNMAPPED_NOGEO",

    -- OTHERS
    COALESCE(SUM(CASE WHEN ad_type_group = 'Others_ads' AND campaign_group = 'Chips & Wafers' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_OTHERS_CHIPS_WAFERS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Others_ads' AND campaign_group = 'Namkeen Snacks' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_OTHERS_NAMKEEN_SNACKS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Others_ads' AND campaign_group = 'Indian Sweets' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_OTHERS_INDIAN_SWEETS_NOGEO",
    COALESCE(SUM(CASE WHEN ad_type_group = 'Others_ads' AND campaign_group = 'Others' THEN metric ELSE 0 END), 0) AS "GRP20_BLINKIT_MD_OTHERS_UNMAPPED_NOGEO",
     COALESCE(SUM(metric), 0) AS "TOTAL_BLINKIT_MD_ADS_ALL_NOGEO"
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
)

  create table public.DS1_fb_ads as (
    WITH base AS (
      SELECT 
        campaign_date,
        campaign_name,objective,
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
      FROM skc_fb_ads.skc_fb_cmp_geo_2023_2026
      WHERE campaign_date BETWEEN '2025-01-01' AND '2026-06-30'
      GROUP BY campaign_date, campaign_name, objective
    )
    ,unpivoted AS (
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
    case
    when objective = 'OUTCOME_SALES' and campaign_name ilike '%ASC%' then 'META_OBJECTIVE_OUTCOME_SALES_ASC'
    when objective = 'OUTCOME_SALES' and campaign_name ilike '%MT%' then 'META_OBJECTIVE_OUTCOME_SALES_MT'
    when OBJECTIVE = 'OUTCOME_SALES' then 'META_OBJECTIVE_OUTCOME_SALES_OTHERS'
    when OBJECTIVE = 'OUTCOME_AWARENESS' then 'META_OBJECTIVE_OUTCOME_AWARENESS'
    else 'OTHERS'
  end as objective_mapping,
  CASE
          WHEN campaign_name ILIKE '%mt%' then 'META_CAMPAIGN_MT'
          WHEN campaign_name ILIKE '%asc%' THEN
              CASE
                  WHEN campaign_name ILIKE '%tofu%' THEN 'META_CAMPAIGN_ASC_TOFU'
                  WHEN campaign_name ILIKE '%mofu%' THEN 'META_CAMPAIGN_ASC_MOFU'
                  ELSE 'META_CAMPAIGN_ASC_OTHERS'
              end
          when CAMPAIGN_NAME ilike '%TOFU%' THEN 'META_CAMPAIGN_TOFU'
          ELSE 'OTHERS'
      END AS campaign_category,
        metric
      FROM unpivoted
    )
    SELECT 
      "Date",
      "Geo",
      COALESCE(SUM(CASE WHEN objective_mapping = 'META_OBJECTIVE_OUTCOME_SALES_ASC' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_OBJECTIVE_OUTCOME_SALES_ASC",
      COALESCE(SUM(CASE WHEN objective_mapping = 'META_OBJECTIVE_OUTCOME_SALES_MT' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_OBJECTIVE_OUTCOME_SALES_MT",
      COALESCE(SUM(CASE WHEN objective_mapping = 'META_OBJECTIVE_OUTCOME_SALES_OTHERS' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_OBJECTIVE_OUTCOME_SALES_OTHERS",
      COALESCE(SUM(CASE WHEN objective_mapping IN ('OTHERS','META_OBJECTIVE_OUTCOME_AWARENESS') THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_OBJECTIVE_OTHERS",
      
      COALESCE(SUM(CASE WHEN campaign_category = 'META_CAMPAIGN_MT' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_CAMPAIGN_MT",
      COALESCE(SUM(CASE WHEN campaign_category = 'META_CAMPAIGN_ASC_TOFU' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_CAMPAIGN_ASC_TOFU",
      COALESCE(SUM(CASE WHEN campaign_category = 'META_CAMPAIGN_ASC_MOFU' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_CAMPAIGN_ASC_MOFU",
      COALESCE(SUM(CASE WHEN campaign_category = 'META_CAMPAIGN_ASC_OTHERS' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_CAMPAIGN_ASC_OTHERS",
      COALESCE(SUM(CASE WHEN campaign_category = 'META_CAMPAIGN_TOFU' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_CAMPAIGN_TOFU",
      COALESCE(SUM(CASE WHEN campaign_category = 'OTHERS' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_CAMPAIGN_OTHERS",

      COALESCE(SUM(metric), 0) AS "TOTAL_META_MD_ALL"
    FROM categorized
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
  );





CREATE table public.DS2_google AS (
  WITH geo_data AS (
    SELECT 
      campaign_date,
      campaign_type,
      campaign_name,
      spend,
      COALESCE(geo_state, geo_region) AS geo
    FROM skc_gads.skc_gads_cmp_geo_2023_2026
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-06-30'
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
        WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
        WHEN campaign_type = 'MULTI_CHANNEL' then 'MULTI_CHANNEL'
        WHEN campaign_type = 'DISPLAY' then 'DISPLAY'
        WHEN campaign_type = 'SMART' then 'SMART'
      END AS campaign_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_PERF_MAX",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_SEARCH",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_DEMAND_GEN",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_VIDEO",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_SHOPPING",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'MULTI_CHANNEL' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_MULTI_CHANNEL",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'DISPLAY' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_DISPLAY",
    -- COALESCE(SUM(CASE WHEN campaign_group = 'SMART' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_CMP_TYPE_SMART",
    COALESCE(SUM(metric), 0) AS "TOTAL_GOOGLE_MD_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);








create table DS_D2C_orders as (
  WITH base AS (
    SELECT 
      order_date::date as order_date,category1,subcategory,product_type,customer_type
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state = 'Kerala'), 0) AS Kerala,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,	
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
      COALESCE(SUM(DISTINCT ORDER_NAME) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
    FROM skc_orders.skc_shopify_orders
    WHERE order_date::date BETWEEN '2025-01-01' AND '2031-06-30' 
    GROUP BY order_date::Date,category1,subcategory,product_type,customer_type
  ),unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo",category1,subcategory,product_type,customer_type APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category1,subcategory,product_type,customer_type Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category1,subcategory,product_type,customer_type Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category1,subcategory,product_type,customer_type Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category1,subcategory,product_type,customer_type Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category1,subcategory,product_type,customer_type Gujarat FROM base
    UNION ALL SELECT order_date, 'West_Bengal',category1,subcategory,product_type,customer_type West_Bengal FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category1,subcategory,product_type,customer_type Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category1,subcategory,product_type,customer_type Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category1,subcategory,product_type,customer_type MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category1,subcategory,product_type,customer_type Odisha FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category1,subcategory,product_type,customer_type PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'NE',category1,subcategory,product_type,customer_type NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category1,subcategory,product_type,customer_type BiharJ FROM base
 )
 select 
 "Date",
 "Geo",
 -- group 28 - category
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_CHIPS_AND_WAFERS",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_NAMKEEN_SNACKS",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_INDIAN_SWEETS",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_BEVERAGES",
COALESCE(SUM(CASE WHEN category1 = 'Papads' THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_PAPADS",
COALESCE(SUM(CASE WHEN category1 in ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') THEN metric ELSE 0 END),0) AS "GRP16_D2C_Y_OTHERS",

-- grp 21 - category x freebie
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_CHIPS_AND_WAFERS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_NAMKEEN_SNACKS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_INDIAN_SWEETS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_BEVERAGES_FREEBIE",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_PAPADS_FREEBIE",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP21_D2C_NMD_OTHERS_FREEBIE",

-- ALL freebie
COALESCE(SUM(CASE WHEN  product_type = 'FREEBIE' THEN metric ELSE 0 END),0) AS "GRP24_D2C_NMD_FREEBIE_all",

--  cat x cust
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_CHIPS_AND_WAFERS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_CHIPS_AND_WAFERS_RETURNING",
-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_NAMKEEN_SNACKS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_NAMKEEN_SNACKS_RETURNING",
-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_INDIAN_SWEETS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_INDIAN_SWEETS_RETURNING",
-- Beverages
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_BEVERAGES_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_BEVERAGES_RETURNING",
-- Papads
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_PAPADS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_PAPADS_RETURNING",
-- Others
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_OTHERS_NEW",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP22_D2C_Y_OTHERS_RETURNING",

-- cat x freebie x cust

COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_CHIPS_AND_WAFERS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_CHIPS_AND_WAFERS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_NAMKEEN_SNACKS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_NAMKEEN_SNACKS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_INDIAN_SWEETS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_INDIAN_SWEETS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_BEVERAGES_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_BEVERAGES_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_PAPADS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_PAPADS_FREEBIE_RETURNING",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_OTHERS_FREEBIE_NEW",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP23_D2C_NMD_OTHERS_FREEBIE_RETURNING",

-- freebie x cust
COALESCE(SUM(CASE WHEN product_type = 'FREEBIE' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP25_D2C_NMD_FREEBIE_ALL_NEW",
COALESCE(SUM(CASE WHEN product_type = 'FREEBIE' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP25_D2C_NMD_FREEBIE_ALL_RETURNING",

--- grp17 category x subcatgory
-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__BANANA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__POTATO_CHIPS",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED",
-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_NAMKEEN_SNACKS__MURUKKU",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_NAMKEEN_SNACKS__MIXTURE",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory in ('others_unmapped','Thattai','Seedai','Boondi') THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_NAMKEEN_SNACKS__OTHERS",
-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__CHIKKI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__MYSOREPAK",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__BURFI",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__LADDU",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_INDIAN_SWEETS__OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN category1 in ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers')  THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_OTHERS__OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_PAPADS__PAPADS",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_PAPADS__OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_BEVERAGES__MILK_MIX",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_BEVERAGES__COFFEE",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP17_D2C_Y_BEVERAGES__OTHERS_UNMAPPED",

-- CAT X SUB X CUST

COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_RETURNING",
-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MURUKKU_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MURUKKU_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MIXTURE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__MIXTURE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__OTHERS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_NAMKEEN_SNACKS__OTHERS_RETURNING",
-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__CHIKKI_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__CHIKKI_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__MYSOREPAK_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__MYSOREPAK_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__BURFI_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__BURFI_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__LADDU_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__LADDU_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_RETURNING",
-- Miscellaneous/Others
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_OTHERS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_OTHERS__OTHERS_UNMAPPED_RETURNING",
-- Papads
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__PAPADS_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__PAPADS_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_PAPADS__OTHERS_UNMAPPED_RETURNING",
-- Beverages
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__MILK_MIX_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__MILK_MIX_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__COFFEE_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__COFFEE_RETURNING",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__OTHERS_UNMAPPED_NEW",
COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP26_D2C_Y_BEVERAGES__OTHERS_UNMAPPED_RETURNING",

-- cust 
COALESCE(SUM(CASE WHEN  customer_type = 'New' THEN metric ELSE 0 END),0) AS "GRP27_D2C_Y_ALL_NEW",
COALESCE(SUM(CASE WHEN  customer_type = 'Returning' THEN metric ELSE 0 END),0) AS "GRP27_D2C_Y_ALL_RETURNING",

COALESCE(SUM(metric), 0) AS "TOTAL_D2C_Y_ALL"
from unpivoted
 GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table public.DS12_BLINKIT_orders_national as (
  WITH base AS (
    SELECT 
      date as "Date", category1,subcategory,SUM(offtake_qty) AS METRIC
        FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and state = 'Others' and platform = 'Blinkit'
    GROUP BY date, category1,subcategory
  )
 select 
 "Date",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_CHIPS_AND_WAFERS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_NAMKEEN_SNACKS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_INDIAN_SWEETS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 in ('Others','Gift Box') THEN metric ELSE 0 END),0) AS "GRP4_BLINKIT_Y_OTHERS_NATIONAL",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_NATIONAL",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_NAMKEEN_SNACKS__MURUKKU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_NAMKEEN_SNACKS__MIXTURE_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED_NATIONAL",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__CHIKKI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__MYSOREPAK_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__BURFI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__LADDU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_NATIONAL",

-- Bhujia & Mixtures
COALESCE(SUM(CASE WHEN category1 in ('Others','Gift Box') THEN metric ELSE 0 END),0) AS "GRP5_BLINKIT_Y_OTHERS__OTHERS_UNMAPPED_NATIONAL",

COALESCE(SUM(metric), 0) AS "TOTAL_BLINKIT_Y_ALL_NATIONAL"

from base
 GROUP BY "Date"
  ORDER BY "Date"
);



  create table public.DS13_INSTAMART_national as (
  WITH base AS (
    SELECT 
      date as "Date", category1,subcategory,SUM(offtake_qty) AS METRIC
        FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and state = 'Others' and platform = 'Instamart'
    GROUP BY date, category1,subcategory
  )
 select 
 "Date",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_CHIPS_AND_WAFERS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_NAMKEEN_SNACKS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_INDIAN_SWEETS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 in ('Others','Festive Hampers','Beverages') THEN metric ELSE 0 END),0) AS "GRP6_INSTAMART_Y_OTHERS_NATIONAL",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_NATIONAL",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_NAMKEEN_SNACKS__MURUKKU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_NAMKEEN_SNACKS__MIXTURE_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED_NATIONAL",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__CHIKKI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__MYSOREPAK_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__BURFI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__LADDU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_NATIONAL",

-- Bhujia & Mixtures
COALESCE(SUM(CASE WHEN category1 in ('Others','Festive Hampers','Beverages') THEN metric ELSE 0 END),0) AS "GRP7_INSTAMART_Y_OTHERS__OTHERS_UNMAPPED_NATIONAL",

COALESCE(SUM(metric), 0) AS "TOTAL_INSTAMART_Y_ALL_NATIONAL"
from base
 GROUP BY "Date"
  ORDER BY "Date"
);



 create table public.DS14_ZEPTO_national as (
  WITH base AS (
    SELECT 
      date as "Date", category1,subcategory,SUM(offtake_qty) AS METRIC
        FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and state = 'Others' and platform = 'Zepto'
    GROUP BY date, category1,subcategory
  )
 select 
 "Date",
 
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_CHIPS_AND_WAFERS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_NAMKEEN_SNACKS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_INDIAN_SWEETS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 in ('Others','Beverages') THEN metric ELSE 0 END),0) AS "GRP8_ZEPTO_Y_OTHERS_NATIONAL",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_NATIONAL",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_NAMKEEN_SNACKS__MURUKKU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_NAMKEEN_SNACKS__MIXTURE_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED_NATIONAL",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__CHIKKI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__MYSOREPAK_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__BURFI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__LADDU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_NATIONAL",

-- Bhujia & Mixtures
COALESCE(SUM(CASE WHEN category1 in ('Others','Beverages') AND subcategory in ('others_unmapped','Coffee') THEN metric ELSE 0 END),0) AS "GRP9_ZEPTO_Y_OTHERS__OTHERS_UNMAPPED_NATIONAL",

COALESCE(SUM(metric), 0) AS "TOTAL_ZEPTO_Y_ALL_NATIONAL"

from base
 GROUP BY "Date"
  ORDER BY "Date"
);


  create table public.DS15_BBNOW_national as (
  WITH base AS (
    SELECT 
      date as order_date, category1,subcategory,SUM(offtake_qty) AS METRIC
        FROM skc_orders.skc_qcom_sku_level 
    WHERE date BETWEEN '2025-01-01' AND '2026-06-30' and state = 'Others' and platform = 'BBNow'
    GROUP BY date, category1,subcategory
  )
 select 
 "Date",
 
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN metric ELSE 0 END),0) AS "GRP10_BBNOW_Y_CHIPS_AND_WAFERS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN metric ELSE 0 END),0) AS "GRP10_BBNOW_Y_NAMKEEN_SNACKS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN metric ELSE 0 END),0) AS "GRP10_BBNOW_Y_INDIAN_SWEETS_NATIONAL",

-- Chips & Wafers
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__BANANA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__POTATO_CHIPS_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_NATIONAL",

-- Namkeen Snacks
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_NAMKEEN_SNACKS__MURUKKU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_NAMKEEN_SNACKS__MIXTURE_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_NAMKEEN_SNACKS__OTHERS_UNMAPPED_NATIONAL",

-- Indian Sweets
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__CHIKKI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__MYSOREPAK_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__BURFI_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__LADDU_NATIONAL",
COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN metric ELSE 0 END),0) AS "GRP11_BBNOW_Y_INDIAN_SWEETS__OTHERS_UNMAPPED_NATIONAL",


COALESCE(SUM(metric), 0) AS "TOTAL_BBNOW_Y_ALL_NATIONAL"

from unpivoted
 GROUP BY "Date"
  ORDER BY "Date"
);



create table DS2_merge2 as (
  WITH base AS (
    SELECT 
      created_at::date as order_date, category1, subcategory, customer_type,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(product_discount_amount) FILTER (WHERE shipping_province IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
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
    FROM skc
    WHERE created_at::date BETWEEN '2025-01-01' AND '2026-06-30' and cancelled_at is null
    GROUP BY created_at::date, category1, subcategory, customer_type
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", category1, subcategory, customer_type, APT_discount AS discount_metric, APT_mrp AS mrp_metric FROM base
    UNION ALL
    SELECT order_date, 'Maha',        category1, subcategory, customer_type, Maha_discount,        Maha_mrp        FROM base
    UNION ALL
    SELECT order_date, 'Karnataka',   category1, subcategory, customer_type, Karnataka_discount,   Karnataka_mrp   FROM base
    UNION ALL
    SELECT order_date, 'Delhi_UP_H',  category1, subcategory, customer_type, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
    UNION ALL
    SELECT order_date, 'Tamil_Nadu',  category1, subcategory, customer_type, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
    UNION ALL
    SELECT order_date, 'Gujarat',     category1, subcategory, customer_type, Gujarat_discount,     Gujarat_mrp     FROM base
    UNION ALL
    SELECT order_date, 'West_Bengal', category1, subcategory, customer_type, West_Bengal_discount, West_Bengal_mrp FROM base
    UNION ALL
    SELECT order_date, 'Rajasthan',   category1, subcategory, customer_type, Rajasthan_discount,   Rajasthan_mrp   FROM base
    UNION ALL
    SELECT order_date, 'Kerala',      category1, subcategory, customer_type, Kerala_discount,      Kerala_mrp      FROM base
    UNION ALL
    SELECT order_date, 'MP',          category1, subcategory, customer_type, MP_discount,          MP_mrp          FROM base
    UNION ALL
    SELECT order_date, 'Odisha',      category1, subcategory, customer_type, Odisha_discount,      Odisha_mrp      FROM base
    UNION ALL
    SELECT order_date, 'PB_HP_JK',    category1, subcategory, customer_type, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
    UNION ALL
    SELECT order_date, 'NE',          category1, subcategory, customer_type, NE_discount,          NE_mrp          FROM base
    UNION ALL
    SELECT order_date, 'BiharJ',      category1, subcategory, customer_type, BiharJ_discount,      BiharJ_mrp      FROM base
  )
  SELECT
    "Date",
    "Geo",

    -- GRP33 - category
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS",
    COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_OTHERS",

    -- GRP33 - category x customer_type
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_OTHERS_NEW",
    COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_OTHERS_RETURNING",

    -- GRP33 - category x subcategory
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__BANANA_CHIPS",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__TAPIOCA_CHIPS",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__POTATO_CHIPS",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__OTHERS_UNMAPPED",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__MURUKKU",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__MIXTURE",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__OTHERS",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__CHIKKI",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__MYSOREPAK",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__BURFI",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__LADDU",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__OTHERS_UNMAPPED",
    COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_OTHERS__OTHERS_UNMAPPED",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS__PAPADS",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS__OTHERS_UNMAPPED",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__MILK_MIX",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__COFFEE",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__OTHERS_UNMAPPED",

    -- GRP33 - category x subcategory x customer_type
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__BANANA_CHIPS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Banana Chips' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__BANANA_CHIPS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Jackfruit Chips' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__JACKFRUIT_CHIPS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Tapioca Chips' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__TAPIOCA_CHIPS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__POTATO_CHIPS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'Potato Chips' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__POTATO_CHIPS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Chips & Wafers' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_CHIPS_AND_WAFERS__OTHERS_UNMAPPED_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__MURUKKU_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Murukku' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__MURUKKU_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__MIXTURE_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory = 'Mixture' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__MIXTURE_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__OTHERS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Namkeen Snacks' AND subcategory IN ('others_unmapped','Thattai','Seedai','Boondi') AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_NAMKEEN_SNACKS__OTHERS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__CHIKKI_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Chikki' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__CHIKKI_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__MYSOREPAK_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Mysorepak' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__MYSOREPAK_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__BURFI_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Burfi' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__BURFI_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__LADDU_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'Laddu' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__LADDU_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__OTHERS_UNMAPPED_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Indian Sweets' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_INDIAN_SWEETS__OTHERS_UNMAPPED_RETURNING",
    COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_OTHERS__OTHERS_UNMAPPED_NEW",
    COALESCE(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 IN ('Others','Rice Mix','Pickles & Pastes','unmapped','Festive Hampers') AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_OTHERS__OTHERS_UNMAPPED_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS__PAPADS_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'Papads' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS__PAPADS_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS__OTHERS_UNMAPPED_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Papads' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_PAPADS__OTHERS_UNMAPPED_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__MILK_MIX_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Milk Mix' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__MILK_MIX_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__COFFEE_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'Coffee' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__COFFEE_RETURNING",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__OTHERS_UNMAPPED_NEW",
    COALESCE(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN category1 = 'Beverages' AND subcategory = 'others_unmapped' AND customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_BEVERAGES__OTHERS_UNMAPPED_RETURNING",

    -- GRP33 - customer_type only
    COALESCE(SUM(CASE WHEN customer_type = 'New' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN customer_type = 'New' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_ALL_NEW",
    COALESCE(SUM(CASE WHEN customer_type = 'Returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN customer_type = 'Returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_ALL_RETURNING",

    -- overall total
    COALESCE(SUM(discount_metric) / NULLIF(SUM(mrp_metric), 0) * 100, 0) AS "GRP33_D2C_DISCOUNT_PCT_NMD_ALL"

  FROM unpivoted
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);