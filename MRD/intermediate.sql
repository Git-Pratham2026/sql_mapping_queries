--fb ads
create table public.meta_spends_jan24_mar26 as(
with base as (
select 
campaign_date,
ad_name,
region ,
campaign_name,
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
FROM public.merged_dims_measures mdm 
where campaign_date between '2024-01-01' and '2026-03-30'
group by campaign_date,ad_name,region,campaign_name
),
 pivot as (
SELECT ad_name,campaign_name,campaign_date AS "Date", 'APT' AS "Geo", APT AS metric FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Maha', Maha FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Karnataka', Karnataka FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Delhi_UP_H', Delhi_UP_H FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Tamil_Nadu', Tamil_Nadu FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Gujarat', Gujarat FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'West_Bengal', West_Bengal FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'PB_HP_JK', PB_HP_JK FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Rajasthan', Rajasthan FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Kerala', Kerala FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'MP', MP FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'Odisha', Odisha FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'NE', NE FROM base
    UNION ALL SELECT ad_name,campaign_name,campaign_date, 'BiharJ', BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",

case
	when campaign_name ilike '%dpa%' or campaign_name ilike '%catalog%' then 'dpa'
    else 'non_dpa'
	end as dpa_campaigns,
case
     WHEN ad_name ILIKE '%VIDEO%' THEN 'VIDEO'
     WHEN ad_name ILIKE '%STATIC%' THEN 'STATIC'
     ELSE 'OTHERS'
     END AS GRP,
  CASE
    WHEN ad_name ILIKE '%dinning%' 
      OR ad_name ILIKE '%dining%' 
      OR ad_name ILIKE '%bowl%' 
      OR ad_name ILIKE '%bottle%' 
      OR ad_name ILIKE '%cup%' 
      OR ad_name ILIKE '%floralcup%' 
      OR ad_name ILIKE '%platter%' 
      OR ad_name ILIKE '%glass%' 
      OR ad_name ILIKE '%tumbler%' 
      OR ad_name ILIKE '%jug%' 
      OR ad_name ILIKE '%tissue%' 
    THEN 'Dining'

    WHEN ad_name ILIKE '%kitchen%' 
      OR ad_name ILIKE '%jar%' 
      OR ad_name ILIKE '%steel%' 
      OR ad_name ILIKE '%groovo%' 
      OR ad_name ILIKE '%lunch%' 
      OR ad_name ILIKE '%cook%' 
      OR ad_name ILIKE '%fridge%' 
    THEN 'Kitchen'

    WHEN ad_name ILIKE '%decor%' 
      OR ad_name ILIKE '%holder%' 
    THEN 'Decor'

    WHEN ad_name ILIKE '%bath%' 
    THEN 'Bath'

    ELSE 'Others'
END as product_mapping,
  	metric
  	from pivot)
  	select
  	"Date",
  	"Geo",

--	dpa
	COALESCE(SUM(CASE WHEN dpa_campaigns = 'dpa' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_DPA",
	COALESCE(SUM(CASE WHEN dpa_campaigns = 'non_dpa' THEN metric ELSE 0 END), 0) AS "GRP1_META_MD_NON_DPA",
--	grp
	COALESCE(SUM(CASE WHEN GRP = 'VIDEO' THEN metric ELSE 0 END), 0) AS "GRP51_META_MD_GRP_VIDEO",
	COALESCE(SUM(CASE WHEN GRP = 'STATIC' THEN metric ELSE 0 END), 0) AS "GRP51_META_MD_GRP_NON_STATIC",
	COALESCE(SUM(CASE WHEN GRP = 'OTHERS' THEN metric ELSE 0 END), 0) AS "GRP51_META_MD_GRP_OTHERS",
--product
	COALESCE(SUM(CASE WHEN product_mapping = 'Dining' THEN metric ELSE 0 END), 0) AS "GRP52_META_MD_PRDT_DINING",
    COALESCE(SUM(CASE WHEN product_mapping = 'Kitchen' THEN metric ELSE 0 END), 0) AS "GRP52_META_MD_PRDT_KITCHEN",
    COALESCE(SUM(CASE WHEN product_mapping = 'Decor' THEN metric ELSE 0 END), 0) AS "GRP52_META_MD_PRDT_DECOR",
	COALESCE(SUM(CASE WHEN product_mapping = 'Bath' THEN metric ELSE 0 END), 0) AS "GRP52_META_MD_PRDT_BATH",
    COALESCE(SUM(CASE WHEN product_mapping = 'Others' THEN metric ELSE 0 END), 0) AS "GRP52_META_MD_PRDT_OTHERS",

	COALESCE(SUM(metric), 0) AS "META_MD_ALL" 
  FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
  );

  
  --google ads

create table public.google_spends_jan24_mar26 as(
with base as (
select 
campaign_date,
campaign_type,
campaign_name,
geo_state,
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
FROM nestasia_gads.nestasia_gads_cmp_geo ngcg 
where campaign_date between '2024-01-01' and '2026-03-30'
group by campaign_date,campaign_type,campaign_name,geo_state
),
 pivot as (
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
  categorised as (
  select
  "Date",
  "Geo",
	     CASE 
        WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
        WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
        WHEN campaign_type = 'SEARCH' then 'SEARCH'
        WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
        WHEN campaign_type = 'VIDEO' then 'VIDEO'
		else 'OTHERS'
      END AS campaign_group,
      case 
      	WHEN campaign_name ilike '%dinning%' or campaign_name ilike '%dining%' or campaign_name ilike '%bowl%' then 'Dinning'
        WHEN campaign_name ilike '%Kitchen%' then 'Kitchen'
        WHEN campaign_name ilike '%decor%'  then 'Decor'
        else 'Others_unmapped'
      end as product_category,
      case 
 			when campaign_type = 'SEARCH' and  campaign_name  ilike '%brand%' and  campaign_name not ilike   '%non%' then 'brand_campaign'
 			when (campaign_type = 'SEARCH' and campaign_name  ilike '%brand%' and  campaign_name  ilike   '%non%' ) or
 			 campaign_name in ('Nestasia_Search_Generic (New)_Categories_18th Jan 24',
 			'Category | Kitchen | DSA | Search',
 			'Category | Dining | Generic Search Category | Dining | Generic Search for max Conv Value No ROAS'
 			'Nestasia_KW_Generic_Search_15th_may_Jars',
 			'ML_Search_Rakhi_17July',
 			'Nestasia_KW_Generic_Search_15th_may_Lunch_Boxes',
 			'Nestasia_KW_Generic_Search_15th_may_Water_Bottles',
 			'Category | Dining | Generic Search',
 			'Nestasia_Search_Generic_Broad_Decor_24th_Dec_2024',
 			'ML_Search_celeb_19Aug',
 			'Nestasia_KW_Generic_Search_9th_may_Exact',
 			'Nestasia_KW_Generic_Search_6th_may',
 			'Nestasia_RakhiSale_GenericSearch_12JULY25',
 			'Nestasia_KW_Generic_Search_15th_may_Fridge_Containers',
 			'Nestasia_WeddingGift_SearchCampaign_29thNov25',
 			'Category | Others | Remarketing | DSA | Search',
 			'ML_Search_DSA_Category_12July',
 			'Category | Decor | DSA | Search',
 			'ML_Search_Shoulder&Tote Bags_15/07/24',
 			'Nestasia_Search_Generic_Broad_Dining-Kitchen_24th_Dec_2024',
 			'Category | Bath | DSA | Search')then 'non_brand_campaign'
 			else 'other_campaigns'
 		end as brand_mapping,
    metric
    from pivot
    )
    select 
    "Date",
    "Geo",
--campaign_level
    COALESCE(SUM(CASE WHEN campaign_group= 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_DEMAND_GEN",
	COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_PERFORMANCE_MAX",
	COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SEARCH",
	COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_SHOPPING",
	COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_VIDEO",
	COALESCE(SUM(CASE WHEN campaign_group = 'OTHERS' THEN metric ELSE 0 END), 0) AS "GRP2_GOOGLE_MD_OTHERS",	
	COALESCE(SUM(CASE WHEN campaign_group in ('DEMAND_GEN','PERFORMANCE_MAX','OTHERS','SHOPPING','VIDEO') THEN metric ELSE 0 END), 0) AS "GOOGLE_MD_NON_SEARCH",	
    
--product_level 
    COALESCE(SUM(CASE WHEN product_category= 'Dinning' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_PRDT_DINNING",
	COALESCE(SUM(CASE WHEN product_category = 'Kitchen' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_PRDT_KITCHEN",
	COALESCE(SUM(CASE WHEN product_category = 'Decor' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_PRDT_DECOR",
	COALESCE(SUM(CASE WHEN product_category = 'Others_unmapped' THEN metric ELSE 0 END), 0) AS "GRP3_GOOGLE_MD_PRDT_OTHERS",
	
--	brand/nonbrand
    coalesce(sum(case when brand_mapping='brand_campaign' then metric else 0 end),0) as "GRP50_GOOGLE_MD_BRAND_CAMPAIGN",
    coalesce(sum(case when brand_mapping='non_brand_campaign' then metric else 0 end),0) as "GRP50_GOOGLE_MD_NON_BRAND_CAMPAIGN",
    coalesce(sum(case when brand_mapping='other_campaigns' then metric else 0 end),0) as "GRP50_GOOGLE_MD_OTHER_CAMPAIGNS",
    COALESCE(SUM(metric), 0) AS "GOOGLE_MD_ALL" 
    
  FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--d2c orders
create table public.d2c_orders_jan24_mar26 as (
with base as  (
select 
order_date,
category,
new_or_returning_customer,
state,
COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
COALESCE(SUM(quantity) FILTER (where state IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat,
COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
COALESCE(SUM(quantity) FILTER (where state = 'Kerala'), 0) AS Kerala,
COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
FROM nestasia_orders.nestasia_d2c_orders_jan2024_mar2026   
where cancelled='False' and return='False' and gross_sales != 0 and order_date between '2024-01-01' and '2026-03-30' 
group by order_date,category,new_or_returning_customer,state
),
 pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",category,new_or_returning_customer,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category,new_or_returning_customer, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category,new_or_returning_customer,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category,new_or_returning_customer, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category,new_or_returning_customer,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category,new_or_returning_customer,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',category,new_or_returning_customer,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category,new_or_returning_customer, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category,new_or_returning_customer, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category,new_or_returning_customer,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category,new_or_returning_customer, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category,new_or_returning_customer, Odisha FROM base
    UNION ALL SELECT order_date, 'NE',category,new_or_returning_customer, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category,new_or_returning_customer, BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",
  new_or_returning_customer,
  case 
  	when category ='Dining' then 'Dining'
  	when category ='Kitchen' then 'Kitchen'
  	when category='Decor' then 'Decor'
  	else 'others'
  end as product_category,
  	metric
  	from pivot
  	)
  	select 
  	"Date",
  	"Geo",
--  	productwise 
COALESCE(SUM(CASE when product_category = 'Dining' THEN metric ELSE 0 END),0) AS "GRP4_D2C_PRDT_Dining",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' THEN metric ELSE 0 END),0) AS "GRP4_D2C_PRDT_Kitchen",
COALESCE(SUM(CASE WHEN product_category = 'Decor' THEN metric ELSE 0 END),0) AS "GRP4_D2C_PRDT_Decor",
COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END),0) AS "GRP4_D2C_PRDT_others",
-- new repeat
COALESCE(SUM(CASE when new_or_returning_customer = 'New' THEN metric ELSE 0 END),0) AS "GRP5_D2C_New_all",
COALESCE(SUM(CASE when new_or_returning_customer = 'Returning' THEN metric ELSE 0 END),0) AS "GRP5_D2C_Repeat_all",

--product with new repeat
COALESCE(SUM(CASE when product_category = 'Dining'  and new_or_returning_customer = 'New' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_Dining_new",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' and new_or_returning_customer = 'New' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_Kitchen_new",
COALESCE(SUM(CASE WHEN product_category = 'Decor' and new_or_returning_customer = 'New' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_Decor_new",
COALESCE(SUM(CASE WHEN product_category = 'others' and  new_or_returning_customer = 'New' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_others_new",

COALESCE(SUM(CASE when product_category = 'Dining'  and new_or_returning_customer = 'Returning' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_Dining_repeat",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' and new_or_returning_customer = 'Returning' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_Kitchen_repeat",
COALESCE(SUM(CASE WHEN product_category = 'Decor' and new_or_returning_customer = 'Returning' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_Decor_repeat",
COALESCE(SUM(CASE WHEN product_category = 'others' and  new_or_returning_customer = 'Returning' THEN metric ELSE 0 END),0) AS "GRP6_D2C_PRDT_others_repeat",

--d2c all
COALESCE(SUM(metric), 0) AS "D2C_Y_ALL"
 
FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);
  






--amazon orders
create table  public.amazon_orders_jan24_mar26 as (
with base as  (
select 
order_date,
category,
shipping_state_or_city,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) in('KARNATAKA','KA')), 0) AS Karnataka,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('UTTARAKHAND', 'UTTAR PRADESH','UP','U.P','U.P.','DELHI','DL','HARYANA','HR')), 0) AS Delhi_UP_H,
COALESCE(SUM(quantity) FILTER (where upper(shipping_state_or_city) IN ('CHANDIGARH', 'PUNJAB','PB','JAMMU & KASHMIR','HIMACHAL PRADESH','HP')), 0) AS PB_HP_JK,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('TAMIL NADU','TN', 'PUDUCHERRY')), 0) AS Tamil_Nadu,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('GUJARAT', 'DADRA AND NAGAR HAVELI')), 0) AS Gujarat,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) = 'WEST BENGAL'), 0) AS West_Bengal,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN('RAJASTHAN','RJ')), 0) AS Rajasthan,
COALESCE(SUM(quantity) FILTER (where upper(shipping_state_or_city) IN('KERALA','KL')), 0) AS Kerala,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) = 'ODISHA'), 0) AS Odisha,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('TELANGANA', 'ANDHRA PRADESH','AP')), 0) AS APT,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('CHHATTISGARH', 'MADHYA PRADESH','MP')), 0) AS MP,
COALESCE(SUM(quantity) FILTER (WHERE upper(shipping_state_or_city) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM')), 0) AS NE
FROM nestasia_orders.nestasia_amazon_orders_31dec2023_30mar2026   
where order_date between '2024-01-01' and '2026-03-30'
group by order_date,category,shipping_state_or_city
),
 pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",category,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category,Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',category,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category,PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category,Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category,MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category,Odisha FROM base
    UNION ALL SELECT order_date, 'NE',category,NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category,BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",
  case 
  	when category ='Dining' then 'Dining'
  	when category ='Kitchen' then 'Kitchen'
  	when category='Bath' then 'Bath'
  	else 'others'
  end as product_category,
  	metric
  	from pivot
  	)
  	select 
  	"Date",
  	"Geo",
--  	productwise 
COALESCE(SUM(CASE when product_category = 'Dining' THEN metric ELSE 0 END),0) AS "GRP7_AMAZON_PRDT_Dining",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' THEN metric ELSE 0 END),0) AS "GRP7_AMAZON_PRDT_Kitchen",
COALESCE(SUM(CASE WHEN product_category = 'Bath' THEN metric ELSE 0 END),0) AS "GRP7_AMAZON_PRDT_Bath",
COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END),0) AS "GRP7_AMAZON_PRDT_others",

