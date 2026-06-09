DROP TABLE IF EXISTS public.DS13_bigbasket_orders;
create table public.DS13_bigbasket_orders as (
  WITH base AS (
    SELECT 
      date_trunc('month',order_Date)::date as order_date,
      category as bgr,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) IN ('hyderabad')), 0) AS hyderabad,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) IN ('delhi-ncr','delhi','gurugram','noida','gurgaon')), 0) AS delhi,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) IN ('chennai')), 0) AS chennai,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) IN ('mumbai')), 0) AS mumbai,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) IN ('pune')), 0) AS pune,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(total_quantity) FILTER (WHERE lower(source_city_name) NOT IN ('bangalore', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai')),  0) AS other
    FROM mtr_orders.mtr_bigbasket_orders_monthwise_jan2023_march2026 
    WHERE order_Date BETWEEN '2024-01-01' and '2026-03-31' 
    GROUP BY date_trunc('month',order_Date)::date, category
  )
  ,unpivoted AS (
    SELECT bgr, order_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT bgr, order_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT bgr, order_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT bgr, order_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT bgr, order_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT bgr, order_date, 'Pune',  pune FROM base
    UNION ALL SELECT bgr, order_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT bgr, order_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%batter%' 
            THEN 'batter'

            WHEN LOWER(bgr) ILIKE '%red chilli powder%' 
              OR LOWER(bgr) ILIKE '%hing%' 
              OR LOWER(bgr) ILIKE '%kasmiri chilli%' 
              OR LOWER(bgr) ILIKE '%kashmiri chilli%' 
              OR LOWER(bgr) ILIKE '%coriander%' 
              OR LOWER(bgr) ILIKE '%turmeric%' 
              OR LOWER(bgr) ILIKE '%jeera%' 
              OR LOWER(bgr) ILIKE '%spices%'
              OR LOWER(bgr) ILIKE '%garam masala%'
            THEN 'spices'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%' 
            THEN 'sweet_mix'

            WHEN  
              LOWER(bgr) ILIKE '%idli mix%' 
              OR LOWER(bgr) ILIKE '%puliyogare%' 
              OR LOWER(bgr) ILIKE '%instant food mix%' 
              OR LOWER(bgr) ILIKE '%dosa mix%' 
              OR LOWER(bgr) ILIKE '%dhokla%' 
              OR LOWER(bgr) ILIKE '%breakfast_mixes%' 
            THEN 'breakfast'

            WHEN LOWER(bgr) ILIKE '%vermicelli%'  THEN 'vermicelli'

            WHEN LOWER(bgr) ILIKE '%3 minute%' 
            		OR LOWER(bgr) ILIKE '%3%' 
            		OR LOWER(bgr) ILIKE '%minute range%' 
            THEN '3minbreakfast'

            WHEN LOWER(bgr) ILIKE '%drink mix%' then 'health_drink_mix'

            ELSE 'other'
        END AS bgr_map,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_VEG_MASALA",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_BATTER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_SPICES",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweets' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweet_mix' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_SWEET_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP15A_BIGBASKET_Y_SWEET_MIX+SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'breakfast' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = '3minbreakfast' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_3_MIN_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_HEALTH_DRINK_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'other' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_OTHER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'vermicelli' THEN metric ELSE 0 END), 0) AS "GRP15_BIGBASKET_Y_VERMICELLI",
   COALESCE(SUM(metric), 0) AS "GRP_BIGBASKET_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS16_flipkart_min_orders;
create table public.DS16_flipkart_min_orders as (
  WITH base AS (
    SELECT 
      date_trunc('month',order_Date)::date as order_date,
      category as bgr,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('hyderabad')), 0) AS hyderabad,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('delhi-ncr','delhi','gurugram','noida')), 0) AS delhi,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('chennai')), 0) AS chennai,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('mumbai')), 0) AS mumbai,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('pune')), 0) AS pune,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) NOT IN ('bangalore', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai')),  0) AS other
    FROM mtr_orders.mtr_fk_minutes_orders_monthwise_sept2024_mar2026 
    WHERE order_Date BETWEEN '2024-01-01' and '2026-03-31' 
    GROUP BY date_trunc('month',order_Date)::date, category
  )
  ,unpivoted AS (
    SELECT bgr, order_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT bgr, order_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT bgr, order_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT bgr, order_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT bgr, order_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT bgr, order_date, 'Pune',  pune FROM base
    UNION ALL SELECT bgr, order_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT bgr, order_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%batter%' 
            THEN 'batter'

            WHEN LOWER(bgr) ILIKE '%red chilli powder%' 
              OR LOWER(bgr) ILIKE '%hing%' 
              OR LOWER(bgr) ILIKE '%kasmiri chilli%' 
              OR LOWER(bgr) ILIKE '%kashmiri chilli%' 
              OR LOWER(bgr) ILIKE '%coriander%' 
              OR LOWER(bgr) ILIKE '%turmeric%' 
              OR LOWER(bgr) ILIKE '%jeera%' 
              OR LOWER(bgr) ILIKE '%spices%'
              OR LOWER(bgr) ILIKE '%garam masala%'
            THEN 'spices'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%' 
            THEN 'sweet_mix'

            WHEN  
              LOWER(bgr) ILIKE '%idli mix%' 
              OR LOWER(bgr) ILIKE '%puliyogare%' 
              OR LOWER(bgr) ILIKE '%instant food mix%' 
              OR LOWER(bgr) ILIKE '%dosa mix%' 
              OR LOWER(bgr) ILIKE '%dhokla%' 
              OR LOWER(bgr) ILIKE '%breakfast_mixes%' 
            THEN 'breakfast'

            WHEN LOWER(bgr) ILIKE '%vermicelli%'  THEN 'vermicelli'

            WHEN LOWER(bgr) ILIKE '%3 minute%' 
            		OR LOWER(bgr) ILIKE '%3%' 
            		OR LOWER(bgr) ILIKE '%minute range%' 
            THEN '3minbreakfast'

            WHEN LOWER(bgr) ILIKE '%drink mix%' then 'health_drink_mix'

            ELSE 'other'
        END AS bgr_map,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_VEG_MASALA",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_BATTER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_SPICES",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweets' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweet_mix' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_SWEET_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP18A_FK_MIN_Y_SWEET_MIX+SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'breakfast' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = '3minbreakfast' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_3_MIN_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_HEALTH_DRINK_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'other' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_OTHER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'vermicelli' THEN metric ELSE 0 END), 0) AS "GRP18_FK_MIN_Y_VERMICELLI",
   COALESCE(SUM(metric), 0) AS "GRP_FK_MIN_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS15_flipkart_grocery_orders;
