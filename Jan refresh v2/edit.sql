create table DS_d2c_orders as (
  WITH order_rows as (
    select order_id
    FROM rezoni_orders.rezoni_d2c_orders_cleaned 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-20'  
    GROUP BY order_id
    HAVING COUNT (*) > 1
  ),
  base AS (
    SELECT 
      order_date,
  	customer_type, product_title,
     COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('DELHI', 'NEW DELHI',
          'HARYANA', 'UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS Delhi_UP_H,

  	COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('JAMMU AND KASHMIR', 'PUNJAB', 'CHANDIGARH', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('RAJASTHAN')), 0) AS Rajasthan,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('KERALA')), 0) AS Kerala,


      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,

      -- Grouped shipping_regions
      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,

      COALESCE(COUNT(DISTINCT order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE
	FROM rezoni_orders.rezoni_d2c_orders_cleaned 
	WHERE order_id in (select * from order_rows)
    GROUP BY order_date,customer_type, product_title
  ),
  unpivoted as (
  SELECT customer_type, product_title, order_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Maha', Maha FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'MP', MP FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'NE', NE FROM base
    UNION ALL SELECT customer_type, product_title, order_date, 'BiharJ', BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      customer_type,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' THEN metric ELSE 0 END), 0) AS d2c_orders_non_legit_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' THEN metric ELSE 0 END), 0) AS d2c_orders_non_legit_repeat,
    COALESCE(SUM(metric), 0) AS d2c_orders_non_legit_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);