COALESCE(SUM(CASE WHEN product_category in ('Bath','others') THEN metric ELSE 0 END),0) AS "AMAZON_PRDT_others2",

--amazon all
COALESCE(SUM(metric), 0) AS "AMAZON_Y_ALL"
 
FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);






--offline store 
create table public.offline_orders_jan24_mar26 as (
with base as  (
select 
order_date,
category,
new_repeat,
state,
COALESCE(SUM(quantity) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
COALESCE(SUM(quantity) FILTER (where state IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli','Daman and Diu')), 0) AS Gujarat,
COALESCE(SUM(quantity) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal,
COALESCE(SUM(quantity) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan,
COALESCE(SUM(quantity) FILTER (where state = 'Kerala'), 0) AS Kerala,
COALESCE(SUM(quantity) FILTER (WHERE state = 'Odisha'), 0) AS Odisha,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
COALESCE(SUM(quantity) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
FROM nestasia_orders.nestasia_offline_stores_orders_jan2025_mar2026 nosojm    
where cancelled='False' and return='False' and gross_sales != 0 
and order_date between '2024-01-01' and '2026-03-30' 
group by order_date,category,new_repeat,state
),
 pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",category,new_repeat,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category,new_repeat, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category,new_repeat,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category,new_repeat, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category,new_repeat,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category,new_repeat,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',category,new_repeat,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category,new_repeat, PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category,new_repeat, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category,new_repeat,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category,new_repeat, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category,new_repeat, Odisha FROM base
    UNION ALL SELECT order_date, 'NE',category,new_repeat, NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category,new_repeat, BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",
  new_repeat,
  case 
  	when category ='Dining'  and category != 'Dinning' then 'Dining'
  	when category ='Decor' then 'Decor'
  	when category='Kitchen' then 'Kitchen'
  	else 'others'
  end as product_category,
  	metric
  	from pivot
  	)
  	select 
  	"Date",
  	"Geo",
--  	productwise 
COALESCE(SUM(CASE when product_category = 'Dining' THEN metric ELSE 0 END),0) AS "GRP8_OFFLINE_PRDT_Dining",
COALESCE(SUM(CASE WHEN product_category = 'Decor' THEN metric ELSE 0 END),0) AS "GRP8_OFFLINE_PRDT_Decor",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' THEN metric ELSE 0 END),0) AS "GRP8_OFFLINE_PRDT_Kitchen",
COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END),0) AS "GRP8_OFFLINE_PRDT_others",
-- new repeat
COALESCE(SUM(CASE when new_repeat = 'New' THEN metric ELSE 0 END),0) AS "GRP9_OFFLINE_New_all",
COALESCE(SUM(CASE when new_repeat in ('Repeat','Returning') THEN metric ELSE 0 END),0) AS "GRP9_OFFLINE_Repeat_all",

--product with new repeat
COALESCE(SUM(CASE when product_category = 'Dining'  and new_repeat = 'New' THEN metric ELSE 0 END),0) AS "GRP10_OFFLINE_PRDT_Dining_new",
COALESCE(SUM(CASE WHEN product_category = 'Decor' and new_repeat = 'New' THEN metric ELSE 0 END),0) AS "GRP10_OFFLINE_PRDT_Decor_new",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' and new_repeat = 'New' THEN metric ELSE 0 END),0) AS "GRP10_OFFLINE_PRDT_Kitchen_new",
COALESCE(SUM(CASE WHEN product_category = 'others' and  new_repeat = 'New' THEN metric ELSE 0 END),0) AS "GRP10_OFFLINE_PRDT_others_new",

COALESCE(SUM(CASE when product_category = 'Dining'  and new_repeat in ('Repeat','Returning') THEN metric ELSE 0 END),0) AS "GRP11_OFFLINE_PRDT_Dining_repeat",
COALESCE(SUM(CASE WHEN product_category = 'Decor' and new_repeat in ('Repeat','Returning') THEN metric ELSE 0 END),0) AS "GRP11_OFFLINE_PRDT_Decor_repeat",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' and new_repeat in ('Repeat','Returning') THEN metric ELSE 0 END),0) AS "GRP11_OFFLINE_PRDT_Kitchen_repeat",
COALESCE(SUM(CASE WHEN product_category = 'others' and new_repeat in ('Repeat','Returning') THEN metric ELSE 0 END),0) AS "GRP11_OFFLINE_PRDT_others_repeat",

--offline all
COALESCE(SUM(metric), 0) AS "OFFLINE_Y_ALL"
 
FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


--myntra orders
create table public.myntra_orders_jan24_mar26 as (
with base as  (
select 
order_date,
category,
shipping_state_city,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'Karnataka'), 0) AS Karnataka,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
COALESCE(SUM(quantity) FILTER (where shipping_state_city IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Gujarat', 'Dadra and Nagar Haveli','Daman and Diu')), 0) AS Gujarat,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'West Bengal'), 0) AS West_Bengal,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'Rajasthan'), 0) AS Rajasthan,
COALESCE(SUM(quantity) FILTER (where shipping_state_city = 'Kerala'), 0) AS Kerala,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'Odisha'), 0) AS Odisha,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Goa', 'Maharashtra')), 0) AS Maha,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
FROM nestasia_orders.nestasia_myntra_orders_jan2025_08apr2026 nmoja 
where order_date between '2024-01-01' and '2026-03-30' 
group by order_date,category,shipping_state_city
),
 pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",category,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',category,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category,PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category, Odisha FROM base
    UNION ALL SELECT order_date, 'NE',category,NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category, BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",
  case 
  	when category ='Dining'  then 'Dining'
  	when category ='Kitchen' then 'Kitchen'
  	else 'others'
  end as product_category,
  	metric
  	from pivot
  	)
  	select 
  	"Date",
  	"Geo",
--  	productwise 
COALESCE(SUM(CASE when product_category = 'Dining' THEN metric ELSE 0 END),0) AS "GRP12_MYNTRA_PRDT_Dining",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' THEN metric ELSE 0 END),0) AS "GRP12_MYNTRA_PRDT_Kitchen",
COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END),0) AS "GRP12_MYNTRA_PRDT_others",
--myntra all
COALESCE(SUM(metric), 0) AS "MYNTRA_Y_ALL"
 
FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


--flipkart orders
create table public.flipkart_orders_jan24_mar26 as (
with base as  (
select 
order_date,
category,
shipping_state_city,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'Karnataka'), 0) AS Karnataka,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
COALESCE(SUM(quantity) FILTER (where shipping_state_city IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Gujarat', 'Dadra and Nagar Haveli','Daman and Diu')), 0) AS Gujarat,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'West Bengal'), 0) AS West_Bengal,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'Rajasthan'), 0) AS Rajasthan,
COALESCE(SUM(quantity) FILTER (where shipping_state_city = 'Kerala'), 0) AS Kerala,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city = 'Odisha'), 0) AS Odisha,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Goa', 'Maharashtra')), 0) AS Maha,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_city IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
FROM nestasia_orders.nestasia_flipkart_orders_jan2025_mar2026  
where order_date between '2024-01-01' and '2026-03-30' 
group by order_date,category,shipping_state_city
),
 pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",category,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',category,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category,PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category, Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category, Odisha FROM base
    UNION ALL SELECT order_date, 'NE',category,NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category, BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",
  case 
  	when category ='Dining'  then 'Dining'
  	when category ='Kitchen' then 'Kitchen'
  	else 'others'
  end as product_category,
  	metric
  	from pivot
  	)
  	select 
  	"Date",
  	"Geo",