create table public.DS15_flipkart_grocery_orders as (
  WITH base AS (
    SELECT 
      date_trunc('month',order_Date)::date as order_date,
      category as bgr,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('hyderabad','vijayawada')), 0) AS hyderabad,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('delhi-ncr','delhi','gurugram','noida')), 0) AS delhi,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('chennai')), 0) AS chennai,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('mumbai')), 0) AS mumbai,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('pune')), 0) AS pune,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(qty) FILTER (WHERE lower(location) NOT IN ('bangalore','vijayawada', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai')),  0) AS other
    FROM mtr_orders.mtr_flipkart_grocery_orders_monthwise_jan2023_feb2026 
    WHERE order_Date BETWEEN '2024-01-01' and '2026-03-31' 
    GROUP BY date_trunc('month',order_Date)::date, category
  )
  ,unpivoted AS (
    SELECT bgr, order_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT bgr, order_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT bgr, order_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT bgr, order_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT bgr, order_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT bgr, order_date, 'Pune',  pune FROM base
    UNION ALL SELECT bgr, order_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT bgr, order_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%batter%' 
            THEN 'batter'

            WHEN LOWER(bgr) ILIKE '%red chilli powder%' 
              OR LOWER(bgr) ILIKE '%hing%' 
              OR LOWER(bgr) ILIKE '%kasmiri chilli%' 
              OR LOWER(bgr) ILIKE '%kashmiri chilli%' 
              OR LOWER(bgr) ILIKE '%coriander%' 
              OR LOWER(bgr) ILIKE '%turmeric%' 
              OR LOWER(bgr) ILIKE '%jeera%' 
              OR LOWER(bgr) ILIKE '%spices%'
              OR LOWER(bgr) ILIKE '%garam masala%'
            THEN 'spices'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%' 
            THEN 'sweet_mix'

            WHEN  
              LOWER(bgr) ILIKE '%idli mix%' 
              OR LOWER(bgr) ILIKE '%puliyogare%' 
              OR LOWER(bgr) ILIKE '%instant food mix%' 
              OR LOWER(bgr) ILIKE '%dosa mix%' 
              OR LOWER(bgr) ILIKE '%dhokla%' 
              OR LOWER(bgr) ILIKE '%breakfast_mixes%' 
            THEN 'breakfast'

            WHEN LOWER(bgr) ILIKE '%vermicelli%'  THEN 'vermicelli'

            WHEN LOWER(bgr) ILIKE '%3 minute%' 
            		OR LOWER(bgr) ILIKE '%3%' 
            		OR LOWER(bgr) ILIKE '%minute range%' 
            THEN '3minbreakfast'

            WHEN LOWER(bgr) ILIKE '%drink mix%' then 'health_drink_mix'

            ELSE 'other'
        END AS bgr_map,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_VEG_MASALA",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_BATTER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_SPICES",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweets' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweet_mix' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_SWEET_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP17A_FLIPKART_GROC_Y_SWEET_MIX+SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'breakfast' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = '3minbreakfast' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_3_MIN_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_HEALTH_DRINK_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'other' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_OTHER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'vermicelli' THEN metric ELSE 0 END), 0) AS "GRP17_FLIPKART_GROC_Y_VERMICELLI",
   COALESCE(SUM(metric), 0) AS "GRP_FLIPKART_GROC_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS14_blinkit_orders;
create table public.DS14_blinkit_orders as (
  WITH base AS (
    SELECT 
      date_trunc('month',order_Date)::date as order_date,
      bgr,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('hyderabad')), 0) AS hyderabad,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('delhi-ncr','delhi','gurugram','noida')), 0) AS delhi,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('chennai')), 0) AS chennai,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('mumbai')), 0) AS mumbai,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('pune')), 0) AS pune,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) NOT IN ('bangalore', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai')),  0) AS other
    FROM mtr_orders.mtr_blinkit_orders_mar2025_mar2026 
    WHERE order_Date BETWEEN '2024-01-01' and '2026-03-31' -- and lower(gc_city) <> 'others'
    GROUP BY date_trunc('month',order_Date)::date, bgr
  )
  ,unpivoted AS (
    SELECT bgr, order_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT bgr, order_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT bgr, order_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT bgr, order_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT bgr, order_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT bgr, order_date, 'Pune',  pune FROM base
    UNION ALL SELECT bgr, order_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT bgr, order_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%batter%' 
            THEN 'batter'

            WHEN LOWER(bgr) ILIKE '%red chilli powder%' 
              OR LOWER(bgr) ILIKE '%hing%' 
              OR LOWER(bgr) ILIKE '%kasmiri chilli%' 
              OR LOWER(bgr) ILIKE '%kashmiri chilli%' 
              OR LOWER(bgr) ILIKE '%coriander%' 
              OR LOWER(bgr) ILIKE '%turmeric%' 
              OR LOWER(bgr) ILIKE '%jeera%' 
              OR LOWER(bgr) ILIKE '%spices%'
              OR LOWER(bgr) ILIKE '%garam masala%'
            THEN 'spices'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%' 
            THEN 'sweet_mix'

            WHEN  
              LOWER(bgr) ILIKE '%idli mix%' 
              OR LOWER(bgr) ILIKE '%puliyogare%' 
              OR LOWER(bgr) ILIKE '%instant food mix%' 
              OR LOWER(bgr) ILIKE '%dosa mix%' 
              OR LOWER(bgr) ILIKE '%dhokla%' 
              OR LOWER(bgr) ILIKE '%breakfast_mixes%' 
            THEN 'breakfast'

            WHEN LOWER(bgr) ILIKE '%vermicelli%'  THEN 'vermicelli'

            WHEN LOWER(bgr) ILIKE '%3 minute%' 
            		OR LOWER(bgr) ILIKE '%3%' 
            		OR LOWER(bgr) ILIKE '%minute range%' 
            THEN '3minbreakfast'

            WHEN LOWER(bgr) ILIKE '%drink mix%' then 'health_drink_mix'

            ELSE 'other'
        END AS bgr_map,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_VEG_MASALA",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_BATTER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_SPICES",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweets' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweet_mix' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_SWEET_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP16A_BLINKIT_Y_SWEET_MIX+SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'breakfast' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = '3minbreakfast' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_3_MIN_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_HEALTH_DRINK_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'other' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_OTHER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'vermicelli' THEN metric ELSE 0 END), 0) AS "GRP16_BLINKIT_Y_VERMICELLI",
   COALESCE(SUM(metric), 0) AS "GRP_BLINKIT_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS17_instamart_orders;
create table public.DS17_instamart_orders as (
  WITH base AS (
    SELECT 
      date_trunc('month',order_Date)::date as order_date,
      bgr,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('hyderabad')), 0) AS hyderabad,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('delhi-ncr','delhi','gurugram','noida')), 0) AS delhi,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('chennai')), 0) AS chennai,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('mumbai')), 0) AS mumbai,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('pune')), 0) AS pune,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) NOT IN ('bangalore', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai')),  0) AS other
    FROM mtr_orders.mtr_instamrt_orders_mar2025_mar2026 
    WHERE order_Date BETWEEN '2024-01-01' and '2026-03-31' -- and lower(gc_city) <> 'others'
    GROUP BY date_trunc('month',order_Date)::date, bgr
  )
  ,unpivoted AS (
    SELECT bgr, order_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT bgr, order_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT bgr, order_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT bgr, order_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT bgr, order_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT bgr, order_date, 'Pune',  pune FROM base
    UNION ALL SELECT bgr, order_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT bgr, order_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%batter%' 
            THEN 'batter'

            WHEN LOWER(bgr) ILIKE '%red chilli powder%' 
              OR LOWER(bgr) ILIKE '%hing%' 
              OR LOWER(bgr) ILIKE '%kasmiri chilli%' 
              OR LOWER(bgr) ILIKE '%kashmiri chilli%' 
              OR LOWER(bgr) ILIKE '%coriander%' 
              OR LOWER(bgr) ILIKE '%turmeric%' 
              OR LOWER(bgr) ILIKE '%jeera%' 
              OR LOWER(bgr) ILIKE '%spices%'
              OR LOWER(bgr) ILIKE '%garam masala%'
            THEN 'spices'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%' 
            THEN 'sweet_mix'

            WHEN  
              LOWER(bgr) ILIKE '%idli mix%' 
              OR LOWER(bgr) ILIKE '%puliyogare%' 
              OR LOWER(bgr) ILIKE '%instant food mix%' 
              OR LOWER(bgr) ILIKE '%dosa mix%' 
              OR LOWER(bgr) ILIKE '%dhokla%' 
              OR LOWER(bgr) ILIKE '%breakfast_mixes%' 
            THEN 'breakfast'

            WHEN LOWER(bgr) ILIKE '%vermicelli%'  THEN 'vermicelli'

            WHEN LOWER(bgr) ILIKE '%3 minute%' 
            		OR LOWER(bgr) ILIKE '%3%' 
            		OR LOWER(bgr) ILIKE '%minute range%' 
            THEN '3minbreakfast'

            WHEN LOWER(bgr) ILIKE '%drink mix%' then 'health_drink_mix'

            ELSE 'other'
        END AS bgr_map,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_VEG_MASALA",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_BATTER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_SPICES",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweets' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweet_mix' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_SWEET_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP19A_INSTAMART_Y_SWEET_MIX+SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'breakfast' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = '3minbreakfast' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_3_MIN_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_HEALTH_DRINK_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'other' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_OTHER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'vermicelli' THEN metric ELSE 0 END), 0) AS "GRP19_INSTAMART_Y_VERMICELLI",
   COALESCE(SUM(metric), 0) AS "GRP_INSTAMART_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS18_zepto_orders;
