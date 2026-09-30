
CREATE TABLE public.ds1_meta_spends AS(
    WITH base AS (
        SELECT 
            campaign_date,
            region ,
            campaign_name,
            objective,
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
        FROM bare_nec_fb_ads.bare_nec_fb_cmp_geo  
        WHERE campaign_date BETWEEN '2025-01-01' AND '2026-08-31'
        GROUP BY campaign_date,region,campaign_name,objective
    ),
    pivot AS (
        SELECT objective,campaign_name,campaign_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Maha', Maha FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Karnataka', Karnataka FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Delhi_UP_H', Delhi_UP_H FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Tamil_Nadu', Tamil_Nadu FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Gujarat', Gujarat FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'West_Bengal', West_Bengal FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'PB_HP_JK', PB_HP_JK FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Rajasthan', Rajasthan FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Kerala', Kerala FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'MP', MP FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'Odisha', Odisha FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'NE', NE FROM base
        UNION ALL SELECT objective,campaign_name,campaign_date, 'BiharJ', BiharJ FROM base
    ),
    categorised AS (
        SELECT
        "Date",
        "Geo",
        metric
        FROM pivot
    )
    SELECT
        "Date",
        "Geo",
        COALESCE(SUM(metric), 0) AS "TOTAL_META_MD_ALL" 
    FROM categorised
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
);