--  	productwise 
COALESCE(SUM(CASE when product_category = 'Dining' THEN metric ELSE 0 END),0) AS "GRP13_FLIPKART_PRDT_Dining",
COALESCE(SUM(CASE WHEN product_category = 'Kitchen' THEN metric ELSE 0 END),0) AS "GRP13_FLIPKART_PRDT_Kitchen",
COALESCE(SUM(CASE WHEN product_category = 'others' THEN metric ELSE 0 END),0) AS "GRP13_FLIPKART_PRDT_others",


--fkt  all
COALESCE(SUM(metric), 0) AS "FLIPKART_Y_ALL"
 
FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);

--qcom orders
create table public.qcom_orders_jan24_mar26 as (
with base as  (
select 
order_date,
category,
channel_name,
shipping_state_or_city,
-- Karnataka (Bangalore, Bengaluru, Mangaluru, Belgaum, Mysore, Manipal, Hubli)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Karnataka', 'Bangalore', 'Bengaluru', 'Mangaluru', 'Belgaum', 'Mysore', 'Manipal', 'Hubli')), 0) AS Karnataka,

-- North: Delhi, UP, Haryana, Uttarakhand (Gurgaon, Ghaziabad, Noida, Lucknow, Dehradun, Faridabad, Kanpur, Varanasi, Meerut, Sonipat, Agra, Bareilly, Aligarh, Rohtak, Panipat, Karnal, Gorakhpur, Moradabad, Prayagraj, Allahabad, Jhansi, Haldwani, Bhiwadi)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Uttarakhand', 'Uttar Pradesh', 'Delhi', 'Haryana', 'Gurgaon', 'Ghaziabad', 'Noida 1', 'Noida', 'Lucknow', 'Dehradun', 'Faridabad', 'Kanpur', 'Varanasi', 'Meerut', 'Sonipat', 'Agra', 'Bareilly', 'Aligarh', 'Rohtak', 'Panipat', 'Karnal', 'Gorakhpur', 'Moradabad', 'Prayagraj', 'Allahabad', 'Jhansi', 'Haldwani', 'Bhiwadi')), 0) AS Delhi_UP_H,

-- North: PB, HP, JK, Chandigarh (Ludhiana, Amritsar, Jalandhar, Mohali, Kharar, Patiala, Zirakpur, Jammu, Ambala)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Chandigarh', 'Punjab', 'Jammu and Kashmir', 'Himachal Pradesh', 'Ludhiana', 'Amritsar', 'Jalandhar', 'Mohali', 'Kharar', 'Patiala', 'Zirakpur', 'Jammu', 'Ambala')), 0) AS PB_HP_JK,

-- South: Tamil Nadu & Puducherry (Chennai, Coimbatore, Pondicherry, Vellore, Salem, Trichy, Madurai, Tirupur)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Tamil Nadu', 'Puducherry', 'Chennai', 'Coimbatore', 'Pondicherry', 'Vellore', 'Salem', 'Trichy', 'Madurai', 'Tirupur')), 0) AS Tamil_Nadu,

-- West: Gujarat (Ahmedabad, Vadodara, Surat, Rajkot)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Gujarat', 'Dadra and Nagar Haveli', 'Daman and Diu', 'Ahmedabad', 'Vadodara', 'Surat', 'Rajkot')), 0) AS Gujarat,

-- East: West Bengal (Kolkata, Siliguri)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('West Bengal', 'Kolkata', 'Siliguri')), 0) AS West_Bengal,

-- West: Rajasthan (Jaipur, Udaipur, Jodhpur, Kota, Ajmer)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Rajasthan', 'Jaipur', 'Udaipur', 'Jodhpur', 'Kota', 'Ajmer')), 0) AS Rajasthan,

-- South: Kerala (Kochi, Thiruvananthapuram, Thrissur, Kozhikode, Kollam)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Kerala', 'Kochi', 'Thiruvananthapuram', 'Thrissur', 'Kozhikode', 'Kollam')), 0) AS Kerala,

-- East: Odisha (Bhubaneswar)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Odisha', 'Bhubaneswar')), 0) AS Odisha,

-- West: Maharashtra & Goa (Mumbai, Pune, Central Goa, Nagpur, Nashik, Goa, Aurangabad)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Goa', 'Maharashtra', 'Mumbai', 'Pune', 'Central Goa', 'Nagpur', 'Nashik', 'Aurangabad')), 0) AS Maha,

-- South: AP & Telangana (Hyderabad, Vizag, Visakhapatnam, Vijayawada, Guntur, Tirupati, Warangal, Kurnool, Khammam, Nellore, Kakinada)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Telangana', 'Andhra Pradesh', 'Hyderabad', 'Vizag', 'Visakhapatnam', 'Vijayawada', 'Guntur', 'Tirupati', 'Warangal', 'Kurnool', 'Khammam', 'Nellore', 'Kakinada')), 0) AS APT,

-- East: Bihar & Jharkhand (Patna, Ranchi, Jamshedpur)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Bihar', 'Jharkhand', 'Patna', 'Ranchi', 'Jamshedpur')), 0) AS BiharJ,

-- Central: MP & Chhattisgarh (Indore, Bhopal, Raipur, Gwalior)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Chhattisgarh', 'Madhya Pradesh', 'Indore', 'Bhopal', 'Raipur', 'Gwalior')), 0) AS MP,