create table public.DS18_zepto_orders as (
  WITH base AS (
    SELECT 
      date_trunc('month',order_Date)::date as order_date,
      bgr,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('hyderabad')), 0) AS hyderabad,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('delhi-ncr','delhi','gurugram','noida')), 0) AS delhi,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('chennai')), 0) AS chennai,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('mumbai')), 0) AS mumbai,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('pune')), 0) AS pune,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(reported_offtake_qty) FILTER (WHERE lower(gc_city) NOT IN ('bangalore', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai')),  0) AS other
    FROM mtr_orders.mtr_zepto_orders_mar2025_mar2026 
    WHERE order_Date BETWEEN '2024-01-01' and '2026-03-31' -- and lower(gc_city) <> 'others'
    GROUP BY date_trunc('month',order_Date)::date, bgr
  )
  ,unpivoted AS (
    SELECT bgr, order_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT bgr, order_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT bgr, order_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT bgr, order_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT bgr, order_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT bgr, order_date, 'Pune',  pune FROM base
    UNION ALL SELECT bgr, order_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT bgr, order_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%batter%' 
            THEN 'batter'

            WHEN LOWER(bgr) ILIKE '%red chilli powder%' 
              OR LOWER(bgr) ILIKE '%hing%' 
              OR LOWER(bgr) ILIKE '%kasmiri chilli%' 
              OR LOWER(bgr) ILIKE '%kashmiri chilli%' 
              OR LOWER(bgr) ILIKE '%coriander%' 
              OR LOWER(bgr) ILIKE '%turmeric%' 
              OR LOWER(bgr) ILIKE '%jeera%' 
              OR LOWER(bgr) ILIKE '%spices%'
              OR LOWER(bgr) ILIKE '%garam masala%'
            THEN 'spices'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%' 
            THEN 'sweet_mix'

            WHEN  
              LOWER(bgr) ILIKE '%idli mix%' 
              OR LOWER(bgr) ILIKE '%puliyogare%' 
              OR LOWER(bgr) ILIKE '%instant food mix%' 
              OR LOWER(bgr) ILIKE '%dosa mix%' 
              OR LOWER(bgr) ILIKE '%dhokla%' 
              OR LOWER(bgr) ILIKE '%breakfast_mixes%' 
            THEN 'breakfast'

            WHEN LOWER(bgr) ILIKE '%vermicelli%'  THEN 'vermicelli'

            WHEN LOWER(bgr) ILIKE '%3 minute%' 
            		OR LOWER(bgr) ILIKE '%3%' 
            		OR LOWER(bgr) ILIKE '%minute range%' 
            THEN '3minbreakfast'

            WHEN LOWER(bgr) ILIKE '%drink mix%' then 'health_drink_mix'

            ELSE 'other'
        END AS bgr_map,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_VEG_MASALA",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_BATTER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_SPICES",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweets' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweet_mix' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_SWEET_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP20A_ZEPTO_Y_SWEET_MIX+SWEETS",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'breakfast' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = '3minbreakfast' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_3_MIN_BREAKFAST",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_HEALTH_DRINK_MIX",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'other' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_OTHER",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'vermicelli' THEN metric ELSE 0 END), 0) AS "GRP20_ZEPTO_Y_VERMICELLI",
   COALESCE(SUM(metric), 0) AS "GRP_ZEPTO_Y_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS12_AMAZON_orders;