CREATE TABLE public.ds2_google_spends AS(
    WITH base AS (
        SELECT 
            campaign_date,
            campaign_type,
            campaign_name,
            COALESCE(SUM(spend) FILTER (WHERE geo_state = 'Karnataka'), 0) AS Karnataka,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
            COALESCE(SUM(spend) FILTER (where geo_state IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
            COALESCE(SUM(spend) FILTER (WHERE geo_state = 'West Bengal'), 0) AS West_Bengal,
            COALESCE(SUM(spend) FILTER (WHERE geo_state = 'Rajasthan'), 0) AS Rajasthan,
            COALESCE(SUM(spend) FILTER (WHERE geo_state = 'Kerala'), 0) AS Kerala,
            COALESCE(SUM(spend) FILTER (WHERE geo_state = 'Odisha'), 0) AS Odisha,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Goa', 'Maharashtra')), 0) AS Maha,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
            COALESCE(SUM(spend) FILTER (WHERE geo_state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
        FROM bare_nec_gads.bare_nec_gads_cmp_geo 
        WHERE campaign_date BETWEEN '2025-01-01' AND '2026-08-31'
        GROUP BY campaign_date,campaign_type,campaign_name
    ),
    pivot AS (
        SELECT campaign_type,campaign_name,campaign_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Maha', Maha FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Karnataka', Karnataka FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Delhi_UP_H', Delhi_UP_H FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Tamil_Nadu', Tamil_Nadu FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Gujarat', Gujarat FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'West_Bengal', West_Bengal FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'PB_HP_JK', PB_HP_JK FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Rajasthan', Rajasthan FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Kerala', Kerala FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'MP', MP FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'Odisha', Odisha FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'NE', NE FROM base
        UNION ALL SELECT campaign_type,campaign_name,campaign_date, 'BiharJ', BiharJ FROM base
    ),
    categorised AS (
      SELECT
        "Date",
        "Geo",
    	CASE 
            WHEN campaign_type = 'PERFORMANCE_MAX' THEN 'PERFORMANCE_MAX'
            WHEN campaign_type = 'SEARCH' THEN 'SEARCH'
            WHEN campaign_type = 'SHOPPING' THEN 'SHOPPING'
    		ELSE 'OTHERS'
        END AS campaign_group,
        metric
        FROM pivot
    )
    SELECT 
        "Date",
        "Geo",
        -- Campaign Type
        COALESCE(SUM(CASE WHEN campaign_group ='PERFORMANCE_MAX' THEN metric ELSE 0 END),0) AS "GRP2_GOOGLE_MD_CMPTYPE_PERFORMANCE_MAX",
        COALESCE(SUM(CASE WHEN campaign_group ='SEARCH' THEN metric ELSE 0 END),0) AS "GRP2_GOOGLE_MD_CMPTYPE_SEARCH",
        COALESCE(SUM(CASE WHEN campaign_group ='SHOPPING' THEN metric ELSE 0 END),0) AS "GRP2_GOOGLE_MD_CMPTYPE_SHOPPING",
        COALESCE(SUM(CASE WHEN campaign_group ='OTHERS' THEN metric ELSE 0 END),0) AS "GRP2_GOOGLE_MD_CMPTYPE_OTHERS",
        -- Google All
        COALESCE(SUM(metric), 0) AS "TOTAL_GOOGLE_MD_ALL" 

    FROM categorised
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
);


CREATE TABLE public.ds3_swiggy_ads AS (
    SELECT metrics_date as "Date",sum(total_budget_burnt) as "TOTAL_SWIGGY_MD_SPENDS_NOGEO"
    FROM bare_nec_other_ads.bare_nec_swiggy_ads
    WHERE metrics_date BETWEEN '2025-01-01' AND '2026-08-31'
    GROUP BY 1
    ORDER BY 1
);

CREATE TABLE public.ds4_blinkit_product_listing_ads AS (
    SELECT campaign_date as "Date",sum(estimated_budget_consumed) as "TOTAL_BLINKIT_PRODUCT_LISTING_MD_SPENDS_NOGEO"
    FROM bare_nec_other_ads.bare_nec_blinkit_product_listing
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-08-31'
    GROUP BY 1
    ORDER BY 1
);

CREATE TABLE public.ds5_blinkit_banner_listing_ads AS (
    SELECT campaign_date as "Date",sum(estimated_budget_consumed) as "TOTAL_BLINKIT_BANNER_LISTING_MD_SPENDS_NOGEO"
    FROM bare_nec_other_ads.bare_nec_blinkit_banner_listing
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-08-31'
    GROUP BY 1
    ORDER BY 1
);


CREATE TABLE public.ds6_blinkit_product_recommendation_ads AS (
    SELECT campaign_date as "Date",sum(estimated_budget_consumed) as "TOTAL_BLINKIT_PRODUCT_RECOMM_MD_SPENDS_NOGEO"
    FROM bare_nec_other_ads.bare_nec_blinkit_product_recommendation
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-08-31'
    GROUP BY 1
    ORDER BY 1
);

CREATE TABLE public.ds7_blinkit_brand_booster_ads AS (
    SELECT campaign_date as "Date",sum(estimated_budget_consumed) as "TOTAL_BLINKIT_BRAND_BOOSTER_MD_SPENDS_NOGEO"
    FROM bare_nec_other_ads.bare_nec_blinkit_brand_booster
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-08-31'
    GROUP BY 1
    ORDER BY 1
);


WITH discount AS (
    SELECT DISTINCT order_name, discount_amount
    FROM bare_nec_orders.bare_nec_shopify_orders
),
order_mrp AS (
    SELECT
        order_name,
        SUM(line_revenue) AS order_mrp
    FROM bare_nec_orders.bare_nec_shopify_orders
    GROUP BY order_name
),
order_level AS (
    SELECT
        o.order_name,
        o.order_mrp,
        d.discount_amount,
        CASE
            WHEN o.order_mrp > 0
            THEN d.discount_amount / o.order_mrp
            ELSE 0
        END AS order_discount_rate
    FROM order_mrp o
    JOIN discount d
        ON o.order_name = d.order_name
),
product_level AS (
    SELECT
        s.ctid,
        s.line_revenue * ol.order_discount_rate AS product_discount_amount
    FROM bare_nec_orders.bare_nec_shopify_orders s
    JOIN order_level ol
        ON s.order_name = ol.order_name
)
UPDATE bare_nec_orders.bare_nec_shopify_orders s
SET product_discount_amount = pl.product_discount_amount
FROM product_level pl
WHERE s.ctid = pl.ctid;


CREATE TABLE public.DS8_d2c_discounts AS (
  WITH base AS (
    SELECT 
      order_date, customer_type, product_type,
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
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(line_revenue) FILTER (WHERE shipping_province IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
    FROM bare_nec_orders.bare_nec_shopify_orders   
    WHERE refundable_quantity != 0 AND order_date BETWEEN '2025-01-01' AND '2026-08-31' 
    GROUP BY order_date,product_type,customer_type
  ),
  unpivoted AS (
    SELECT order_date AS "Date", 'APT' AS "Geo", product_type, customer_type, APT_discount AS discount_metric, APT_mrp AS mrp_metric FROM base
    UNION ALL
    SELECT order_date, 'Maha',        product_type, customer_type, Maha_discount,        Maha_mrp        FROM base
    UNION ALL
    SELECT order_date, 'Karnataka',   product_type, customer_type, Karnataka_discount,   Karnataka_mrp   FROM base
    UNION ALL
    SELECT order_date, 'Delhi_UP_H',  product_type, customer_type, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
    UNION ALL
    SELECT order_date, 'Tamil_Nadu',  product_type, customer_type, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
    UNION ALL
    SELECT order_date, 'Gujarat',     product_type, customer_type, Gujarat_discount,     Gujarat_mrp     FROM base
    UNION ALL
    SELECT order_date, 'West_Bengal', product_type, customer_type, West_Bengal_discount, West_Bengal_mrp FROM base
    UNION ALL
    SELECT order_date, 'Rajasthan',   product_type, customer_type, Rajasthan_discount,   Rajasthan_mrp   FROM base
    UNION ALL
    SELECT order_date, 'Kerala',      product_type, customer_type, Kerala_discount,      Kerala_mrp      FROM base
    UNION ALL
    SELECT order_date, 'MP',          product_type, customer_type, MP_discount,          MP_mrp          FROM base
    UNION ALL
    SELECT order_date, 'Odisha',      product_type, customer_type, Odisha_discount,      Odisha_mrp      FROM base
    UNION ALL
    SELECT order_date, 'PB_HP_JK',    product_type, customer_type, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
    UNION ALL
    SELECT order_date, 'NE',          product_type, customer_type, NE_discount,          NE_mrp          FROM base
    UNION ALL
    SELECT order_date, 'BiharJ',      product_type, customer_type, BiharJ_discount,      BiharJ_mrp      FROM base
  ),
  categorised AS (
        SELECT
            "Date",
            "Geo",
            customer_type,
            discount_metric,mrp_metric,
            CASE 
            	WHEN product_type ='Body Care' THEN 'body_care'
            	WHEN product_type ='Personal Care' THEN 'personal_care'
            	WHEN product_type ='Home Care' THEN 'home_care'
            	WHEN product_type ='Hair Care' THEN 'hair_care'
            	WHEN product_type ='Drinkware' THEN 'drinkware'
                WHEN product_type is null THEN 'other_unmapped'
            	ELSE 'others'
            END AS product_category
        FROM unpivoted
    )
  SELECT
    "Date",
    "Geo",

    -- GRP33 - category
    COALESCE(SUM(CASE WHEN product_category = 'body_care' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN product_category = 'body_care' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP4_D2C_DISCOUNT_PCT_NMD_PD_BODY_CARE",
    COALESCE(SUM(CASE WHEN product_category = 'personal_care' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN product_category = 'personal_care' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP4_D2C_DISCOUNT_PCT_NMD_PD_PERSONAL_CARE",
    COALESCE(SUM(CASE WHEN product_category = 'home_care' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN product_category = 'home_care' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP4_D2C_DISCOUNT_PCT_NMD_PD_HOME_CARE",
    COALESCE(SUM(CASE WHEN product_category = 'hair_care' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN product_category = 'hair_care' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP4_D2C_DISCOUNT_PCT_NMD_PD_HAIR_CARE",
    COALESCE(SUM(CASE WHEN product_category = 'drinkware' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN product_category = 'drinkware' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP4_D2C_DISCOUNT_PCT_NMD_PD_DRINKWARE",
    COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN product_category = 'other_unmapped' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP4_D2C_DISCOUNT_PCT_NMD_PD_OTHER_UNMAPPED",
    COALESCE(SUM(CASE WHEN product_category = 'others' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN product_category = 'others' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP4_D2C_DISCOUNT_PCT_NMD_PD_OTHERS",

    -- GRP33 - customer_type only
    COALESCE(SUM(CASE WHEN lower(customer_type) = 'new' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN lower(customer_type) = 'new' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP5_D2C_DISCOUNT_PCT_NMD_PTYPE_NEW",
    COALESCE(SUM(CASE WHEN lower(customer_type) = 'returning' THEN discount_metric ELSE 0 END) / NULLIF(SUM(CASE WHEN lower(customer_type) = 'returning' THEN mrp_metric ELSE 0 END), 0) * 100, 0) AS "GRP5_D2C_DISCOUNT_PCT_NMD_PTYPE_RETURNING",

    -- overall total
    COALESCE(SUM(discount_metric) / NULLIF(SUM(mrp_metric), 0) * 100, 0) AS "TOTAL_D2C_DISCOUNT_PCT_NMD_ALL"

  FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


CREATE TABLE public.ds9_d2c_orders AS (
    WITH base AS  (
        SELECT 
            order_date,
            product_type,
            customer_type,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province = 'Karnataka'), 0) AS Karnataka,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
            COALESCE(SUM(quantity) FILTER (where shipping_province IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province = 'West Bengal'), 0) AS West_Bengal,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province = 'Rajasthan'), 0) AS Rajasthan,
            COALESCE(SUM(quantity) FILTER (where shipping_province = 'Kerala'), 0) AS Kerala,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province = 'Odisha'), 0) AS Odisha,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Goa', 'Maharashtra')), 0) AS Maha,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
            COALESCE(SUM(quantity) FILTER (WHERE shipping_province IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
        FROM bare_nec_orders.bare_nec_shopify_orders   
        WHERE refundable_quantity != 0 AND order_date BETWEEN '2025-01-01' AND '2026-08-31' 
        GROUP BY order_date,product_type,customer_type
    ),
    pivot AS (
        SELECT order_date AS "Date", 'APT' AS "Geo",product_type,customer_type,APT AS metric FROM base
        UNION ALL SELECT order_date, 'Maha',product_type,customer_type, Maha FROM base
        UNION ALL SELECT order_date, 'Karnataka',product_type,customer_type,Karnataka FROM base
        UNION ALL SELECT order_date, 'Delhi_UP_H',product_type,customer_type, Delhi_UP_H FROM base
        UNION ALL SELECT order_date, 'Tamil_Nadu',product_type,customer_type,Tamil_Nadu FROM base
        UNION ALL SELECT order_date, 'Gujarat',product_type,customer_type,Gujarat FROM base
        UNION ALL SELECT order_date, 'West_Bengal',product_type,customer_type,West_Bengal FROM base
        UNION ALL SELECT order_date, 'PB_HP_JK',product_type,customer_type, PB_HP_JK FROM base
        UNION ALL SELECT order_date, 'Rajasthan',product_type,customer_type, Rajasthan FROM base
        UNION ALL SELECT order_date, 'Kerala',product_type,customer_type,Kerala FROM base
        UNION ALL SELECT order_date, 'MP',product_type,customer_type, MP FROM base
        UNION ALL SELECT order_date, 'Odisha',product_type,customer_type, Odisha FROM base
        UNION ALL SELECT order_date, 'NE',product_type,customer_type, NE FROM base
        UNION ALL SELECT order_date, 'BiharJ',product_type,customer_type, BiharJ FROM base
    ),
    categorised AS (
        SELECT
            "Date",
            "Geo",
            customer_type as new_or_returning_customer,
            metric,
            CASE 
            	WHEN product_type ='Body Care' THEN 'body_care'
            	WHEN product_type ='Personal Care' THEN 'personal_care'
            	WHEN product_type ='Home Care' THEN 'home_care'
            	WHEN product_type ='Hair Care' THEN 'hair_care'
            	WHEN product_type ='Drinkware' THEN 'drinkware'
                WHEN product_type is null THEN 'other_unmapped'
            	ELSE 'others'
            END AS product_category
        FROM pivot
    )
    SELECT 
        "Date",
        "Geo",

        -- Product
        COALESCE(SUM(CASE WHEN lower(product_category) = 'body_care' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_PD_BODY_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'personal_care' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_PD_PERSONAL_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'home_care' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_PD_HOME_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'hair_care' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_PD_HAIR_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'drinkware' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_PD_DRINKWARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'other_unmapped' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_PD_OTHER_UNMAPPED",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'others' THEN metric ELSE 0 END),0) AS "GRP6_D2C_Y_PD_OTHER",


        -- New Repeat
        COALESCE(SUM(CASE WHEN lower(new_or_returning_customer) = 'new' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_NEW_ALL",
        COALESCE(SUM(CASE WHEN lower(new_or_returning_customer) = 'returning' THEN metric ELSE 0 END),0) AS "GRP7_D2C_Y_REPEAT_ALL",

        --d2c all
        COALESCE(SUM(metric), 0) AS "TOTAL_D2C_Y_ALL"
    
    FROM categorised
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
);


CREATE TABLE public.ds10_amazon_orders AS (
    WITH base AS  (
        SELECT 
            order_date::date as order_date,
            product_name,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('karnataka', 'ka')), 0) AS karnataka,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('uttarakhand', 'uttar pradesh', 'delhi', 'haryana')), 0) AS delhi_up_h,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('chandigarh', 'punjab', 'jammu and kashmir', 'himachal pradesh', 'jammu & kashmir')), 0) AS pb_hp_jk,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('tamil nadu', 'puducherry', 'tamilnadu')), 0) AS tamil_nadu,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('gujarat', 'dadra and nagar haveli')), 0) AS gujarat,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) = 'west bengal'), 0) AS west_bengal,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) = 'rajasthan'), 0) AS rajasthan,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) = 'kerala'), 0) AS kerala,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) = 'odisha'), 0) AS odisha,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('goa', 'maharashtra')), 0) AS maha,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('telangana', 'andhra pradesh')), 0) AS apt,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('bihar', 'jharkhand')), 0) AS biharj,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('chhattisgarh', 'madhya pradesh')), 0) AS mp,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(ship_state)) IN ('assam', 'meghalaya', 'tripura', 'arunachal pradesh', 'manipur', 'sikkim', 'nagaland', 'mizoram')), 0) AS ne
        FROM bare_nec_orders.bare_nec_amazon_orders   
        WHERE order_date::date BETWEEN '2025-01-01' AND '2026-08-31' 
        GROUP BY 1,product_name
    ),
    pivot AS (
        SELECT order_date AS "Date", 'APT' AS "Geo",product_name,APT AS metric FROM base
        UNION ALL SELECT order_date, 'Maha',product_name, Maha FROM base
        UNION ALL SELECT order_date, 'Karnataka',product_name,Karnataka FROM base
        UNION ALL SELECT order_date, 'Delhi_UP_H',product_name, Delhi_UP_H FROM base
        UNION ALL SELECT order_date, 'Tamil_Nadu',product_name,Tamil_Nadu FROM base
        UNION ALL SELECT order_date, 'Gujarat',product_name,Gujarat FROM base
        UNION ALL SELECT order_date, 'West_Bengal',product_name,West_Bengal FROM base
        UNION ALL SELECT order_date, 'PB_HP_JK',product_name, PB_HP_JK FROM base
        UNION ALL SELECT order_date, 'Rajasthan',product_name, Rajasthan FROM base
        UNION ALL SELECT order_date, 'Kerala',product_name,Kerala FROM base
        UNION ALL SELECT order_date, 'MP',product_name, MP FROM base
        UNION ALL SELECT order_date, 'Odisha',product_name, Odisha FROM base
        UNION ALL SELECT order_date, 'NE',product_name, NE FROM base
        UNION ALL SELECT order_date, 'BiharJ',product_name, BiharJ FROM base
    ),
    categorised AS (
        SELECT
            "Date",
            "Geo",
            metric,
            CASE 
            	WHEN lower(product_name) ilike '%deodorant%' THEN 'personal_care'
            	WHEN lower(product_name) ilike '%lip balm%' THEN 'personal_care'
            	WHEN lower(product_name) ilike '%Moisturizer%' THEN 'body_care'
            	WHEN lower(product_name) ilike '%spa bar%' THEN 'body_care'
            	WHEN lower(product_name) ilike '%dishwash%' THEN 'home_care'
            	WHEN lower(product_name) ilike '%handwash%' THEN 'home_care'
            	WHEN lower(product_name) ilike '%multani mitti%' THEN 'skin_care'
            	WHEN lower(product_name) ilike '%tumbler%' THEN 'drinkware'
            	ELSE 'others'
            END AS product_category
        FROM pivot
    )
    SELECT 
        "Date",
        "Geo",

        -- Product
        COALESCE(SUM(CASE WHEN lower(product_category) = 'body_care' THEN metric ELSE 0 END),0) AS "GRP8_AMAZON_Y_PD_BODY_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'personal_care' THEN metric ELSE 0 END),0) AS "GRP8_AMAZON_Y_PD_PERSONAL_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'home_care' THEN metric ELSE 0 END),0) AS "GRP8_AMAZON_Y_PD_HOME_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'skin_care' THEN metric ELSE 0 END),0) AS "GRP8_AMAZON_Y_PD_SKIN_CARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'drinkware' THEN metric ELSE 0 END),0) AS "GRP8_AMAZON_Y_PD_DRINKWARE",
        COALESCE(SUM(CASE WHEN lower(product_category) = 'others' THEN metric ELSE 0 END),0) AS "GRP8_AMAZON_Y_PD_OTHER",

        --Amazon all
        COALESCE(SUM(metric), 0) AS "TOTAL_AMAZON_Y_ALL"
    
    FROM categorised
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
);


