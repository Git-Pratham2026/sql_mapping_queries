create table public.ds5_d2c_main_orders_jan25_may26 as (
with base as  (
select 
order_date,new_customers,freebie,
product,
shipping_region,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
COALESCE(SUM(orders) FILTER (where shipping_region IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
COALESCE(SUM(orders) FILTER (where shipping_region = 'Kerala'), 0) AS Kerala,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra')), 0) AS Maha,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
FROM zanskar_orders.zanskar_d2c_main_site_orders
where order_date between '2025-01-01' and '2026-09-29' and orders = 1  and product_title_at_time_of_sale is not null
group by order_date,product,shipping_region,new_customers,freebie
),
pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",product,new_customers,freebie,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',product,new_customers,freebie, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',product,new_customers,freebie,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',product,new_customers,freebie, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',product,new_customers,freebie,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',product,new_customers,freebie,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',product,new_customers,freebie,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',product,new_customers,freebie, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',product,new_customers,freebie, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',product,new_customers,freebie,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',product,new_customers,freebie, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',product,new_customers,freebie, Odisha FROM base
    UNION ALL SELECT order_date, 'NE',product,new_customers,freebie, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',product,new_customers,freebie, BiharJ FROM base
  )
  	select 
  	"Date",
  	"Geo",
--  	productwise
COALESCE(SUM(CASE WHEN product = 'body_wash' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_BODY_WASH",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_BONE_TABLETS",
COALESCE(SUM(CASE WHEN product = 'joint_tablet' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_NERVE",
COALESCE(SUM(CASE WHEN product = 'oil' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_OIL",
COALESCE(SUM(CASE WHEN product = 'others' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_OTHERS",
COALESCE(SUM(CASE WHEN product = 'pain_healing_cream' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_ROLL_ON",
COALESCE(SUM(CASE WHEN product = 'spray' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP5_D2C_PRIMARY_Y_PD_SPRAY",

COALESCE(SUM(CASE WHEN new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRIMARY_Y_PTYPE_NEW",
COALESCE(SUM(CASE WHEN new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRIMARY_Y_PTYPE_REPEAT",

COALESCE(SUM(CASE WHEN product = 'body_wash' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_BODY_WASH_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'body_wash' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_BODY_WASH_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_BONE_TABLETS_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_BONE_TABLETS_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'joint_tablet' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_JOINT_TABLET_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'joint_tablet' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_JOINT_TABLET_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'nerve' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_NERVE_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'nerve' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_NERVE_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'oil' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_OIL_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'oil' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_OIL_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'others' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_OTHERS_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'others' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_OTHERS_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'pain_healing_cream' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_PAIN_HEALING_CREAM_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'pain_healing_cream' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_PAIN_HEALING_CREAM_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_ROLL_ON_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_ROLL_ON_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'spray' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_SPRAY_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'spray' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP7_D2C_PRIMARY_Y_PD_SPRAY_PTYPE_REPEAT",

COALESCE(SUM(CASE WHEN new_customers = 1 AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP15_D2C_PRIMARY_NMD_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN new_customers = 0 AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP15_D2C_PRIMARY_NMD_PTYPE_REPEAT_FREEBIE",

COALESCE(SUM(CASE WHEN product = 'body_wash' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_BODY_WASH_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_BONE_TABLETS_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'joint_tablet' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_JOINT_TABLET_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_NERVE_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'oil' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_OIL_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'others' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_OTHERS_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'pain_healing_cream' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_PAIN_HEALING_CREAM_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_ROLL_ON_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'spray' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP8_D2C_PRIMARY_NMD_PD_SPRAY_FREEBIE",

COALESCE(SUM(CASE WHEN product = 'body_wash' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_BODY_WASH_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'body_wash' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_BODY_WASH_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_BONE_TABLETS_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_BONE_TABLETS_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'joint_tablet' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_JOINT_TABLET_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'joint_tablet' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_JOINT_TABLET_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_NERVE_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_NERVE_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'oil' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_OIL_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'oil' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_OIL_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'others' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_OTHERS_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'others' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_OTHERS_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'pain_healing_cream' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_PAIN_HEALING_CREAM_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'pain_healing_cream' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_PAIN_HEALING_CREAM_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_ROLL_ON_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_ROLL_ON_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'spray' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_SPRAY_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'spray' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP16_D2C_PRIMARY_NMD_PD_SPRAY_PTYPE_REPEAT_FREEBIE",

COALESCE(SUM(CASE WHEN freebie = 'YES' THEN metric ELSE 0 END),0) AS "TOTAL_D2C_PRIMARY_NMD_FREEBIE_ALL",
--d2c all
COALESCE(SUM(CASE WHEN freebie IS NULL THEN metric ELSE 0 END), 0) AS "TOTAL_D2C_PRIMARY_Y_ALL"
 
FROM pivot
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table public.ds6_d2c_secondary_orders_jan25_may26 as (
with base as  (
select 
order_date,new_customers,freebie,
product,
shipping_region,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
COALESCE(SUM(orders) FILTER (where shipping_region IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
COALESCE(SUM(orders) FILTER (where shipping_region = 'Kerala'), 0) AS Kerala,
COALESCE(SUM(orders) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra')), 0) AS Maha,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
COALESCE(SUM(orders) FILTER (WHERE shipping_region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
FROM zanskar_orders.zanskar_d2c_secondary_site_orders
where order_date between '2025-01-01' and '2026-09-29' and orders = 1  and product_title_at_time_of_sale is not null
group by order_date,product,shipping_region,new_customers,freebie
),
pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",product,new_customers,freebie,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',product,new_customers,freebie, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',product,new_customers,freebie,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',product,new_customers,freebie, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',product,new_customers,freebie,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',product,new_customers,freebie,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',product,new_customers,freebie,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',product,new_customers,freebie, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',product,new_customers,freebie, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',product,new_customers,freebie,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',product,new_customers,freebie, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',product,new_customers,freebie, Odisha FROM base
    UNION ALL SELECT order_date, 'NE',product,new_customers,freebie, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',product,new_customers,freebie, BiharJ FROM base
  )
  	select 
  	"Date",
  	"Geo",
--  	productwise
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP9_D2C_SECONDARY_Y_PD_BONE_TABLETS",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP9_D2C_SECONDARY_Y_PD_NERVE",

-- new repeat
COALESCE(SUM(CASE WHEN new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP10_D2C_SECONDARY_Y_PTYPE_NEW",
COALESCE(SUM(CASE WHEN new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP10_D2C_SECONDARY_Y_PTYPE_REPEAT",

-- product with new repeat
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP11_D2C_SECONDARY_Y_PD_BONE_TABLETS_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP11_D2C_SECONDARY_Y_PD_BONE_TABLETS_PTYPE_REPEAT",
COALESCE(SUM(CASE WHEN product = 'nerve' AND new_customers = 1 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP11_D2C_SECONDARY_Y_PD_NERVE_PTYPE_NEW",
COALESCE(SUM(CASE WHEN product = 'nerve' AND new_customers = 0 AND freebie IS NULL THEN metric ELSE 0 END),0) AS "GRP11_D2C_SECONDARY_Y_PD_NERVE_PTYPE_REPEAT",

COALESCE(SUM(CASE WHEN new_customers = 1 AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP17_D2C_SECONDARY_NMD_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN new_customers = 0 AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP17_D2C_SECONDARY_NMD_PTYPE_REPEAT_FREEBIE",

--freebies
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP12_D2C_SECONDARY_NMD_PD_BONE_TABLETS_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP12_D2C_SECONDARY_NMD_PD_NERVE_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'body_wash' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP12_D2C_SECONDARY_NMD_PD_BODY_WASH_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND freebie = 'YES' THEN metric ELSE 0 END),0) AS "GRP12_D2C_SECONDARY_NMD_PD_ROLL_ON_FREEBIE",

COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_BONE_TABLETS_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'bone_tablets' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_BONE_TABLETS_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_NERVE_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'nerve' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_NERVE_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'body_wash' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_BODY_WASH_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'body_wash' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_BODY_WASH_PTYPE_REPEAT_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND freebie = 'YES' AND new_customers = 1 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_ROLL_ON_PTYPE_NEW_FREEBIE",
COALESCE(SUM(CASE WHEN product = 'roll_on' AND freebie = 'YES' AND new_customers = 0 THEN metric ELSE 0 END),0) AS "GRP18_D2C_SECONDARY_NMD_PD_ROLL_ON_PTYPE_REPEAT_FREEBIE",

COALESCE(SUM(CASE WHEN  freebie = 'YES' THEN metric ELSE 0 END),0) AS "TOTAL_D2C_SECONDARY_NMD_FREEBIE_ALL",
--d2c all
COALESCE(SUM(CASE WHEN freebie IS NULL THEN metric ELSE 0 END), 0) AS "TOTAL_D2C_SECONDARY_Y_ALL"
 
FROM pivot
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);



create table public.ds1_fb_ads_jan2024_may2026 as (
with base as (
select 
campaign_date,
account_name,objective,product_category,adset_type,
region ,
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
FROM zanskar_fb_ads.zanskar_fb_dims_merge
where campaign_date between '2025-01-01' and '2026-09-29'
group by campaign_date,account_name,objective,product_category,adset_type,region
),
 pivot as (
SELECT account_name,objective,product_category,adset_type,campaign_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Maha', Maha FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'MP', MP FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'NE', NE FROM base
    UNION ALL SELECT account_name,objective,product_category,adset_type,campaign_date, 'BiharJ', BiharJ FROM base
  )
  	select
  	"Date",
  	"Geo",

--	OBJ
	COALESCE(SUM(CASE WHEN objective = 'LINK_CLICKS' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_OBJ_LINK_CLICKS",
COALESCE(SUM(CASE WHEN objective = 'OUTCOME_AWARENESS' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_OBJ_OUTCOME_AWARENESS",
COALESCE(SUM(CASE WHEN objective = 'OUTCOME_SALES' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_OBJ_OUTCOME_SALES",

--	ADSET
	COALESCE(SUM(CASE WHEN ADSET_TYPE = 'collab' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_ADSET_TYPE_COLLAB",
	COALESCE(SUM(CASE WHEN ADSET_TYPE = 'non_collab' THEN metric ELSE 0 END), 0) AS "GRP2_META_MD_ADSET_TYPE_NON_COLLAB",

--product
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'nerve' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'oil' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_OIL",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'pain_relief_spray' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_PAIN_RELIEF_SPRAY",
COALESCE(SUM(CASE WHEN product_category = 'roll_on' THEN metric ELSE 0 END), 0) AS "GRP3_META_MD_PD_ROLL_ON",

-- product x account
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_BONE_TABLET",

COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_JOINT_TABLET",

COALESCE(SUM(CASE WHEN product_category = 'nerve' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'nerve' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'nerve' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'nerve' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_NERVE",

COALESCE(SUM(CASE WHEN product_category = 'oil' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_OIL",
COALESCE(SUM(CASE WHEN product_category = 'oil' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_OIL",
COALESCE(SUM(CASE WHEN product_category = 'oil' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_OIL",
COALESCE(SUM(CASE WHEN product_category = 'oil' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_OIL",

COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_OTHERS_UNMAPPED",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_OTHERS_UNMAPPED",

COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_PAIN_HEALING_CREAM",

COALESCE(SUM(CASE WHEN product_category = 'pain_relief_spray' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_PAIN_RELIEF_SPRAY",
COALESCE(SUM(CASE WHEN product_category = 'pain_relief_spray' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_PAIN_RELIEF_SPRAY",
COALESCE(SUM(CASE WHEN product_category = 'pain_relief_spray' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_PAIN_RELIEF_SPRAY",
COALESCE(SUM(CASE WHEN product_category = 'pain_relief_spray' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_PAIN_RELIEF_SPRAY",

COALESCE(SUM(CASE WHEN product_category = 'roll_on' AND account_name = 'Zanskar Health Ads (1)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS1_PD_ROLL_ON",
COALESCE(SUM(CASE WHEN product_category = 'roll_on' AND account_name = 'Zanskar Health Ads (3)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS3_PD_ROLL_ON",
COALESCE(SUM(CASE WHEN product_category = 'roll_on' AND account_name = 'Zanskar Health Ads (Backup)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_BACKUP_PD_ROLL_ON",
COALESCE(SUM(CASE WHEN product_category = 'roll_on' AND account_name = 'Zanskar Health (spray)' THEN metric ELSE 0 END), 0) AS "GRP4_META_MD_ACC_NAME_ADS_SPRAY_PD_ROLL_ON",



	COALESCE(SUM(metric), 0) AS "TOTAL_META_MD_ALL" 
  FROM pivot
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


create table public.ds3_google as (
WITH geo_data AS (
    SELECT 
      campaign_date,
      campaign_type,
      campaign_name,
      spend,
      COALESCE(geo_state, geo_region) AS geo
    FROM zanskar_gads.zanskar_gads_cmp_geo
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-09-29'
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
        WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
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
   COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS "GRP13_GOOGLE_MD_CMP_TYPE_PERF_MAX",
COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP13_GOOGLE_MD_CMP_TYPE_SEARCH",
COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP13_GOOGLE_MD_CMP_TYPE_DEMAND_GEN",
COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS "GRP13_GOOGLE_MD_CMP_TYPE_VIDEO",
COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP13_GOOGLE_MD_CMP_TYPE_SHOPPING",
COALESCE(SUM(CASE WHEN campaign_group = 'other' THEN metric ELSE 0 END), 0) AS "GRP13_GOOGLE_MD_CMP_TYPE_OTHER",
 COALESCE(SUM(metric), 0) AS "TOTAL_GOOGLE_MD_ALL"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
)


create table public.ds4_google as (
WITH geo_data AS (
    SELECT 
      campaign_date,
      campaign_type,
      adgroup_name,
      spend,
      COALESCE(geo_state, geo_region) AS geo
    FROM zanskar_gads.zanskar_gads_adgroup_geo
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-09-29'
  ),
  base AS (
    SELECT 
      campaign_date,
      adgroup_name, campaign_type,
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
    GROUP BY campaign_date, adgroup_name, campaign_type
  ),
  unpivoted AS (
    SELECT campaign_date AS "Date", 'APT' AS "Geo", adgroup_name, campaign_type, APT AS metric FROM base
    UNION ALL SELECT campaign_date, 'Maha', adgroup_name, campaign_type, Maha FROM base
    UNION ALL SELECT campaign_date, 'Karnataka', adgroup_name, campaign_type, Karnataka FROM base
    UNION ALL SELECT campaign_date, 'Delhi_UP_H', adgroup_name, campaign_type, Delhi_UP_H FROM base
    UNION ALL SELECT campaign_date, 'Tamil_Nadu', adgroup_name, campaign_type, Tamil_Nadu FROM base
    UNION ALL SELECT campaign_date, 'Gujarat', adgroup_name, campaign_type, Gujarat FROM base
    UNION ALL SELECT campaign_date, 'West_Bengal', adgroup_name, campaign_type, West_Bengal FROM base
    UNION ALL SELECT campaign_date, 'PB_HP_JK', adgroup_name, campaign_type, PB_HP_JK FROM base
    UNION ALL SELECT campaign_date, 'Rajasthan', adgroup_name, campaign_type, Rajasthan FROM base
    UNION ALL SELECT campaign_date, 'Kerala', adgroup_name, campaign_type, Kerala FROM base
    UNION ALL SELECT campaign_date, 'MP', adgroup_name, campaign_type, MP FROM base
    UNION ALL SELECT campaign_date, 'Odisha', adgroup_name, campaign_type, Odisha FROM base
    UNION ALL SELECT campaign_date, 'NE', adgroup_name, campaign_type, NE FROM base
    UNION ALL SELECT campaign_date, 'BiharJ', adgroup_name, campaign_type, BiharJ FROM base
  ),
  categorized AS (
    SELECT 
      "Date",
      "Geo",
      CASE 
        WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
        WHEN campaign_type = 'SEARCH' then 'SEARCH'
        WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
         ELSE 'other'
      END AS campaign_group,
      CASE
WHEN adgroup_name ILIKE '%cream%' AND adgroup_name NOT ILIKE '%nerve%' AND adgroup_name NOT ILIKE '%bone%' AND adgroup_name NOT ILIKE '%tablet%' AND adgroup_name NOT ILIKE '%cartil%' THEN 'pain_healing_cream'
WHEN adgroup_name ILIKE '%cartil%' THEN 'joint_tablet'
WHEN adgroup_name ILIKE '%bone%' THEN 'bone_tablet'
WHEN adgroup_name ILIKE '%nerve%' THEN 'nerve'
ELSE 'others_unmapped'
END AS product_category,
      metric
    FROM unpivoted
  )
  SELECT 
    "Date",
    "Geo",
  COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SEARCH_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SEARCH_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SEARCH_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'nerve' AND campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SEARCH_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SEARCH_PD_OTHERS_UNMAPPED",

COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_DEMAND_GEN_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_DEMAND_GEN_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_DEMAND_GEN_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'nerve' AND campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_DEMAND_GEN_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_DEMAND_GEN_PD_OTHERS_UNMAPPED",

COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'nerve' AND campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_OTHERS_UNMAPPED",

COALESCE(SUM(CASE WHEN product_category = 'pain_healing_cream' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_OTHER_PD_PAIN_HEALING_CREAM",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_OTHER_PD_JOINT_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablet' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_OTHER_PD_BONE_TABLET",
COALESCE(SUM(CASE WHEN product_category = 'nerve' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_OTHER_PD_NERVE",
COALESCE(SUM(CASE WHEN product_category = 'others_unmapped' AND campaign_group = 'other' THEN metric ELSE 0 END), 0) AS "GRP14_GOOGLE_MD_CMP_TYPE_OTHER_PD_OTHERS_UNMAPPED"
  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
)



create table PUBLIC.DS7_whatsapp_national as (
  SELECT CAMPAIGN_DATE as "Date",
  COALESCE(SUM(CASE WHEN platform = 'WhatsApp Marketing' THEN price ELSE 0 END),0) AS "TOTAL_WHATSAPP_MARKETING_MD_SPEND_NOGEO",
COALESCE(SUM(CASE WHEN platform = 'WhatsApp Utility' THEN price ELSE 0 END),0) AS "TOTAL_WHATSAPP_UTILITY_MD_SPEND_NOGEO",
COALESCE(SUM(CASE WHEN platform = 'SMS' THEN price ELSE 0 END),0) AS "TOTAL_SMS_MD_SPEND_NOGEO",
COALESCE(SUM(CASE WHEN platform = 'Email' THEN price ELSE 0 END),0) AS "TOTAL_EMAIL_MD_SPEND_NOGEO",
COALESCE(SUM(CASE WHEN platform = 'WhatsApp Service' THEN price ELSE 0 END),0) AS "TOTAL_WHATSAPP_SERVICE_MD_SPEND_NOGEO"
  FROM zanskar_other_ads.zanskar_whatsapp_marketing_spend
  where CAMPAIGN_DATE between '2025-01-01' and '2026-09-29'
  GROUP BY "Date"
  ORDER BY "Date"
);


create table public.ds8_google_national as (
WITH geo_data AS (
    SELECT 
      campaign_date as "Date",
      campaign_type,
      campaign,
      product_category,
      sum(cost) as metric
    FROM zanskar_gads.zanskar_gads_product_jan25_jul26_national
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-09-29'
    group by campaign_date,campaign_type,campaign,product_category
  )
  SELECT 
    "Date",
   COALESCE(SUM(CASE WHEN campaign_type = 'Performance Max' THEN metric ELSE 0 END), 0) AS "GRP21_GOOGLE_MD_CMP_TYPE_PERF_MAX_NOGEO",
COALESCE(SUM(CASE WHEN campaign_type = 'Shopping' THEN metric ELSE 0 END), 0) AS "GRP21_GOOGLE_MD_CMP_TYPE_SHOPPING_NOGEO",

COALESCE(SUM(CASE WHEN product_category = 'bone_tablets' THEN metric ELSE 0 END), 0) AS "GRP20_GOOGLE_MD_PD_BONE_TABLETS_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' THEN metric ELSE 0 END), 0) AS "GRP20_GOOGLE_MD_PD_JOINT_TABLET_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'oil' THEN metric ELSE 0 END), 0) AS "GRP20_GOOGLE_MD_PD_OIL_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END), 0) AS "GRP20_GOOGLE_MD_PD_OTHERS_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'Pain_Healing_Cream' THEN metric ELSE 0 END), 0) AS "GRP20_GOOGLE_MD_PD_PAIN_HEALING_CREAM_NOGEO",

COALESCE(SUM(CASE WHEN product_category = 'bone_tablets' AND campaign_type = 'Performance Max' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_PERF_MAX_PD_BONE_TABLETS_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'bone_tablets' AND campaign_type = 'Shopping' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_BONE_TABLETS_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND campaign_type = 'Performance Max' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_PERF_MAX_PD_JOINT_TABLET_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'joint_tablet' AND campaign_type = 'Shopping' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_JOINT_TABLET_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'oil' AND campaign_type = 'Performance Max' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_PERF_MAX_PD_OIL_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'oil' AND campaign_type = 'Shopping' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_OIL_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'others' AND campaign_type = 'Performance Max' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_PERF_MAX_PD_OTHERS_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'others' AND campaign_type = 'Shopping' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_OTHERS_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'Pain_Healing_Cream' AND campaign_type = 'Performance Max' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_PERF_MAX_PD_PAIN_HEALING_CREAM_NOGEO",
COALESCE(SUM(CASE WHEN product_category = 'Pain_Healing_Cream' AND campaign_type = 'Shopping' THEN metric ELSE 0 END), 0) AS "GRP22_GOOGLE_MD_CMP_TYPE_SHOPPING_PD_PAIN_HEALING_CREAM_NOGEO",

COALESCE(SUM(metric), 0) AS "TOTAL_GOOGLE_MD_ALL_NOGEO"
  FROM geo_data
  GROUP BY "Date"
  ORDER BY "Date"
)