create table public.DS12_AMAZON_orders as (
  WITH base AS (select date_trunc('month',order_Date)::date as order_date, category as bgr, sum(units_served) as qty
        from mtr_orders.mtr_amazon_orders_monthwise_jan2023_mar2026 maomjm 
        where order_date between '2023-01-01' and '2024-12-31'
        group by date_trunc('month',order_Date)::date,category
        union all 
        select date_trunc('month',order_Date)::date as order_date, category as bgr, sum(units_ordered) as qty
        from mtr_orders.mtr_amazon_orders_daywise_jan2025_oct2025
        where order_date between '2025-01-01' and '2025-10-31'
        group by date_trunc('month',order_Date)::date,category
        union all
        select date_trunc('month',order_Date)::date as order_date, category as bgr, sum(total_units_ordered) as qty
        from mtr_orders.mtr_amazon_orders_monthwise_nov2025 maomn 
        group by date_trunc('month',order_Date)::date,category
        union all
        select date_trunc('month',order_Date)::date as order_date, category as bgr, sum(units_served) as qty
        from mtr_orders.mtr_amazon_orders_monthwise_jan2023_mar2026 maomjm 
        where order_date between '2026-01-01' and '2026-12-31'
        group by date_trunc('month',order_Date)::date,category
    ),
  categorized AS (
    SELECT 
      order_Date as "Date",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%batter%' 
            THEN 'batter'

            WHEN LOWER(bgr) ILIKE '%red chilli powder%' 
              OR LOWER(bgr) ILIKE '%hing%' 
              OR LOWER(bgr) ILIKE '%kasmiri chilli%' 
              OR LOWER(bgr) ILIKE '%kashmiri chilli%' 
              OR LOWER(bgr) ILIKE '%coriander%' 
              OR LOWER(bgr) ILIKE '%turmeric%' 
              OR LOWER(bgr) ILIKE '%jeera%' 
              OR LOWER(bgr) ILIKE '%spices%'
              OR LOWER(bgr) ILIKE '%garam masala%'
            THEN 'spices'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%' 
            THEN 'sweet_mix'

            WHEN  
              LOWER(bgr) ILIKE '%idli mix%' 
              OR LOWER(bgr) ILIKE '%puliyogare%' 
              OR LOWER(bgr) ILIKE '%instant food mix%' 
              OR LOWER(bgr) ILIKE '%dosa mix%' 
              OR LOWER(bgr) ILIKE '%dhokla%' 
              OR LOWER(bgr) ILIKE '%breakfast_mixes%' 
            THEN 'breakfast'

            WHEN LOWER(bgr) ILIKE '%vermicelli%'  THEN 'vermicelli'

            WHEN LOWER(bgr) ILIKE '%3 minute%' 
            		OR LOWER(bgr) ILIKE '%3%' 
            		OR LOWER(bgr) ILIKE '%minute range%' 
            THEN '3minbreakfast'

            WHEN LOWER(bgr) ILIKE '%drink mix%' then 'health_drink_mix'

            ELSE 'other'
        END AS bgr_map,
      qty as metric
    FROM base
    WHERE order_Date BETWEEN '2024-01-01' and '2026-03-31' 
  )
  SELECT 
    "Date",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_VEG_MASALA_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_BATTER_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_SPICES_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweets' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_SWEETS_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'sweet_mix' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_SWEET_MIX_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP14A_AMAZON_Y_SWEET_MIX+SWEETS_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'breakfast' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_BREAKFAST_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = '3minbreakfast' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_3_MIN_BREAKFAST_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_HEALTH_DRINK_MIX_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'other' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_OTHER_NOGEO",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'vermicelli' THEN metric ELSE 0 END), 0) AS "GRP14_AMAZON_Y_VERMICELLI_NOGEO",
   COALESCE(SUM(metric), 0) AS "GRP_AMAZON_Y_ALL_NOGEO"
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.DS1_tv_spends;
create table public.DS1_tv_spends as (
  WITH base AS (
    SELECT 
      date_trunc('month',campaign_Date)::date as campaign_Date,
      category as bgr,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'kar'), 0) AS bangalore,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'ap/tel'), 0) AS hyderabad,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'tn'), 0) AS chennai,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'none'), 0) AS pune,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'none'), 0) AS mumbai,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'none'), 0) AS kolkata,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'none'), 0) AS delhi,
      COALESCE(SUM(net_cost) FILTER (WHERE lower(market) = 'none'), 0) AS other
    FROM mtr_other_Ads.mtr_tv_spends_impressions_2024_mar2026 
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
    GROUP BY date_trunc('month',campaign_Date)::date, bgr
  )
  ,unpivoted AS (
    SELECT bgr, campaign_Date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT bgr, campaign_Date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT bgr, campaign_Date, 'Chennai',  chennai FROM base
    UNION ALL SELECT bgr, campaign_Date, 'Pune',  pune FROM base
    UNION ALL SELECT bgr, campaign_Date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT bgr, campaign_Date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT bgr, campaign_Date, 'Delhi',  delhi FROM base
    UNION ALL SELECT bgr, campaign_Date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
            WHEN LOWER(bgr) ILIKE '%sambar powder%' 
              OR LOWER(bgr) ILIKE '%veg masala%' 
              OR LOWER(bgr) ILIKE '%veg_masalas%' 
              OR LOWER(bgr) ILIKE '%rasaam powder%' 
              OR LOWER(bgr) ILIKE '%rasam powder%' 
              OR LOWER(bgr) ILIKE '%chutney powder%' 
              OR LOWER(bgr) = 'masalas'
            THEN 'veg_masala'

            WHEN LOWER(bgr) ILIKE '%sweets%' 
              AND LOWER(bgr) NOT ILIKE '%sweet mixes%' 
            THEN 'sweets'

            WHEN LOWER(bgr) ILIKE '%sweet mixes%'  
            OR LOWER(bgr) IN ('sweets +sweet mixes' , 'sweets + sweet mixes')
            THEN 'sweet_mix'

            ELSE 'other'
        END AS bgr_map,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
   COALESCE(SUM(CASE WHEN lower(bgr_map) = 'veg_masala' THEN metric ELSE 0 END), 0) AS "GRP1_TV_SPENDS_MD_VEG_MASALA",
   COALESCE(SUM(CASE WHEN lower(bgr_map) IN ('sweet_mix','sweets') THEN metric ELSE 0 END), 0) AS "GRP1_TV_SPENDS_MD_SWEET_MIX+SWEETS",
   COALESCE(SUM(metric), 0) AS "GRP_TV_SPENDS_MD_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS6_fb_Ads;
create table public.DS6_fb_Ads as (
  with base as (
    select 
    date_trunc('month',campaign_Date)::date as campaign_Date,
    objective,
    campaign_name,
    campaign_type,
    platform,
    ad_set_name,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) as Bangalore,
    COALESCE(SUM(spend) FILTER (WHERE region ='Delhi'), 0) as Delhi,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Maharashtra') * 0.8, 0) as Mumbai,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Maharashtra') * 0.2, 0) as Pune,
    COALESCE(SUM(spend) FILTER (WHERE region in('Andhra Pradesh','Telangana')), 0) as Hyderabad,
    COALESCE(SUM(spend) FILTER (WHERE region ='Tamil Nadu'), 0) as Chennai,
    COALESCE(SUM(spend) FILTER (WHERE region ='West Bengal'), 0) as Kolkata,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Uttarakhand', 'Jharkhand', 'Rajasthan', 'Gujarat', 'Himachal Pradesh', 'Kerala', 'Assam', 
    'Madhya Pradesh','Tripura','Sikkim','Chhattisgarh','Jammu and Kashmir','Goa','Odisha','Meghalaya','Arunachal Pradesh','Punjab region','Bihar',
    'Punjab','Puducherry','Nagaland','Mizoram','Haryana','Chandigarh','Uttar Pradesh','Manipur')), 0) AS Other
    from mtr_fb_ads.mtr_fb_ads_2024_mar2026_mapped 
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
    group by date_trunc('month',campaign_Date)::date,objective,campaign_name,ad_set_name,campaign_type,platform
  ),
  pivot as (
    SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date AS "Date", 'Bangalore' AS "Geo",Bangalore AS metric FROM base
      UNION ALL SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date, 'Delhi', Delhi FROM base
      UNION ALL SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date, 'Mumbai', Mumbai FROM base
      UNION ALL SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date, 'Hyderabad', Hyderabad FROM base
      UNION ALL SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date, 'Chennai', Chennai FROM base
      UNION ALL SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date, 'Pune', Pune FROM base
      UNION ALL SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date, 'Kolkata', Kolkata FROM base
      UNION ALL SELECT campaign_type, platform, objective, campaign_name,ad_set_name,campaign_date, 'Other', Other FROM base
  ),
  categorised as (
    select
    "Date",
    "Geo",
    objective,
  	CASE 

      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'SambarMix _IG&FB_Custom_18 - 65_MF_Bengaluru_CPM'                 THEN 'cpas_blinkit_batter'

      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'SambarMasala_automatic_Custom_All_Both_Batter and Mixes-BLR_CPM'                 THEN 'cpas_swiggy_batter'

      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Poha_Automatic_Snacks & Munchies_22-45_All_Snacks & Munchies_CPM - Copy'                 THEN 'cpas_blinkit_3min'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Poha_Automatic_Noodles & Pasta_22-45_All_Noodles & Pasta_CPM - Copy'                 THEN 'cpas_blinkit_3min'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Poha_Automatic_Ready to Cook/Eat_22-45_All_Noodles & Pasta_CPM - Copy'                 THEN 'cpas_blinkit_3min'


      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'MTR Purchasers LLA 0 -1%'                 THEN 'cpas_blinkit_BFM_BATTER'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Instant & Frozen Food - Traffic'                 THEN 'cpas_blinkit_BFM_BATTER'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Dairy & Breakfast - Traffic - New'                 THEN 'cpas_blinkit_BFM_BATTER'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Batter, Ready to cook - Sale'                 THEN 'cpas_blinkit_BFM_BATTER'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Dairy & Breakfast_Traffic'                 THEN 'cpas_blinkit_BFM_BATTER'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'Dyanmic-Retargeting-Dailybudget'                 THEN 'cpas_blinkit_BFM_BATTER'


      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'SambarMasala_automatic_Custom_All_Both_LAL 1%-BLR_CPM'                 THEN 'cpas_swiggy_veg_masala'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'SambarMasala_automatic_Custom_All_Both_Retargeting-BLR_CPM'                 THEN 'cpas_swiggy_veg_masala'


      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'RTE_CPAS_automatic_Custom_All_Both_RTE Sweets-BangaloreRem_CPM'                 THEN 'cpas_swiggy_sweet'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'RTE_CPAS_automatic_Custom_All_Both_RTE Sweets-Hyderabad_CPM'                 THEN 'cpas_swiggy_sweet'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'RTE_CPAS_automatic_Custom_All_Both_RTE Sweets-Bangalore_CPM'                 THEN 'cpas_swiggy_sweet'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'RTE_CPAS_automatic_Custom_All_Both_RTE Sweets-HyderabadRem_CPM'                 THEN 'cpas_swiggy_sweet'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'RTE_CPAS_automatic_Custom_All_Both_RTE Sweets-Chennai_CPM'                 THEN 'cpas_swiggy_sweet'
      WHEN lower(campaign_type) = 'cpas' and ad_set_name = 'RTE_CPAS_automatic_Custom_All_Both_RTE Sweets-ChennaiRem_CPM'                 THEN 'cpas_swiggy_sweet'



	    when lower(campaign_type) = 'cpas' and lower(platform) = 'swiggy' and campaign_name ilike '%sweet%'                      THEN 'cpas_swiggy_sweet'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'swiggy' and campaign_name ilike '%fresh%'                      THEN 'cpas_swiggy_fresh'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'swiggy' and campaign_name ilike '%prakriti%'                   THEN 'cpas_swiggy_spices'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'swiggy' and (campaign_name not ilike '%prakriti%'  
        OR campaign_name not ilike '%fresh%' or campaign_name not ilike '%sweet%')                                             THEN 'cpas_swiggy_other'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'blinkit' and campaign_name ilike '%poha%'                      THEN 'cpas_blinkit_3min'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'blinkit' and campaign_name ilike '%fresh%'                     THEN 'cpas_blinkit_fresh'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'blinkit' and campaign_name ilike '%prakriti%'                  THEN 'cpas_blinkit_spices'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'blinkit' and (campaign_name not ilike '%prakriti%'  
        OR campaign_name not ilike '%fresh%' or campaign_name not ilike '%poha%')                                              THEN 'cpas_blinkit_other'

	    when lower(campaign_type) = 'cpas' and lower(platform) = 'zepto'                                                         THEN 'cpas_zepto'

	    when lower(campaign_type) = 'cpas' and campaign_name ilike '%BFM%'                                                       THEN 'cpas_other_breakfast'
	    when lower(campaign_type) = 'cpas' and campaign_name ilike '%sweet%'                                                     THEN 'cpas_other_sweet'
	    when lower(campaign_type) = 'cpas' and campaign_name ilike '%batter%'                                                    THEN 'cpas_other_batter'
	    when lower(campaign_type) = 'cpas' and campaign_name ilike '%masala%'                                                    THEN 'cpas_other_veg_masala'
	    
      WHEN lower(campaign_type) = 'engagement'                                                                                     THEN 'horizontal' 
	    
		  WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%' or campaign_name ilike '%Parathas%' 
	    or ad_set_name ilike '%Malabar Parota%' 
	    or ad_set_name ilike '%Malabar Parotas%'   or ad_set_name ilike '%Malabar-Parotas%' or ad_set_name ilike '%Sambhar_Paste%'
	    or ad_set_name ilike '%Sambar Paste%'                                                                                     THEN 'fresh' 
	    
	    --helath drink mix
	    when  campaign_name ILIKE '%Badam Drink%'or campaign_name ILIKE '%Badam%' or campaign_name ILIKE '%Badaam%' 
	    or ad_set_name ilike '%Badam Drink%' or ad_set_name ilike '%Badam-drink%'
	    or ad_set_name ilike '%Badam_Mix%' or ad_set_name ilike '%Badam%'                                                         THEN 'health_drink_mix'
	    
	       --     other
	    when campaign_name ilike '%Karuda-Swada%' or campaign_name ilike '%Karunada-Swada%'  OR campaign_name ILIKE '%Minute%'
	    or campaign_name ilike '%Karunada Swada%'  or campaign_name ilike '%Karunadu Swada%' 
	    or campaign_name ilike '%Lunchbox%'  or campaign_name ilike '%MINUTE FRESH %' or campaign_name ilike '%Minute-Range%' or campaign_name ILIKE '%Zepto%'
	    or campaign_name ILIKE '%Swiggy%'or campaign_name ILIKE '%MINUTE FRESH%' or campaign_name ILIKE '%MinuteFresh%'
	    or  campaign_name ILIKE '%Vermicelli%' or ad_set_name ilike '%Vermicelli%' or ad_set_name ilike '%Samosa_Mix%'
	    or ad_set_name ilike '%Minuteverse%' or ad_set_name ilike '%Minute Rangers%'  or ad_set_name ilike '%KarunaduSwada%'   
	    or ad_set_name ilike '%Karunadu Swada%'                                                                                    THEN 'other'
	  
	     --  Veg Masalas
	    WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
	    OR campaign_name ILIKE '%Dhokla%' OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' 
	    OR campaign_name ILIKE '%Puliyogare%'OR campaign_name ILIKE '%PULIOGARE%'OR campaign_name ILIKE '%PULIYOGRE%' 
	    OR campaign_name ILIKE '%Sambhar%'
	    or ad_set_name ilike '%channa masala%'  or ad_set_name ilike '%Masala%'  or ad_set_name ilike '%Sambar%'
	    or ad_set_name ilike '%Puilogre%' or ad_set_name ilike '%Byadagi-Chilli-Powder%' or ad_set_name ilike '%Puliogare%'
	    OR ad_set_name ILIKE '%Rasam%' OR ad_set_name ILIKE '%SambarMasala%'                                                       THEN 'veg_masalas'
	    
	         --    blinkit
	    WHEN campaign_name ILIKE '%blinkit%'                                                                                       THEN 'blinkit'
	  
		    -- Batter 
	    WHEN campaign_name ILIKE '%Batter%'or campaign_name ILIKE '%MINUTEFRESH%'  or campaign_name ILIKE '%Dosabatter%'
	    or campaign_name ILIKE '%Red-Rice%'or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
	    or campaign_name ILIKE '%Red_Rice%'
	    or  ad_set_name ilike'%Batter%' or  ad_set_name ilike'%Dosabatter%'or  ad_set_name ilike'%Red Rice%'                       THEN 'batter'
	    
	           -- 2.sweet+ Sweet Mixes
	    WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
	    OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%'  or campaign_name ILIKE '%Sweet Mixes%'
	    OR campaign_name ILIKE '%Indian Sweets%' OR campaign_name ILIKE '%GJ%'OR campaign_name ILIKE '%Coconut Barfi%'
	    OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
	    OR campaign_name ILIKE '%barfi%'
	    or ad_set_name ilike '%sweets%' or ad_set_name ilike '%Shenga Holige%'  or ad_set_name ilike '%Eli Kadabu%'
      or ad_set_name ilike '%Payasam%' or ad_set_name ilike '%Halwa%' or  ad_Set_name ilike '%Gulab Jamun%'
      or ad_set_name ilike '%Gulab-Jamun%'                                                                                        THEN 'sweet_sweets_mixes'
   
	    -- 4. Breakfast Mixes
      WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%' OR campaign_name ILIKE '%Puliyogare%'
      OR campaign_name ILIKE '%PULIOGARE%'OR campaign_name ILIKE '%PULIYOGRE%' OR campaign_name ILIKE '%BFM%' 
      OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%'
      OR campaign_name ILIKE '%Poha Mix%' OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'
      OR ad_set_name ILIKE '%Breakfast Poha%' OR campaign_name ILIKE '%Vada%'OR campaign_name ILIKE '%Upma%'
      OR ad_set_name ILIKE '%Dosa%' OR ad_set_name ILIKE '%Idli%' OR ad_set_name ILIKE '%Uttappam%'
      OR ad_set_name ILIKE '%BFM%'   OR ad_set_name ILIKE '%Sambar Mix%'                                                          THEN 'breakfast_mixes'

    
        -- 1. 3 Minute Breakfast
      WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' 
      OR campaign_name ILIKE '%3Min_Poha%' OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' 
      OR campaign_name ILIKE '%poha 3 min%' OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' 
      or ad_set_name ilike '%3 Minute Poha%' OR ad_set_name ILIKE '%Poha%'OR ad_set_name ILIKE '%Seviyan Upma%' 
      OR ad_set_name ILIKE '%Minute Poha%' OR ad_set_name ILIKE '%Triple Triumph Poha%'
      or ad_set_name ilike '%3-minute-breakfast%'OR ad_set_name ILIKE '%Seviyan-Upma%' OR ad_set_name ILIKE '%3Minute%' 
      OR ad_set_name ILIKE '%3 Minute%' OR ad_set_name ILIKE '%Minute%'                                                           THEN '3_minute_breakfast'
    
    -- 5. Spices
      WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
      OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
      OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
      OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                         THEN 'spices'

      
      --influencer
      WHEN campaign_name ILIKE '%INFLUENCER%'                                                                                     THEN 'influencer'
    
      --horizontal
      WHEN campaign_name ILIKE '%Engagement%' or campaign_name ILIKE '%Reach%' or campaign_name ILIKE '%Traffic%'
      or campaign_name ILIKE '%Sale%'								                                                                              THEN 'horizontal'
     
	  end as product_cat, 
    metric
    from pivot
  )
  select 
    "Date",
    "Geo",

  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mixes' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_SWEET+SWEET_MIXES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_BATTER",
    COALESCE(SUM(CASE WHEN lower(product_cat) = 'horizontal' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_HORIZONTAL",
    COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_BFM",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'influencer' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_INFLUENCER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_OTHER",
 	  COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_FRESH",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_blinkit_bfm_batter' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_BLINKIT_BFM_BATTER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_blinkit_3min' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_BLINKIT_3MIN",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_VEG_MASALAS",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_swiggy_sweet' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_CPAS_SWIGGY_SWEET",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_blinkit_batter' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_BLINKIT_BATTER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_swiggy_veg_masala' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_CPAS_SWIGGY_VEG_MASALA",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_swiggy_batter' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_CPAS_SWIGGY_BATTER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_blinkit_fresh' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_BLINKIT_FRESH",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_swiggy_fresh' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_SWIGGY_FRESH",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_zepto' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_ZEPTO_OTHER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_swiggy_spices' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_SWIGGY_SPICES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_other_sweet' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_OTHER_SWEET",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_blinkit_spices' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_BLINKIT_SPICES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_other_batter' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_OTHER_BATTER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_other_breakfast' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_OTHER_BFM",
    COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_HEALTH_DRINK_MIX",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_other_veg_masala' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_OTHER_VEG_MASALA",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'cpas_blinkit_other' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_CPAS_BLINKIT_OTHER",
    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP7_META_MD_SPENDS_PRDT_3MIN",


    COALESCE(SUM(CASE WHEN lower(product_cat) ILIKE '%blinkit%' THEN metric ELSE 0 END), 0) AS "GRP_META_MD_SPENDS_CPAS_BLINKIT_ALL_PRODUCTS",
    COALESCE(SUM(CASE WHEN lower(product_cat) ILIKE '%swiggy%' THEN metric ELSE 0 END), 0) AS "GRP_META_MD_SPENDS_CPAS_SWIGGY_ALL_PRODUCTS",
    COALESCE(SUM(CASE WHEN lower(product_cat) ILIKE '%zepto%' THEN metric ELSE 0 END), 0) AS "GRP_META_MD_SPENDS_CPAS_ZEPTO_ALL_PRODUCTS",
    COALESCE(SUM(CASE WHEN lower(product_cat) ILIKE '%cpas_other%' THEN metric ELSE 0 END), 0) AS "GRP_META_MD_SPENDS_CPAS_OTHER_ALL_PRODUCTS",

    COALESCE(SUM(CASE WHEN lower(objective)= 'engagement' THEN metric ELSE 0 END), 0) AS "GRP8_META_MD_SPENDS_OBJ_ENGAGEMENT",
  	COALESCE(SUM(CASE WHEN lower(objective) = 'traffic' THEN metric ELSE 0 END), 0) AS "GRP8_META_MD_SPENDS_OBJ_TRAFFIC",
  	COALESCE(SUM(CASE WHEN lower(objective) = 'sales' THEN metric ELSE 0 END), 0) AS "GRP8_META_MD_SPENDS_OBJ_SALES",
  	COALESCE(SUM(CASE WHEN lower(objective) = 'awareness' THEN metric ELSE 0 END), 0) AS "GRP8_META_MD_SPENDS_AWARENESS",
  
  	COALESCE(SUM(metric), 0) AS "META_MD_SPENDS_ALL" 

  FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS2_google_ads;
create table public.DS2_google_ads as (
  with base as (
    select 
      date_trunc('month',campaign_Date)::date as campaign_date,
      campaign_type,
      campaign_name,
      region,
      COALESCE(SUM(spends) FILTER (WHERE city = 'Bengaluru'), 0) AS Bangalore,
      COALESCE(SUM(spends) FILTER (WHERE city IN ('Delhi','New Delhi')), 0) AS Delhi,
      COALESCE(SUM(spends) FILTER (where city ='Mumbai'), 0) AS Mumbai,
      COALESCE(SUM(spends) FILTER (WHERE city  = 'Hyderabad' or region = 'Andhra Pradesh'), 0) AS Hyderabad,
      COALESCE(SUM(spends) FILTER (WHERE city ='Chennai'), 0) as Chennai,
      COALESCE(SUM(spends) FILTER (WHERE city ='Pune'), 0) AS Pune,
      COALESCE(SUM(spends) FILTER (WHERE city ='Kolkata'), 0) AS Kolkata,
      COALESCE(SUM(spends) FILTER (WHERE city NOT IN ('Bengaluru','Delhi','New Delhi', 'Mumbai','Hyderabad','Chennai','Pune','Kolkata') AND region != 'Andhra Pradesh'), 0) AS Other
    from mtr_gads.mtr_gads_city_2024_mar2026  
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
    group by date_trunc('month',campaign_Date)::date,campaign_type,campaign_name,region
  ),
  pivot as (
    SELECT campaign_type,campaign_name,campaign_date AS "Date", 'Bangalore' AS "Geo",Bangalore AS metric FROM base
      UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Delhi', Delhi FROM base
      UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Mumbai', Mumbai FROM base
      UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Hyderabad', Hyderabad FROM base
      UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Chennai', Chennai FROM base
      UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Pune', Pune FROM base
      UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Kolkata', Kolkata FROM base
      UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Other', Other FROM base
  ),
  categorised as (
    select
      "Date",
      "Geo",
      campaign_type,
  	  CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'

        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 

        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'

        WHEN campaign_name ilike '%YouTube%'                                                                                                 THEN 'youtube'
        
        else 'other'

      end as product_cat, 
      metric
      from pivot
  )
  select 
    "Date",
    "Geo",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SPENDS_PRDT_VEG_MASALAS",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SPENDS_PRDT_SWEET+SWEET_MIXES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SPENDS_PRDT_BATTER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SPENDS_PRDT_FRESH",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SPENDS_PRDT_OTHER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SPENDS_PRDT_BFM",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'youtube' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SPENDS_YOUTUBE",
  
    COALESCE(SUM(CASE WHEN campaign_type= 'Video' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_SPENDS_VIDEO",
  	COALESCE(SUM(CASE WHEN campaign_type = 'Display' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_SPENDS_DISPLAY",

  	COALESCE(SUM(metric), 0) AS "GOOGLE_MD_SPENDS_ALL" 
  
  FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS7_amazon_Ads;
create table public.DS7_amazon_Ads as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Badam Drink%' or campaign_name ILIKE '%Badam%'  or campaign_name ILIKE '%Badaam%'                         THEN 'health_drink_mix'

        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'



        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'

        WHEN campaign_name ILIKE '%Paneer Butter Masala%' OR campaign_name ILIKE '%Vegetable Pulao%' 
          OR campaign_name ILIKE '%Dal Makhani%' OR campaign_name ILIKE '%Palak Paneer%' OR campaign_name ILIKE '%Pav Bhaji Mix%' 
          OR campaign_name ILIKE '%Pulao%' OR campaign_name ILIKE '%Dal Makhni%' or campaign_name ILIKE '%Pavbhaji Mix%'                      THEN 'meals'
        
        else 'other'

      end as product_cat, 
      spend as metric
      from mtr_other_ads.mtr_amazon_monthly_ads_2023_2026 mama 
      WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
  )
  select 
    "Date",

  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_VEG_MASALAS_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_BFM_NOGEO",
    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_3MIN_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_SWEET+SWEET_MIXES_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_HEALTH_DRINK_MIX_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_SPICES_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_OTHER_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'meals' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_MEALS_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP9_AMAZON_MD_SPENDS_PRDT_BATTER_NOGEO",

  	COALESCE(SUM(metric), 0) AS "AMAZON_MD_SPENDS_ALL_NOGEO" 
  
  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.DS9_Bigbasket_ads;
create table public.DS9_Bigbasket_ads as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'


        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'

        
        else 'other'

      end as product_cat, 
      spend as metric
      from mtr_other_ads.mtr_bigbasket_ads_10apr2025_mar2026
      WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
  )
  select 
    "Date",

   	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP11_BIGBASKET_MD_SPENDS_PRDT_OTHER_NOGEO",
   	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP11_BIGBASKET_MD_SPENDS_PRDT_BFM_NOGEO",
   	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP11_BIGBASKET_MD_SPENDS_PRDT_VEG_MASALAS_NOGEO",
   	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP11_BIGBASKET_MD_SPENDS_PRDT_SPICES_NOGEO",
    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP11_BIGBASKET_MD_SPENDS_PRDT_3MIN_NOGEO",

   	COALESCE(SUM(metric), 0) AS "BIGBASKET_MD_SPENDS_ALL_NOGEO" 

  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.ds10_blinkit_pd_recommendation;
create table public.ds10_blinkit_pd_recommendation as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'


        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'

        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'

        
        else 'other'

      end as product_cat, 
    estimated_budget_consumed as metric
    from mtr_other_ads.mtr_blinkit_ads_product_recommendation_7jan2025_march2026
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
  )
  select 
    "Date",

  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP12_BLINKITPR_MD_SPENDS_PRDT_BATTER_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP12_BLINKITPR_MD_SPENDS_PRDT_VEG_MASALAS_NOGEO",
    COALESCE(SUM(CASE WHEN lower(product_cat)= '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP12_BLINKITPR_MD_SPENDS_PRDT_3MIN_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP12_BLINKITPR_MD_SPENDS_PRDT_SPICES_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP12_BLINKITPR_MD_SPENDS_PRDT_BFM_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP12_BLINKITPR_MD_SPENDS_PRDT_FRESH_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP12_BLINKITPR_MD_SPENDS_PRDT_OTHER_NOGEO",

  	COALESCE(SUM(metric), 0) AS "BLINKITPR_MD_SPENDS_ALL_NOGEO" 

  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.ds8_flipkart_Ads;
create table public.ds8_flipkart_Ads as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Badam Drink%' or campaign_name ILIKE '%Badam%'  or campaign_name ILIKE '%Badaam%'                         THEN 'health_drink_mix'


        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'

        WHEN campaign_name ILIKE '%Paneer Butter Masala%' OR campaign_name ILIKE '%Vegetable Pulao%' 
          OR campaign_name ILIKE '%Dal Makhani%' OR campaign_name ILIKE '%Palak Paneer%' OR campaign_name ILIKE '%Pav Bhaji Mix%' 
          OR campaign_name ILIKE '%Pulao%' OR campaign_name ILIKE '%Dal Makhni%' or campaign_name ILIKE '%Pavbhaji Mix%'                      THEN 'meals'

        
        else 'other'

      end as product_cat, 
    ad_spend as metric
    from mtr_other_ads.mtr_flipkart_grocery_monthly_ads_aug2023_feb2026
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
  )
  select 
    "Date",

    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_3MIN_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_BFM_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_HEALTH_DRINK_MIX_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'meals' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_MEALS_NOGEO", 
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_OTHER_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_SPICES_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_SWEET+SWEET_MIXES_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP10_FLIPKART_GROC_MD_SPENDS_PRDT_VEG_MASALAS_NOGEO",

  	COALESCE(SUM(metric), 0) AS "FLIPKART_GROC_MD_SPENDS_ALL_NOGEO" 
  

  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.DS11_flipkart_min;
create table public.DS11_flipkart_min as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'


        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'


        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'

        
        else 'other'

      end as product_cat, 
    ad_spend as metric
    from mtr_other_ads.mtr_flipkart_minutes_monthly_ads_may2025_feb2026
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
  )
  select 
    "Date",

    COALESCE(SUM(CASE WHEN lower(product_cat)= '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP13_FLIPKART_MIN_MD_SPENDS_PRDT_3MIN_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP13_FLIPKART_MIN_MD_SPENDS_PRDT_BATTER_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP13_FLIPKART_MIN_MD_SPENDS_PRDT_FRESH_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP13_FLIPKART_MIN_MD_SPENDS_PRDT_OTHER_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP13_FLIPKART_MIN_MD_SPENDS_PRDT_SWEET+SWEET_MIXES_NOGEO",

  	COALESCE(SUM(metric), 0) AS "FLIPKART_MIN_MD_SPENDS_ALL_NOGEO" 
  

  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.DS3_zepto_Ads;
create table public.DS3_zepto_Ads as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Badam Drink%' or campaign_name ILIKE '%Badam%'  or campaign_name ILIKE '%Badaam%'                         THEN 'health_drink_mix'

        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'

        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'

        
        else 'other'

      end as product_cat, 
    spend as metric
    from mtr_other_ads.mtr_zepto_monthly_ads_jan2025_feb2026
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31'
  )
  select 
    "Date",

    COALESCE(SUM(CASE WHEN lower(product_cat)= '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_3MIN_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_BATTER_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_BFM_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_FRESH_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_HEALTH_DRINK_MIX_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_OTHER_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_SPICES_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_SWEET+SWEET_MIXES_NOGEO",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP4_ZEPTO_MD_SPENDS_PRDT_VEG_MASALAS_NOGEO",

  	COALESCE(SUM(metric), 0) AS "ZEPTO_MD_SPENDS_ALL_NOGEO" 

  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.ds5_blinkit_pd_listing;
create table public.ds5_blinkit_pd_listing as (
  WITH base AS (
    SELECT 
      date_trunc('month',campaign_date)::date as campaign_date,
      campaign_name,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('hyderabad','andhra pradesh')), 0) + COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('hyd-chen'))*0.6, 0) AS hyderabad,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('delhi-ncr','delhi','gurugram','noida')), 0) AS delhi,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('chennai')), 0) + COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('hyd-chen'))*0.4, 0) AS chennai,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('mumbai')), 0) + COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('mum-pune'))*0.8, 0) AS mumbai,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('pune')), 0) + COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('mum-pune'))*0.2, 0) AS pune,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(estimated_budget_consumed) FILTER (WHERE lower(region) NOT IN ('bangalore', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai','hyd-chen','mum-pune','andhra pradesh')),  0) AS other
    FROM mtr_other_ads.mtr_blinkit_ads_product_listing_7jan2025_march2026 
    WHERE campaign_date BETWEEN '2024-01-01' and '2026-03-31' and lower(region) <> 'unmapped'
    GROUP BY date_trunc('month',campaign_date)::date, campaign_name
  )
  ,unpivoted AS (
    SELECT campaign_name, campaign_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Pune',  pune FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Badam Drink%' or campaign_name ILIKE '%Badam%'  or campaign_name ILIKE '%Badaam%'                         THEN 'health_drink_mix'

        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'

        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'


        else 'other'

      end as product_cat, 
    metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",

  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_BFM",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_BATTER",
    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_3MIN",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_VEG_MASALAS",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_SPICES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_FRESH",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_SWEET+SWEET_MIXES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_HEALTH_DRINK_MIX",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_OTHER",

  	COALESCE(SUM(metric), 0) AS "BLINKITPL_MD_SPENDS_ALL" 
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.ds5_blinkit_pd_listing_national;
create table public.ds5_blinkit_pd_listing_national as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Badam Drink%' or campaign_name ILIKE '%Badam%'  or campaign_name ILIKE '%Badaam%'                         THEN 'health_drink_mix'

        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'

        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'


        else 'other'

      end as product_cat, 
    estimated_budget_consumed as metric
    from mtr_other_ads.mtr_blinkit_ads_product_listing_7jan2025_march2026
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31' and lower(region) = 'unmapped'
  )
  select 
  "Date",

  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_BFM_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_BATTER_NATIONAL",
    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_3MIN_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_VEG_MASALAS_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_SPICES_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_FRESH_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_SWEET+SWEET_MIXES_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_HEALTH_DRINK_MIX_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP6_BLINKITPL_MD_SPENDS_PRDT_OTHER_NATIONAL",

  	COALESCE(SUM(metric), 0) AS "BLINKITPL_MD_SPENDS_ALL_NATIONAL" 

  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);