CREATE TABLE public.ds11_swiggy_orders AS (
    WITH base AS  (
        SELECT 
            order_date,
            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('bangalore', 'mysore', 'mangaluru', 'manipal', 'belgaum',
                'hubli', 'shivamogga', 'tumakuru', 'davanagere')), 0) AS karnataka,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('dehradun', 'roorkee','noida', 'noida 1', 'lucknow', 'meerut', 'aligarh',
                'varanasi', 'agra', 'mathura', 'kanpur', 'saharanpur','delhi','gurgaon', 'faridabad', 'karnal', 'ambala',
                'panipat', 'kurukshetra', 'rohtak')), 0) AS delhi_up_h,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('chandigarh', 'patiala', 'ludhiana', 'jalandhar', 'bathinda')), 0) AS pb_hp_jk,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('chennai', 'coimbatore', 'tirunelveli', 'madurai',
                'trichy', 'kanchipuram', 'tirupur', 'salem','nagercoil', 'karaikkudi', 'thanjavur')), 0) AS tamil_nadu,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('ahmedabad', 'surat', 'vadodara', 'rajkot')), 0) AS gujarat,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('kolkata', 'siliguri')), 0) AS west_bengal,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('jaipur', 'udaipur', 'kota', 'ajmer','jodhpur', 'sri ganganagar', 'bikaner')), 0) AS rajasthan,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('kochi', 'thiruvananthapuram', 'thrissur', 'kottayam',
                'kozhikode', 'kollam', 'kannur', 'thiruvalla', 'palakkad')), 0) AS kerala,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('bhubaneswar', 'cuttack', 'berhampur')), 0) AS odisha,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('mumbai', 'pune', 'nagpur', 'nashik', 'kolhapur',
                'nanded', 'aurangabad', 'ahmednagar', 'amravati', 'latur','central goa')), 0) AS maha,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('hyderabad', 'warangal', 'khammam', 'karimnagar',
                'vijayawada', 'vizag', 'guntur', 'vizianagaram','rajahmundry', 'kakinada', 'kurnool', 'tirupati')), 0) AS apt,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('patna', 'ranchi', 'jamshedpur')), 0) AS biharj,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('indore', 'bhopal', 'gwalior', 'ujjain')), 0) AS mp,

            COALESCE(SUM(units_sold) FILTER (WHERE lower(TRIM(city)) IN ('guwahati', 'dibrugarh')), 0) AS ne
        FROM bare_nec_orders.bare_nec_swiggy_orders   
        WHERE order_date::date BETWEEN '2025-01-01' AND '2026-08-31' 
        GROUP BY 1,product_name
    ),
    pivot AS (
        SELECT order_date AS "Date", 'APT' AS "Geo",APT AS metric FROM base
        UNION ALL SELECT order_date, 'Maha', Maha FROM base
        UNION ALL SELECT order_date, 'Karnataka',Karnataka FROM base
        UNION ALL SELECT order_date, 'Delhi_UP_H', Delhi_UP_H FROM base
        UNION ALL SELECT order_date, 'Tamil_Nadu',Tamil_Nadu FROM base
        UNION ALL SELECT order_date, 'Gujarat',Gujarat FROM base
        UNION ALL SELECT order_date, 'West_Bengal',West_Bengal FROM base
        UNION ALL SELECT order_date, 'PB_HP_JK', PB_HP_JK FROM base
        UNION ALL SELECT order_date, 'Rajasthan', Rajasthan FROM base
        UNION ALL SELECT order_date, 'Kerala',Kerala FROM base
        UNION ALL SELECT order_date, 'MP', MP FROM base
        UNION ALL SELECT order_date, 'Odisha', Odisha FROM base
        UNION ALL SELECT order_date, 'NE', NE FROM base
        UNION ALL SELECT order_date, 'BiharJ', BiharJ FROM base
    )
    SELECT 
        "Date",
        "Geo",

        COALESCE(SUM(metric), 0) AS "TOTAL_SWIGGY_Y_ALL"
    
    FROM pivot
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
);


