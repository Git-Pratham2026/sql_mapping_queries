create table DS_meta as (
  WITH base AS (
    SELECT 
      campaign_date,
      ad_name,campaign_name,region,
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
    FROM rezoni_fb_ads.rezoni_fb_ad_dims_measures_2024_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-20'
    GROUP BY campaign_date, ad_name,campaign_name, region
  ),
  unpivoted AS (
    SELECT campaign_name, campaign_date AS "Date", 'APT' AS "Geo", ad_name,region, APT AS metric FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Maha', ad_name,region, Maha FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Karnataka', ad_name,region, Karnataka FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Delhi_UP_H', ad_name,region, Delhi_UP_H FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Tamil_Nadu', ad_name,region, Tamil_Nadu FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Gujarat', ad_name,region, Gujarat FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'West_Bengal', ad_name,region, West_Bengal FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'PB_HP_JK', ad_name,region, PB_HP_JK FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Rajasthan', ad_name,region, Rajasthan FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Kerala', ad_name,region, Kerala FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'MP', ad_name,region, MP FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'Odisha', ad_name,region, Odisha FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'NE', ad_name,region, NE FROM base
    UNION ALL SELECT campaign_name, campaign_date, 'BiharJ', ad_name,region, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      case
        when ad_name ilike '%EOSS%' then 'saleoffer'
        when ad_name ilike '%iphone%' then 'iphone'
        when ad_name ilike '%samsung%' then 'samsung'
        when ad_name ilike '%google%' then 'google'
        when ad_name ilike '%oneplus%' then 'oneplus'
        when ad_name ilike '%nothing%' then 'nothing'
        when ad_name ilike '%Mixed%' then 'multi'
        when ad_name ilike '%All Bumper Colours Carousel (Clear)%' then 'other'
        when ad_name ilike '%Anti Yellow%' then 'iphone'
        when ad_name ilike '%anti_yellow%' then 'iphone'
        when ad_name ilike '%magsafe%' then 'iphone'
        when ad_name ilike '%clear%' then 'iphone'
        else 'other'
      end as product_group,
      case
        when campaign_name ilike '%increment%' then 'incremental'
        else 'non_incremental'
        end as cmp_grp,
      case
        when ad_name ilike '%influencer%' then 'influencer'
        else 'non_influencer'
      end as ad_grp,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'saleoffer' THEN metric ELSE 0 END), 0) AS meta_incremental_saleoffer,
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS meta_incremental_iphone,
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS meta_incremental_samsung,
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'google' THEN metric ELSE 0 END), 0) AS meta_incremental_google,
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS meta_incremental_oneplus,
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'multi' THEN metric ELSE 0 END), 0) AS meta_incremental_multi,
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS meta_incremental_nothing,
    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' and product_group = 'other' THEN metric ELSE 0 END), 0) AS meta_incremental_other,

    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'saleoffer' THEN metric ELSE 0 END), 0) AS meta_non_incremental_saleoffer,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS meta_non_incremental_iphone,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS meta_non_incremental_samsung,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'google' THEN metric ELSE 0 END), 0) AS meta_non_incremental_google,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS meta_non_incremental_oneplus,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'multi' THEN metric ELSE 0 END), 0) AS meta_non_incremental_multi,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS meta_non_incremental_nothing,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' and product_group = 'other' THEN metric ELSE 0 END), 0) AS meta_non_incremental_other,

    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'saleoffer' THEN metric ELSE 0 END), 0) AS meta_influencer_saleoffer,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS meta_influencer_iphone,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS meta_influencer_samsung,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'google' THEN metric ELSE 0 END), 0) AS meta_influencer_google,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS meta_influencer_oneplus,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'multi' THEN metric ELSE 0 END), 0) AS meta_influencer_multi,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS meta_influencer_nothing,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' and product_group = 'other' THEN metric ELSE 0 END), 0) AS meta_influencer_other,

    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'saleoffer' THEN metric ELSE 0 END), 0) AS meta_non_influencer_saleoffer,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS meta_non_influencer_iphone,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS meta_non_influencer_samsung,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'google' THEN metric ELSE 0 END), 0) AS meta_non_influencer_google,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS meta_non_influencer_oneplus,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'multi' THEN metric ELSE 0 END), 0) AS meta_non_influencer_multi,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS meta_non_influencer_nothing,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' and product_group = 'other' THEN metric ELSE 0 END), 0) AS meta_non_influencer_other,

    COALESCE(SUM(CASE WHEN product_group = 'saleoffer' THEN metric ELSE 0 END), 0) AS meta_saleoffer,
    COALESCE(SUM(CASE WHEN product_group = 'iphone' THEN metric ELSE 0 END), 0) AS meta_iphone,
    COALESCE(SUM(CASE WHEN product_group = 'samsung' THEN metric ELSE 0 END), 0) AS meta_samsung,
    COALESCE(SUM(CASE WHEN product_group = 'google' THEN metric ELSE 0 END), 0) AS meta_google,
    COALESCE(SUM(CASE WHEN product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS meta_oneplus,
    COALESCE(SUM(CASE WHEN product_group = 'multi' THEN metric ELSE 0 END), 0) AS meta_multi,
    COALESCE(SUM(CASE WHEN product_group = 'nothing' THEN metric ELSE 0 END), 0) AS meta_nothing,
    COALESCE(SUM(CASE WHEN product_group = 'other' THEN metric ELSE 0 END), 0) AS meta_other,

    COALESCE(SUM(CASE WHEN cmp_grp = 'incremental' THEN metric ELSE 0 END), 0) AS meta_incremental_all,
    COALESCE(SUM(CASE WHEN cmp_grp = 'non_incremental' THEN metric ELSE 0 END), 0) AS meta_non_incremental_all,
    COALESCE(SUM(CASE WHEN ad_grp = 'influencer' THEN metric ELSE 0 END), 0) AS meta_influencer_all,
    COALESCE(SUM(CASE WHEN ad_grp = 'non_influencer' THEN metric ELSE 0 END), 0) AS meta_non_influencer_all,

    COALESCE(SUM(metric), 0) AS meta_all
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
    FROM rezoni_gads.rezoni_gads_cmp_geo_2024_2026
    WHERE campaign_date BETWEEN '2024-01-01' AND '2026-01-20'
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
        ELSE 'others'
      END AS campaign_group,
      case
        when campaign_name ilike '%EOSS%' then 'SALEOFFER'
        when campaign_name ilike '%iphone%' then 'iphone'
        when campaign_name ilike '%samsung%' then 'samsung'
        when campaign_name ilike '%google%' then 'google'
        when campaign_name ilike '%oneplus%' then 'oneplus'
        when campaign_name ilike '%nothing%' then 'nothing'
        when campaign_name ilike '%Mixed%' then 'multi'
        when campaign_name ilike '%Anti Yellow%' then 'iphone'
        when campaign_name ilike '%anti_yellow%' then 'iphone'
        when campaign_name ilike '%magsafe%' then 'iphone'
        when campaign_name ilike '%clear%' then 'iphone'
        else 'other'
      end as product_group,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN product_group = 'iphone' THEN metric ELSE 0 END), 0) AS google_iphone,
    COALESCE(SUM(CASE WHEN product_group = 'samsung' THEN metric ELSE 0 END), 0) AS google_samsung,
    COALESCE(SUM(CASE WHEN product_group = 'other' THEN metric ELSE 0 END), 0) AS google_other,
    COALESCE(SUM(CASE WHEN product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS google_oneplus,
    COALESCE(SUM(CASE WHEN product_group = 'multi' THEN metric ELSE 0 END), 0) AS google_multi,
    COALESCE(SUM(CASE WHEN product_group = 'nothing' THEN metric ELSE 0 END), 0) AS google_nothing,

    COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS SHOPPING,
    COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS Google_Search,
    COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS Google_Perf_Max,
    COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS Google_Demand_gen,
    COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video,
    COALESCE(SUM(metric), 0) AS Google_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_d2c_orders as (
  WITH order_rows as (
    select a.*,
	  row_number() OVER(
    partition by order_id,order_Date
    order by total_sales desc
    ) as rn
    FROM rezoni_orders.rezoni_d2c_orders_31aug2022_20jan2026 a
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-20' and order_or_return = 'order' and order_payment_status in ('paid','pending','partially_paid') and product_title is not null 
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
	FROM order_rows 
	WHERE rn = 1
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
      case 
        when product_title ilike '%samsung%' then 'samsung'
        when product_title ilike '%oneplus%' then 'oneplus'
        when product_title ilike '%google%' then 'google'
        when product_title ilike '%nothing%' then 'nothing'
        when product_title ilike '%reverb%' then 'iphone'
        when product_title = 'Anti-Yellow Clear Case' then 'iphone'
        when product_title = 'Anti-Yellow Magsafe Clear Case' then 'iphone'
        else 'other'
      end as product_group,
      customer_type,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_orders_iphone_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_orders_samsung_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_orders_other_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_orders_oneplus_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_orders_google_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_orders_nothing_new,

    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_orders_iphone_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_orders_samsung_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_orders_other_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_orders_oneplus_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_orders_google_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_orders_nothing_repeat,

    COALESCE(SUM(CASE WHEN product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_orders_iphone,
    COALESCE(SUM(CASE WHEN product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_orders_samsung,
    COALESCE(SUM(CASE WHEN product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_orders_other,
    COALESCE(SUM(CASE WHEN product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_orders_oneplus,
    COALESCE(SUM(CASE WHEN product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_orders_google,
    COALESCE(SUM(CASE WHEN product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_orders_nothing,

    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' THEN metric ELSE 0 END), 0) AS d2c_orders_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' THEN metric ELSE 0 END), 0) AS d2c_orders_repeat,
    COALESCE(SUM(metric), 0) AS d2c_orders_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_d2c_products as
  (WITH base AS (
    SELECT 
      order_date,
  	customer_type, product_title,
     COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('KARNATAKA', 'BANGALORE')), 0) AS Karnataka,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('DELHI', 'NEW DELHI',
          'HARYANA', 'UTTAR PRADESH', 'UTTARPRADESH', 'UTTAR PARDESH', 'UTTER PRADESH', 'UTTER PRADESH', 'UTTARAKHAND', 'UTTRAKHAND')), 0) AS Delhi_UP_H,

  	COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('JAMMU AND KASHMIR', 'PUNJAB', 'CHANDIGARH', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('GUJARAT', 'GUJRAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('WEST BENGAL', 'WESTBENGAL')), 0) AS West_Bengal,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('RAJASTHAN')), 0) AS Rajasthan,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('KERALA')), 0) AS Kerala,


      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('ODISHA', 'ORISSA', 'ORRISA', 'ODHISA')), 0) AS Odisha,

      -- Grouped shipping_regions
      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('MAHARASHTRA', 'MAHARASTRA', 'MAHRASHTRA', 'MAHARASTHRA', 'MUMBAI', 'GOA')), 0) AS Maha,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('TELANGANA', 'TELENGANA', 'ANDHRA PRADESH', 'HYDERABAD')), 0) AS APT,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('MADHYA PRADESH', 'MADHYAPRADESH', 'CHHATTISGARH', 'CHATTISGARH')), 0) AS MP,

      COALESCE(COUNT(order_id) FILTER (WHERE 
          UPPER(TRIM(shipping_region)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'NAGALAND', 'MANIPUR', 'MIZORAM', 'SIKKIM')), 0) AS NE

    FROM rezoni_orders.rezoni_d2c_orders_31aug2022_20jan2026
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-20' and order_or_return = 'order' and order_payment_status in ('paid','pending','partially_paid') and product_title is not null 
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
      case 
        when product_title ilike '%samsung%' then 'samsung'
        when product_title ilike '%oneplus%' then 'oneplus'
        when product_title ilike '%google%' then 'google'
        when product_title ilike '%nothing%' then 'nothing'
        when product_title ilike '%reverb%' then 'iphone'
        when product_title = 'Anti-Yellow Clear Case' then 'iphone'
        when product_title = 'Anti-Yellow Magsafe Clear Case' then 'iphone'
        else 'other'
      end as product_group,
      customer_type,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_products_iphone_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_products_samsung_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_products_other_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_products_oneplus_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_products_google_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_products_nothing_new,

    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_products_iphone_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_products_samsung_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_products_other_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_products_oneplus_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_products_google_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_products_nothing_repeat,

    COALESCE(SUM(CASE WHEN product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_products_iphone,
    COALESCE(SUM(CASE WHEN product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_products_samsung,
    COALESCE(SUM(CASE WHEN product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_products_other,
    COALESCE(SUM(CASE WHEN product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_products_oneplus,
    COALESCE(SUM(CASE WHEN product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_products_google,
    COALESCE(SUM(CASE WHEN product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_products_nothing,

    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' THEN metric ELSE 0 END), 0) AS d2c_products_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' THEN metric ELSE 0 END), 0) AS d2c_products_repeat,
    COALESCE(SUM(metric), 0) AS d2c_products_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table DS_d2c_orders_single_orders as (
  WITH order_rows as (
    select order_id
    FROM rezoni_orders.rezoni_d2c_orders_cleaned 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-20'  
    GROUP BY order_id
    HAVING COUNT (*) = 1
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
      case 
        when product_title ilike '%samsung%' then 'samsung'
        when product_title ilike '%oneplus%' then 'oneplus'
        when product_title ilike '%google%' then 'google'
        when product_title ilike '%nothing%' then 'nothing'
        when product_title ilike '%reverb%' then 'iphone'
        when product_title = 'Anti-Yellow Clear Case' then 'iphone'
        when product_title = 'Anti-Yellow Magsafe Clear Case' then 'iphone'
        else 'other'
      end as product_group,
      customer_type,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_orders_iphone_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_orders_samsung_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_orders_other_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_orders_oneplus_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_orders_google_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_orders_nothing_new,

    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_orders_iphone_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_orders_samsung_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_orders_other_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_orders_oneplus_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_orders_google_repeat,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' and product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_orders_nothing_repeat,

    COALESCE(SUM(CASE WHEN product_group = 'iphone' THEN metric ELSE 0 END), 0) AS d2c_orders_iphone,
    COALESCE(SUM(CASE WHEN product_group = 'samsung' THEN metric ELSE 0 END), 0) AS d2c_orders_samsung,
    COALESCE(SUM(CASE WHEN product_group = 'other' THEN metric ELSE 0 END), 0) AS d2c_orders_other,
    COALESCE(SUM(CASE WHEN product_group = 'oneplus' THEN metric ELSE 0 END), 0) AS d2c_orders_oneplus,
    COALESCE(SUM(CASE WHEN product_group = 'google' THEN metric ELSE 0 END), 0) AS d2c_orders_google,
    COALESCE(SUM(CASE WHEN product_group = 'nothing' THEN metric ELSE 0 END), 0) AS d2c_orders_nothing,

    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' THEN metric ELSE 0 END), 0) AS d2c_orders_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' THEN metric ELSE 0 END), 0) AS d2c_orders_repeat,
    COALESCE(SUM(metric), 0) AS d2c_orders_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

create table DS_d2c_orders_multiproduct_orders as (
  WITH order_rows as (
    select distinct order_id
    FROM rezoni_orders.rezoni_d2c_orders_cleaned 
    WHERE order_date BETWEEN '2024-01-01' AND '2026-01-20'  
    GROUP BY order_id
    HAVING COUNT (*) > 1
  ),
  base AS (
    SELECT 
      order_date,
  	customer_type,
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
    GROUP BY order_date,customer_type
  ),
  unpivoted as (
  SELECT customer_type, order_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT customer_type, order_date, 'Maha', Maha FROM base
    UNION ALL SELECT customer_type, order_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT customer_type, order_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT customer_type, order_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT customer_type, order_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT customer_type, order_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT customer_type, order_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT customer_type, order_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT customer_type, order_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT customer_type, order_date, 'MP', MP FROM base
    UNION ALL SELECT customer_type, order_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT customer_type, order_date, 'NE', NE FROM base
    UNION ALL SELECT customer_type, order_date, 'BiharJ', BiharJ FROM base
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
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'One-time' THEN metric ELSE 0 END), 0) AS d2c_orders_multiproduct_new,
    COALESCE(SUM(CASE WHEN TRIM(customer_type) = 'Repeat' THEN metric ELSE 0 END), 0) AS d2c_orders_multiproduct_repeat,
    COALESCE(SUM(metric), 0) AS d2c_orders_multiproduct_all
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);