-- North East (Guwahati, Dibrugarh)
COALESCE(SUM(quantity) FILTER (WHERE shipping_state_or_city IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram', 'Guwahati', 'Dibrugarh')), 0) AS NE  
from  nestasia_orders.nestasia_qcom_orders_apr2024_mar2026 
where order_date between '2024-01-01' and '2026-03-30' 
group by order_date,category,channel_name,shipping_state_or_city
),
 pivot as (
SELECT order_date AS "Date", 'APT' AS "Geo",category,channel_name,APT AS metric FROM base
    UNION ALL SELECT order_date, 'Maha',category,channel_name, Maha FROM base
    UNION ALL SELECT order_date, 'Karnataka',category,channel_name,Karnataka FROM base
    UNION ALL SELECT order_date, 'Delhi_UP_H',category,channel_name, Delhi_UP_H FROM base
    UNION ALL SELECT order_date, 'Tamil_Nadu',category,channel_name,Tamil_Nadu FROM base
    UNION ALL SELECT order_date, 'Gujarat',category,channel_name,Gujarat FROM base
    UNION ALL select order_date, 'West_Bengal',category,channel_name,West_Bengal FROM base
    UNION ALL SELECT order_date, 'PB_HP_JK',category,channel_name,PB_HP_JK FROM base
    UNION ALL SELECT order_date, 'Rajasthan',category,channel_name,Rajasthan FROM base
    UNION ALL SELECT order_date, 'Kerala',category,channel_name,Kerala FROM base
    UNION ALL SELECT order_date, 'MP',category,channel_name, MP FROM base
    UNION ALL SELECT order_date, 'Odisha',category,channel_name,Odisha FROM base
    UNION ALL SELECT order_date, 'NE',category,channel_name,NE FROM base
    UNION ALL SELECT order_date, 'BiharJ',category,channel_name,BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",
  channel_name,
   case 
  	when category ='Dining'  then 'Dining'
  	when category ='Kitchen' then 'Kitchen'
  	when category='Decor' then 'Decor'
  	else 'others'
  end as product_category,
  	metric
  	from pivot
  	)
  	select 
  	"Date",
  	"Geo",


--channelwise
COALESCE(SUM(CASE when channel_name = 'BLINKIT' THEN metric ELSE 0 END),0) AS "BLINKIT_Y_all",
COALESCE(SUM(CASE when channel_name = 'Swiggy' THEN metric ELSE 0 END),0) AS "SWIGGY_Y_all",

--channelwise product cut
COALESCE(SUM(CASE when channel_name = 'BLINKIT' and  product_category = 'Dining' THEN metric ELSE 0 END),0) AS "GRP16_BLKT_Dining",
COALESCE(SUM(CASE when channel_name = 'BLINKIT' and  product_category = 'Kitchen' THEN metric ELSE 0 END),0) AS "GRP16_BLKT_Kitchen",
COALESCE(SUM(CASE when channel_name = 'BLINKIT' and  product_category = 'Decor' THEN metric ELSE 0 END),0) AS "GRP16_BLKT_Decor",
COALESCE(SUM(CASE when channel_name = 'BLINKIT' and  product_category = 'others' THEN metric ELSE 0 END),0) AS "GRP16_BLKT_others",

COALESCE(SUM(CASE when channel_name = 'Swiggy' and  product_category = 'Dining' THEN metric ELSE 0 END),0) AS "GRP17_SWIGGY_Dining",
COALESCE(SUM(CASE when channel_name = 'Swiggy' and  product_category = 'Kitchen' THEN metric ELSE 0 END),0) AS "GRP17_SWIGGY_Kitchen",
COALESCE(SUM(CASE when channel_name = 'Swiggy' and  product_category = 'Decor' THEN metric ELSE 0 END),0) AS "GRP17_SWIGGY_Decor",
COALESCE(SUM(CASE when channel_name = 'Swiggy' and  product_category = 'others' THEN metric ELSE 0 END),0) AS "GRP17_SWIGGY_others"
 
  FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);




--other_ads (flipkart)
create table public.flipkart_ads_jan24_mar26 as (
with base as (
select 
campaign_date as "Date",
	CASE 
    WHEN campaign_name ILIKE '%dinning%' OR campaign_name ILIKE '%dining%' OR campaign_name ILIKE '%bowl%' OR campaign_name ILIKE '%cup%' OR campaign_name ILIKE '%tumbler%' OR campaign_name ILIKE '%glass%' THEN 'Dining'
    WHEN campaign_name ILIKE '%kitchen%' OR campaign_name ILIKE '%oil%' OR campaign_name ILIKE '%cookware%' OR campaign_name ILIKE '%board%' THEN 'Kitchen'
    ELSE 'Other_unmapped'
END AS product_category,
spend as metric
from nestasia_other_ads.nestasia_flipkart_ads_jan2026_mar2026
where campaign_date between '2024-01-01' and '2026-03-30' 
group by campaign_date,campaign_name,product_category,metric
)
select 
"Date",
coalesce(sum(case when product_category='Dining' then metric else 0 end),0) as "GRP18_MD_FKT_Dining_nogeo",
coalesce(sum(case when product_category='Kitchen' then metric else 0 end),0) as "GRP18_MD_FKT_Kitchen_nogeo",
coalesce(sum(case when product_category='Other_unmapped' then metric else 0 end),0) as "GRP18_MD_FKT_Other_unmapped_nogeo",
coalesce(sum(metric),0) as "FLIPKART_MD_SPENDS_ALL_nogeo"
from base
group by "Date"
order by "Date");




--other_ads (MYNTRA)
create table public.myntra_ads_jan24_mar26 as(
with base as (
select 
campaign_date as "Date",
CASE 
    WHEN campaign_name ILIKE '%glass%' OR campaign_name ILIKE '%bottle%' OR campaign_name ILIKE '%cup%' OR campaign_name ILIKE '%mug%' OR campaign_name ILIKE '%jar%' OR campaign_name ILIKE '%plate%' OR campaign_name ILIKE '%tumbler%' OR campaign_name ILIKE '%bowl%' OR campaign_name ILIKE '%lunchbox%' THEN 'Dining'
    WHEN campaign_name ILIKE '%bakeware%' OR campaign_name ILIKE '%kitchen%' THEN 'Kitchen'
    ELSE 'Other_unmapped'
END AS product_category,
spend as metric
from nestasia_other_ads.nestasia_myntra_ads_jan2026_mar2026 
where campaign_date between '2024-01-01' and '2026-03-30' 
group by campaign_date,campaign_name,product_category,metric
)
select 
"Date",
coalesce(sum(case when product_category='Dining' then metric else 0 end),0) as "GRP19_MYN_Dining_nogeo",
coalesce(sum(case when product_category='Kitchen' then metric else 0 end),0) as "GRP19_MYN_Kitchen_nogeo",
coalesce(sum(case when product_category='Other_unmapped' then metric else 0 end),0) as "GRP19_MYN_Other_unmapped_nogeo",
coalesce(sum(metric),0) as "MYNTRA_MD_SPENDS_ALL_nogeo"
from base 
group by "Date"
order by "Date");