DROP TABLE IF EXISTS public.DS4_swiggy_Ads;
create table public.DS4_swiggy_Ads as (
  WITH base AS (
    SELECT 
      date_trunc('month',campaign_date)::date as campaign_date,
      campaign_name,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) IN ('bangalore','bengaluru')), 0) AS bangalore,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) IN ('hyderabad','andhra pradesh')), 0) AS hyderabad,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) IN ('delhi-ncr','delhi','gurugram','noida')), 0) AS delhi,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) IN ('chennai')), 0) AS chennai,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) IN ('mumbai')), 0)AS mumbai,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) IN ('pune')), 0) AS pune,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) IN ('kolkata')), 0) AS kolkata,
      COALESCE(SUM(total_budget_burnt) FILTER (WHERE lower(region) NOT IN ('bangalore', 'bengaluru', 'hyderabad', 'kolkata', 'pune', 'delhi-ncr', 'delhi', 'gurugram', 'noida','gurgaon', 'chennai', 'mumbai','hyd-chen','mum-pune','andhra pradesh')),  0) AS other
    FROM mtr_other_ads.mtr_swiggy_monthly_ads_april2025_april2026 
    WHERE campaign_date BETWEEN '2024-01-01' and '2026-03-31' and lower(region) <> 'unmapped'
    GROUP BY date_trunc('month',campaign_date)::date, campaign_name
  )
  ,unpivoted AS (
    SELECT campaign_name, campaign_date AS "Date", 'Bangalore' AS "Geo",  bangalore AS metric FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Hyderabad',  hyderabad FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Delhi',  delhi FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Chennai',  chennai FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Mumbai',  mumbai FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Pune',  pune FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Kolkata',  kolkata FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Other',  other FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Badam Drink%' or campaign_name ILIKE '%Badam%'  or campaign_name ILIKE '%Badaam%'                         THEN 'health_drink_mix'

        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'

        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'


        else 'other'

      end as product_cat, 
    metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",

    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_3MIN",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_BATTER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_BFM",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_FRESH",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_HEALTH_DRINK_MIX",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_OTHER",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_SPICES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_SWEET+SWEET_MIXES",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_VEG_MASALAS",

  	COALESCE(SUM(metric), 0) AS "SWIGGY_MD_SPENDS_ALL" 
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

DROP TABLE IF EXISTS public.DS4_swiggy_Ads_national;
create table public.DS4_swiggy_Ads_national as (
  with base as (
    select date_trunc('month',campaign_Date)::date as "Date",
    CASE 

        WHEN campaign_name ILIKE '%3 Minute%' OR campaign_name ILIKE '%Instant Food%' OR campaign_name ILIKE '%3Min_Poha%' 
          OR campaign_name ILIKE '%3Min_Upma%' OR campaign_name ILIKE '%3Min%' OR campaign_name ILIKE '%poha 3 min%' 
          OR campaign_name ILIKE '%Poha%' OR campaign_name ILIKE '%3 Min%' OR campaign_name ILIKE '%Minute%'
          OR campaign_name ILIKE '%3_Min_Upma%'                                                                                              THEN '3_minute_breakfast'


        WHEN campaign_name ILIKE '%Sweets%' OR campaign_name ILIKE '%Sweet%' OR campaign_name ILIKE '%Mysore-Pak%' 
          OR campaign_name ILIKE '%GULAB_JAMUN%'OR campaign_name ILIKE '%GulabJamun%' or campaign_name ILIKE '%Sweet Mixes%' 
          OR campaign_name ILIKE '%Indian Sweets%'   OR campaign_name ILIKE '%GJ%' OR campaign_name ILIKE '%Coconut Barfi%'
          OR campaign_name ILIKE '%mysore pak%'  OR campaign_name ILIKE '%halwa%' OR campaign_name ILIKE '%Gulam Jamun%'
          OR campaign_name ILIKE '%barfi%' OR campaign_name ILIKE '%besan laddo%'  OR campaign_name ILIKE '%Payasam%'                        THEN 'sweet_sweets_mix'

        WHEN campaign_name ILIKE '%Badam Drink%' or campaign_name ILIKE '%Badam%'  or campaign_name ILIKE '%Badaam%'                         THEN 'health_drink_mix'

        WHEN campaign_name ILIKE '%Batter%'  or campaign_name ILIKE '%Dosabatter%' or campaign_name ILIKE '%Red Rice%' 
        or campaign_name ILIKE '%Red_Rice%'                                                                                                  THEN 'batter'

        WHEN campaign_name ILIKE '%Idli%' OR campaign_name ILIKE '%Dosa%'  OR campaign_name ILIKE '%BFM%' 
          OR campaign_name ILIKE '%Breakfastmixes%' OR campaign_name ILIKE '%Breakfast%' OR campaign_name ILIKE '%Upma Mix%' 
          OR campaign_name ILIKE '%Poha Mix%'  OR campaign_name ILIKE '%Upma%'  OR campaign_name ILIKE '%Uttapam%'   
          OR campaign_name ILIKE '%Vada%' OR campaign_name ILIKE '%Dhokla%'                                                                  THEN 'breakfast_mixes'

        -- 5. Spices
        WHEN campaign_name ILIKE '%Turmeric%' OR campaign_name ILIKE '%Jeera%' OR campaign_name ILIKE '%Red Chilli%' 
          OR campaign_name ILIKE '%Pepper%' OR campaign_name ILIKE '%Hing%' OR campaign_name ILIKE '%Garam Masala%'
          OR campaign_name ILIKE '%Prakriti%'OR campaign_name ILIKE '%Coriander%' or campaign_name ILIKE '%Tumeric%'
          OR campaign_name ILIKE '%Chilli%' OR campaign_name ILIKE '%spices%'                                                                THEN 'spices'

        WHEN campaign_name ilike '%Parota%' or campaign_name ilike '%Sambar Paste%'  or campaign_name ilike '%Parathas%' 
          or campaign_name ilike '%ROTI%'                                                                                                    THEN 'fresh' 


        WHEN campaign_name ILIKE '%Sambar%' OR campaign_name ILIKE '%Rasam%' OR campaign_name ILIKE '%Chutney%' 
          OR campaign_name ILIKE '%Asian%' OR campaign_name ILIKE '%Masala%' OR campaign_name ILIKE '%Puliyogare%'
          OR campaign_name ILIKE '%PULIOGARE%' OR campaign_name ILIKE '%PULIYOGRE%'  OR campaign_name ILIKE '%Sambhar%' 
          OR campaign_name ILIKE '%Tomato Rice%' OR campaign_name ILIKE '%Bisibelebath%'                                                     THEN 'veg_masalas'


        else 'other'

      end as product_cat, 
    total_budget_burnt as metric
    from mtr_other_ads.mtr_swiggy_monthly_ads_april2025_april2026
    WHERE campaign_Date BETWEEN '2024-01-01' and '2026-03-31' and lower(region) = 'unmapped'
  )
  select 
  "Date",

    COALESCE(SUM(CASE WHEN lower(product_cat) = '3_minute_breakfast' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_3MIN_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'batter' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_BATTER_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'breakfast_mixes' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_BFM_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'fresh' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_FRESH_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'health_drink_mix' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_HEALTH_DRINK_MIX_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'other' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_OTHER_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'spices' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_SPICES_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'sweet_sweets_mix' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_SWEET+SWEET_MIXES_NATIONAL",
  	COALESCE(SUM(CASE WHEN lower(product_cat) = 'veg_masalas' THEN metric ELSE 0 END), 0) AS "GRP5_SWIGGY_MD_SPENDS_PRDT_VEG_MASALAS_NATIONAL",

  	COALESCE(SUM(metric), 0) AS "SWIGGY_MD_SPENDS_ALL_NATIONAL" 

  FROM base
  GROUP BY "Date"
  ORDER BY "Date"
);