CREATE TABLE public.ds12_blinkit_orders AS (
    WITH base AS  (
        SELECT 
            order_date,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('karnataka', 'ka')), 0) AS karnataka,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('uttarakhand', 'uttar pradesh', 'delhi', 'haryana')), 0) AS delhi_up_h,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('chandigarh', 'punjab', 'jammu and kashmir', 'himachal pradesh', 'jammu & kashmir')), 0) AS pb_hp_jk,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('tamil nadu', 'puducherry', 'tamilnadu')), 0) AS tamil_nadu,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('gujarat', 'dadra and nagar haveli')), 0) AS gujarat,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) = 'west bengal'), 0) AS west_bengal,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) = 'rajasthan'), 0) AS rajasthan,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) = 'kerala'), 0) AS kerala,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) = 'odisha'), 0) AS odisha,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('goa', 'maharashtra')), 0) AS maha,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('telangana', 'andhra pradesh')), 0) AS apt,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('bihar', 'jharkhand')), 0) AS biharj,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('chhattisgarh', 'madhya pradesh')), 0) AS mp,
            COALESCE(SUM(quantity) FILTER (WHERE lower(TRIM(customer_state)) IN ('assam', 'meghalaya', 'tripura', 'arunachal pradesh', 'manipur', 'sikkim', 'nagaland', 'mizoram')), 0) AS ne
        FROM bare_nec_orders.bare_nec_blinkit_orders   
        WHERE order_date::date BETWEEN '2025-01-01' AND '2026-08-31' 
        GROUP BY 1,product_name
    ),
    pivot AS (
        SELECT order_date AS "Date", 'APT' AS "Geo",APT AS metric FROM base
        UNION ALL SELECT order_date, 'Maha', Maha FROM base
        UNION ALL SELECT order_date, 'Karnataka',Karnataka FROM base
        UNION ALL SELECT order_date, 'Delhi_UP_H', Delhi_UP_H FROM base
        UNION ALL SELECT order_date, 'Tamil_Nadu',Tamil_Nadu FROM base
        UNION ALL SELECT order_date, 'Gujarat',Gujarat FROM base
        UNION ALL SELECT order_date, 'West_Bengal',West_Bengal FROM base
        UNION ALL SELECT order_date, 'PB_HP_JK', PB_HP_JK FROM base
        UNION ALL SELECT order_date, 'Rajasthan', Rajasthan FROM base
        UNION ALL SELECT order_date, 'Kerala',Kerala FROM base
        UNION ALL SELECT order_date, 'MP', MP FROM base
        UNION ALL SELECT order_date, 'Odisha', Odisha FROM base
        UNION ALL SELECT order_date, 'NE', NE FROM base
        UNION ALL SELECT order_date, 'BiharJ', BiharJ FROM base
    )
    SELECT 
        "Date",
        "Geo",

        COALESCE(SUM(metric), 0) AS "TOTAL_BLINKIT_Y_ALL"
    
    FROM pivot
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
);


CREATE table public.DS13_amazon_MD_ADS_nogeo AS (
    SELECT 
	 campaign_date as "Date" ,sum(spend ) as "TOTAL_AMAZON_MD_SPENDS_NOGEO"
    FROM bare_nec_amzn_ads.bare_nec_amazon_ads_spend 
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-08-31'
    group by 1
    order by 1
  )