--other_ads(MP)(instamart)
create table public.insta_mpads_jan24_mar26 as(
with base as (
select 
campaign_date,
campaign_name,
state,
    COALESCE(SUM(spend) FILTER (WHERE state in('Bangalore', 'Mysore', 'Mangaluru', 'Manipal', 'Tumakuru', 'Belgaum', 'Hubli', 'Shivamogga', 'Davanagere', 'Ramanagara', 'Bhatkal', 'Kalaburagi', 'Chamarajanagar', 'Chikkaballapur')), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Delhi', 'Gurgaon', 'Noida', 'Noida 1', 'Lucknow', 'Varanasi', 'Meerut', 'Kanpur', 'Gorakhpur', 'Allahabad', 'Aligarh', 'Bareilly', 'Agra', 'Moradabad', 'Mathura', 'Jhansi', 'Saharanpur', 'Unnao', 'Basti', 'Muzaffarnagar', 'Gajraula', 'Mirzapur', 'Chandausi', 'Modinagar', 'Budhwal', 'Dehradun', 'Roorkee', 'Rudrapur', 'Haldwani', 'Faridabad', 'Panipat', 'Rohtak', 'Ambala', 'Karnal', 'Sonipat', 'Kurukshetra', 'Bhiwani', 'Kaithal', 'Jind')), 0) AS Delhi_UP_H,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Chandigarh', 'Ludhiana', 'Patiala', 'Amritsar', 'Jalandhar', 'Bathinda', 'Kurali', 'Phagwara')), 0) AS PB_HP_JK,
    COALESCE(SUM(spend) FILTER (WHERE state in('Chennai', 'Coimbatore', 'Madurai', 'Vellore', 'Trichy', 'Salem', 'Tirupur', 'Thanjavur', 'Kanchipuram', 'Tirunelveli', 'Thoothukudi', 'Erode', 'Thiruvallur', 'Karur', 'Nagercoil', 'Karaikkudi', 'Mettupalayam', 'Hosur', 'Ambur', 'Neyveli', 'Kangeyam', 'Kumbakonam', 'Virudhachalam', 'Arakkonam', 'Pattukkottai', 'Cuddalore', 'Pondicherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Ahmedabad', 'Surat', 'Vadodara', 'Rajkot', 'Vapi', 'Anand', 'Ankleshwar', 'Halol', 'Nadiad', 'Daman')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Kolkata', 'Siliguri', 'Durgapur', 'Kanchrapara', 'Habra', 'Medinipur', 'Bagdogra', 'Suri', 'Jalpaiguri', 'Jhargram')), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Jaipur', 'Kota', 'Udaipur', 'Jodhpur', 'Ajmer', 'Bikaner', 'Sri Ganganagar', 'Bhiwadi', 'Hindaun', 'Pali', 'Sawai Madhopur', 'Churu')), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Kochi', 'Thiruvananthapuram', 'Thrissur', 'Kozhikode', 'Kollam', 'Kottayam', 'Thiruvalla', 'Palakkad', 'Alappuzha', 'Kannur', 'Kasaragod', 'Idukki')), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Bhubaneswar', 'Cuttack', 'Berhampur', 'Dhenkanal', 'Angul', 'Rourkela', 'Kendrapada')), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Mumbai', 'Pune', 'Nagpur', 'Nashik', 'Aurangabad', 'Kolhapur', 'Amravati', 'Latur', 'Nanded', 'Ahmednagar', 'Lonavla', 'Jalgaon', 'Solapur', 'Khopoli', 'Bhandara', 'Jalna', 'Central Goa')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Hyderabad', 'Vizag', 'Vijayawada', 'Guntur', 'Tirupati', 'Warangal', 'Kurnool', 'Khammam', 'Nellore', 'Karimnagar', 'Rajahmundry', 'Kakinada', 'Anantapur', 'Vizianagaram', 'Eluru', 'Ongole', 'Bhimavaram', 'Nizamabad', 'Jangaon', 'Kadapa', 'Mandapeta', 'Srikakulam', 'Nalgonda', 'Machilipatnam', 'Ramagundam', 'Kothagudem', 'Mahbubnagar', 'Gudivada')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Patna', 'Ranchi', 'Jamshedpur', 'Muzaffarpur', 'Bokaro', 'Gaya', 'Darbhanga', 'Kishanganj', 'Samastipur')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (where state in ('Bhopal', 'Indore', 'Raipur', 'Gwalior', 'Jabalpur', 'Bilaspur', 'Bhilai', 'Dewas', 'Jagdalpur', 'Seoni', 'Ratlam', 'Ujjain')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE state in ('Guwahati', 'Dibrugarh', 'Silchar', 'Shillong', 'Agartala', 'Dimapur', 'Tinsukia', 'Duliajan')), 0) AS NE
from nestasia_other_ads.nestasia_marketplace_ads_jan2026_mar2026
where campaign_date between '2024-01-01' and '2026-03-30' and channel_name='INSTAMART'
group by campaign_date,campaign_name,state
),
 pivot as (
SELECT campaign_date AS "Date", 'APT' AS "Geo",campaign_name, APT AS metric FROM base
    UNION ALL SELECT campaign_date, 'Maha',campaign_name, Maha FROM base
    UNION ALL SELECT campaign_date, 'Karnataka',campaign_name, Karnataka FROM base
    UNION ALL SELECT campaign_date, 'Delhi_UP_H',campaign_name, Delhi_UP_H FROM base
    UNION ALL SELECT campaign_date, 'Tamil_Nadu',campaign_name, Tamil_Nadu FROM base
    UNION ALL select campaign_date, 'Gujarat',campaign_name,Gujarat FROM base
    UNION ALL SELECT campaign_date, 'West_Bengal',campaign_name, West_Bengal FROM base
    UNION ALL SELECT campaign_date, 'PB_HP_JK',campaign_name, PB_HP_JK FROM base
    UNION ALL SELECT campaign_date, 'Rajasthan',campaign_name, Rajasthan FROM base
    UNION ALL SELECT campaign_date, 'Kerala',campaign_name, Kerala FROM base
    UNION ALL SELECT campaign_date, 'MP',campaign_name, MP FROM base
    UNION ALL SELECT campaign_date, 'Odisha',campaign_name, Odisha FROM base
    UNION ALL SELECT campaign_date, 'NE',campaign_name, NE FROM base
    UNION ALL SELECT campaign_date, 'BiharJ',campaign_name, BiharJ FROM base
  ),
  categorised as (
  select
  "Date",
  "Geo",
  campaign_name,
  CASE
    WHEN campaign_name ILIKE '%glass%'     THEN 'dining'
    WHEN campaign_name ILIKE '%jar%'       THEN 'dining'
    WHEN campaign_name ILIKE '%bowl%'      THEN 'dining'
    WHEN campaign_name ILIKE '%platter%'   THEN 'dining'
    WHEN campaign_name ILIKE '%stanley%'   THEN 'dining'
    WHEN campaign_name ILIKE '%cup%'       THEN 'dining'
    WHEN campaign_name ILIKE '%plate%'     THEN 'dining'
    WHEN campaign_name ILIKE '%dinner%'    THEN 'dining'
    WHEN campaign_name ILIKE '%bottle%'    THEN 'dining'

    WHEN campaign_name ILIKE '%lunch%'     THEN 'kitchen'
    WHEN campaign_name ILIKE '%oil%'       THEN 'kitchen'
    WHEN campaign_name ILIKE '%casserole%' THEN 'kitchen'
    WHEN campaign_name ILIKE '%cookware%'  THEN 'kitchen'
    WHEN campaign_name ILIKE '%kitchen%'   THEN 'kitchen'
    WHEN campaign_name ILIKE '%tiffin%'    THEN 'kitchen'

    WHEN campaign_name ILIKE '%bath%'      THEN 'bath'

    ELSE 'other_unmapped'
END as product_category,
  	metric
  	from pivot)
  	select
  	"Date",
  	"Geo",
--product_level
  	COALESCE(SUM(CASE WHEN product_category = 'dining' THEN metric ELSE 0 END), 0) AS "GRP20_MP_INST_PRODUCT_Dinning",
	COALESCE(SUM(CASE WHEN product_category = 'kitchen' THEN metric ELSE 0 END), 0) AS "GRP20_MP_INST_PRODUCT_Kitchen",
	COALESCE(SUM(CASE WHEN product_category = 'bath' THEN metric ELSE 0 END), 0) AS "GRP20_MP_INST_PRODUCT_Bath",
	COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP20_MP_INST_PRODUCT_Others",
	COALESCE(SUM(metric), 0) AS "INSTAMART_MD_SPENDS_ALL" 
  FROM categorised
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);
  

--mp_ads(amzon)
create table public.amazon_mpads_jan24_mar26 as (
with base as (
select 
campaign_date as "Date",
CASE 
    WHEN campaign_name ILIKE '%glass%'     THEN 'dining'
    WHEN campaign_name ILIKE '%jar%'       THEN 'dining'
    WHEN campaign_name ILIKE '%bowl%'      THEN 'dining'
    WHEN campaign_name ILIKE '%platter%'   THEN 'dining'
    WHEN campaign_name ILIKE '%stanley%'   THEN 'dining'
    WHEN campaign_name ILIKE '%cup%'       THEN 'dining'
    WHEN campaign_name ILIKE '%plate%'     THEN 'dining'
    WHEN campaign_name ILIKE '%dinner%'    THEN 'dining'
    WHEN campaign_name ILIKE '%bottle%'    THEN 'dining'

    WHEN campaign_name ILIKE '%lunch%'     THEN 'kitchen'
    WHEN campaign_name ILIKE '%oil%'       THEN 'kitchen'
    WHEN campaign_name ILIKE '%casserole%' THEN 'kitchen'
    WHEN campaign_name ILIKE '%cookware%'  THEN 'kitchen'
    WHEN campaign_name ILIKE '%kitchen%'   THEN 'kitchen'
    WHEN campaign_name ILIKE '%tiffin%'    THEN 'kitchen'

    WHEN campaign_name ILIKE '%bath%'      THEN 'bath'

    ELSE 'other_unmapped'
END as product_category,
spend as metric
from nestasia_other_ads.nestasia_marketplace_ads_jan2026_mar2026
where campaign_date between '2024-01-01' and '2026-03-30' and channel_name ='AMAZON'
group by campaign_date,campaign_name,metric
)
select 
"Date",
--productwise
COALESCE(SUM(CASE WHEN product_category = 'dining' THEN metric ELSE 0 END), 0) AS "GRP21_MP_AMZ_PRD_Dinning_national",
COALESCE(SUM(CASE WHEN product_category = 'kitchen' THEN metric ELSE 0 END), 0) AS "GRP21_MP_AMZ_PRD_Kitchen_national",
COALESCE(SUM(CASE WHEN product_category = 'bath' THEN metric ELSE 0 END), 0) AS "GRP21_MP_AMZ_PRD_Bath_national",
COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP21_MP_AMZ_PRD_Others_national",
	
coalesce(SUM(metric),0) as "AMAZON_MD_SPENDS_ALL_national"
from base
group by "Date"
order by "Date");


--mp_ads(blinkit)
create table public.blinkit_mpads_jan24_mar26 as(
with base as (
select 
campaign_date as "Date",
CASE 
    WHEN campaign_name ILIKE '%glass%'     THEN 'dining'
    WHEN campaign_name ILIKE '%jar%'       THEN 'dining'
    WHEN campaign_name ILIKE '%bowl%'      THEN 'dining'
    WHEN campaign_name ILIKE '%platter%'   THEN 'dining'
    WHEN campaign_name ILIKE '%stanley%'   THEN 'dining'
    WHEN campaign_name ILIKE '%cup%'       THEN 'dining'
    WHEN campaign_name ILIKE '%plate%'     THEN 'dining'
    WHEN campaign_name ILIKE '%dinner%'    THEN 'dining'
    WHEN campaign_name ILIKE '%bottle%'    THEN 'dining'

    WHEN campaign_name ILIKE '%lunch%'     THEN 'kitchen'
    WHEN campaign_name ILIKE '%oil%'       THEN 'kitchen'
    WHEN campaign_name ILIKE '%casserole%' THEN 'kitchen'
    WHEN campaign_name ILIKE '%cookware%'  THEN 'kitchen'
    WHEN campaign_name ILIKE '%kitchen%'   THEN 'kitchen'
    WHEN campaign_name ILIKE '%tiffin%'    THEN 'kitchen'

    WHEN campaign_name ILIKE '%bath%'      THEN 'bath'

    ELSE 'other_unmapped'
END as product_category,
spend as metric
from nestasia_other_ads.nestasia_marketplace_ads_jan2026_mar2026
where campaign_date between '2024-01-01' and '2026-03-30' and channel_name ='BLINKIT'
group by campaign_date,campaign_name,metric
)
select 
"Date",
--productwise
COALESCE(SUM(CASE WHEN product_category = 'dining' THEN metric ELSE 0 END), 0) AS "GRP22_MP_BLKT_PRD_Dinning_national",
COALESCE(SUM(CASE WHEN product_category = 'kitchen' THEN metric ELSE 0 END), 0) AS "GRP22_MP_BLKT_PRD_Kitchen_national",
COALESCE(SUM(CASE WHEN product_category = 'bath' THEN metric ELSE 0 END), 0) AS "GRP22_MP_BLKT_PRD_Bath_national",
COALESCE(SUM(CASE WHEN product_category = 'other_unmapped' THEN metric ELSE 0 END), 0) AS "GRP22_MP_BLKT_PRD_other_unmapped_national",
	
coalesce(SUM(metric),0) as "BLINKIT_MD_SPENDS_ALL_national"
from base
group by "Date"
order by "Date");

--d2c discounts
create table public.d2c_discounts_jan24_mar26 as (
  WITH base AS (
    SELECT 
      order_date::date as order_date,category,new_or_returning_customer,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM nestasia_orders.nestasia_d2c_orders_jan2024_mar2026 ndcojm  
    WHERE order_date between '2024-01-01' and '2026-03-30'  and cancelled ='False' and return ='False' and gross_sales != 0 
    GROUP BY order_date::date,category,new_or_returning_customer
  )
  ,unpivoted AS (
     select order_date AS "Date",  'APT' AS "Geo",category,new_or_returning_customer,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category,new_or_returning_customer, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category,new_or_returning_customer, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category,new_or_returning_customer, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category,new_or_returning_customer, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category,new_or_returning_customer, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category,new_or_returning_customer, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category,new_or_returning_customer, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category,new_or_returning_customer, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category,new_or_returning_customer, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category,new_or_returning_customer, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category,new_or_returning_customer, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category,new_or_returning_customer, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category,new_or_returning_customer, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
 categorized as(
 select 
 "Date",
 "Geo",
  case 
  	when category ='Dining' then 'Dining'
  	when category ='Kitchen' then 'Kitchen'
  	when category='Decor' then 'Decor'
  	else 'other_unmapped'
  end as product_category,
  new_or_returning_customer,
  mrp_metric,
  discount_metric
  from unpivoted
  )
  select 
  "Date",
  "Geo",
  
--  prod
COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'Dining') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'Dining'),0),0) AS "grp23_D2C_NMD_Dining_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'Kitchen') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'Kitchen'),0),0) AS "grp23_D2C_NMD_Kitchen_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'Decor') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'Decor'),0),0) AS "grp23_D2C_NMD_Decor_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'other_unmapped') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'other_unmapped'),0),0) AS "grp23_D2C_NMD_other_DISCOUNT_PCT",


--new/repeat
COALESCE(SUM(discount_metric) FILTER (WHERE new_or_returning_customer = 'New') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE new_or_returning_customer = 'New'),0),0) AS "grp24_D2C_NMD_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE new_or_returning_customer = 'Returning') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE new_or_returning_customer = 'Returning'),0),0) AS "grp24_D2C_NMD_REPEAT_DISCOUNT_PCT",

--prod new/repeat
COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Dining' AND new_or_returning_customer='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Dining' AND new_or_returning_customer='New'),0),0) AS "grp25_D2C_NMD_Dining_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Dining' AND new_or_returning_customer='Returning')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Dining' AND new_or_returning_customer='Returning'),0),0) AS "grp25_D2C_NMD_Dining_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Kitchen' AND new_or_returning_customer='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Kitchen' AND new_or_returning_customer='New'),0),0) AS "grp25_D2C_NMD_Kitchen_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Kitchen' AND new_or_returning_customer='Returning')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Kitchen' AND new_or_returning_customer='Returning'),0),0) AS "grp25_D2C_NMD_Kitchen_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Decor' AND new_or_returning_customer='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Decor' AND new_or_returning_customer='New'),0),0) AS "grp25_D2C_NMD_Decor_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Decor' AND new_or_returning_customer='Returning')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Decor' AND new_or_returning_customer='Returning'),0),0) AS "grp25_D2C_NMD_Decor_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='other_unmapped' AND new_or_returning_customer='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='other_unmapped' AND new_or_returning_customer='New'),0),0) AS "grp25_D2C_NMD_other_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='other_unmapped' AND new_or_returning_customer='Returning')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='other_unmapped' AND new_or_returning_customer='Returning'),0),0) AS "grp25_D2C_NMD_other_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) * 100.0 / NULLIF(SUM(mrp_metric),0),0) AS "D2C_NMD_ALL_DISCOUNT_PCT"

  FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);


--OFFLINE DISCOUNT
create table public.offline_discounts_jan24_mar26 as (
WITH base AS (
    SELECT 
      order_date::date as order_date,category,new_repeat,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu & Kashmir','Jammu & Kashmir')), 0) AS PB_HP_JK_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_discount,
      COALESCE(SUM(discounts) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_discount,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Karnataka'), 0) AS Karnataka_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Delhi','Uttarakhand', 'Uttar Pradesh','Haryana')), 0) AS Delhi_UP_H_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Gujarat', 'Dadra and Nagar Haveli')), 0) AS Gujarat_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'West Bengal'), 0) AS West_Bengal_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Rajasthan'), 0) AS Rajasthan_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Kerala'), 0) AS Kerala_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state = 'Odisha'), 0) AS Odisha_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Himachal Pradesh','Chandigarh', 'Punjab','Jammu and Kashmir')), 0) AS PB_HP_JK_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Goa', 'Maharashtra')), 0) AS Maha_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Telangana', 'Andhra Pradesh')), 0) AS APT_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Bihar', 'Jharkhand')), 0) AS BiharJ_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP_mrp,
      COALESCE(SUM(total_mrp) FILTER (WHERE state IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE_mrp
     FROM nestasia_orders.nestasia_offline_stores_orders_jan2025_mar2026 nosojm 
    WHERE order_date between '2024-01-01' and '2026-03-30'  and cancelled ='False' and return ='False' and gross_sales != 0 
    GROUP BY order_date::date,category,new_repeat
  )
  ,unpivoted AS (
     select order_date AS "Date",  'APT' AS "Geo",category,new_repeat,  APT_discount AS discount_metric,  APT_mrp AS mrp_metric FROM base
      UNION ALL
      SELECT order_date, 'Maha',        category,new_repeat, Maha_discount,        Maha_mrp        FROM base
      UNION ALL
      SELECT order_date, 'Karnataka',   category,new_repeat, Karnataka_discount,   Karnataka_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Delhi_UP_H',  category,new_repeat, Delhi_UP_H_discount,  Delhi_UP_H_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Tamil_Nadu',  category,new_repeat, Tamil_Nadu_discount,  Tamil_Nadu_mrp  FROM base
      UNION ALL
      SELECT order_date, 'Gujarat',     category,new_repeat, Gujarat_discount,     Gujarat_mrp     FROM base
      UNION ALL
      SELECT order_date, 'West_Bengal', category,new_repeat, West_Bengal_discount, West_Bengal_mrp FROM base
      UNION ALL
      SELECT order_date, 'Rajasthan',  category,new_repeat, Rajasthan_discount,   Rajasthan_mrp   FROM base
      UNION ALL
      SELECT order_date, 'Kerala',     category,new_repeat, Kerala_discount,      Kerala_mrp      FROM base
      UNION ALL
      SELECT order_date, 'MP',         category,new_repeat, MP_discount,          MP_mrp          FROM base
      UNION ALL
      SELECT order_date, 'Odisha',     category,new_repeat, Odisha_discount,      Odisha_mrp      FROM base
      UNION ALL
      SELECT order_date, 'PB_HP_JK',   category,new_repeat, PB_HP_JK_discount,    PB_HP_JK_mrp    FROM base
      UNION ALL
      SELECT order_date, 'NE',         category,new_repeat, NE_discount,          NE_mrp          FROM base
      UNION ALL
      SELECT order_date, 'BiharJ',     category,new_repeat, BiharJ_discount,      BiharJ_mrp      FROM base
 ),
 categorized as(
 select 
 "Date",
 "Geo",
  case 
  	when category ='Dining' then 'Dining'
  	when category ='Kitchen' then 'Kitchen'
  	when category='Decor' then 'Decor'
  	else 'other_unmapped'
  end as product_category,
  new_repeat,
  mrp_metric,
  discount_metric
  from unpivoted
  )
  select 
  "Date",
  "Geo",
  
-- prod
COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'Dining') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'Dining'),0),0) AS "grp26_OFFLINE_NMD_Dining_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'Kitchen') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'Kitchen'),0),0) AS "grp26_OFFLINE_NMD_Kitchen_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'Decor') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'Decor'),0),0) AS "grp26_OFFLINE_NMD_Decor_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category = 'other_unmapped') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category = 'other_unmapped'),0),0) AS "grp26_OFFLINE_NMD_other_DISCOUNT_PCT",


--new/repeat
COALESCE(SUM(discount_metric) FILTER (WHERE new_repeat = 'New') * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE new_repeat = 'New'),0),0) AS "grp27_OFFLINE_NMD_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE new_repeat in('Repeat','Returning')) * 100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE new_repeat in ('Repeat','Returning')),0),0) AS "grp27_OFFLINE_NMD_REPEAT_DISCOUNT_PCT",

--prod new/repeat
COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Dining' AND new_repeat='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Dining' AND new_repeat='New'),0),0) AS "grp28_OFFLINE_NMD_Dining_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Dining' AND new_repeat in ('Repeat','Returning'))*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Dining' AND new_repeat in ('Repeat','Returning')),0),0) AS "grp28_OFFLINE_NMD_Dining_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Kitchen' AND new_repeat='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Kitchen' AND new_repeat='New'),0),0) AS "grp28_OFFLINE_NMD_Kitchen_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Kitchen' AND new_repeat in ('Repeat','Returning'))*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Kitchen' AND new_repeat in ('Repeat','Returning')),0),0) AS "grp28_OFFLINE_NMD_Kitchen_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Decor' AND new_repeat='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Decor' AND new_repeat='New'),0),0) AS "grp28_OFFLINE_NMD_Decor_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='Decor' AND new_repeat in ('Repeat','Returning'))*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='Decor' AND new_repeat in ('Repeat','Returning')),0),0) AS "grp28_OFFLINE_NMD_Decor_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='other_unmapped' AND new_repeat='New')*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='other_unmapped' AND new_repeat='New'),0),0) AS "grp28_OFFLINE_NMD_other_NEW_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) FILTER (WHERE product_category='other_unmapped' AND new_repeat in ('Repeat','Returning'))*100.0 /
NULLIF(SUM(mrp_metric) FILTER (WHERE product_category='other_unmapped' AND new_repeat in ('Repeat','Returning')),0),0) AS "grp28_OFFLINE_NMD_other_REPEAT_DISCOUNT_PCT",

COALESCE(SUM(discount_metric) * 100.0 / NULLIF(SUM(mrp_metric),0),0) AS "OFFLINE_NMD_ALL_DISCOUNT_PCT"
FROM categorized
  GROUP BY "Date", "Geo"
  ORDER BY "Date", "Geo"
);
