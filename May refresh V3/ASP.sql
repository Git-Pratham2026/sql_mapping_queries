with base as(select 'Amazon' as channel,category as bgr, sum(units_served) as qty, sum(gms_served) as gross_sales
from mtr_orders.mtr_amazon_orders_monthwise_jan2023_mar2026 maomjm 
where order_date between '2023-01-01' and '2024-12-31'
group by category
union all 
select 'Amazon' as channel, category as bgr, sum(units_ordered) as qty, sum(gms_ordered) as gross_Sales
from mtr_orders.mtr_amazon_orders_daywise_jan2025_oct2025
where order_date between '2025-01-01' and '2025-10-31'
group by category
union all
select 'Amazon' as channel, category as bgr, sum(total_units_ordered) as qty, sum(total_gms_ordered) as gross_sales
from mtr_orders.mtr_amazon_orders_monthwise_nov2025  
group by category
union all
select 'Amazon' as channel, category as bgr, sum(units_served) as qty, sum(gms_served) as gross_sales
from mtr_orders.mtr_amazon_orders_monthwise_jan2023_mar2026 maomjm 
where order_date between '2026-01-01' and '2026-12-31'
group by category
union ALL
select 'Bigbasket' as channel, category as bgr, sum(total_quantity) as qty, sum(gsv) as gross_sales
FROM mtr_orders.mtr_bigbasket_orders_monthwise_jan2023_march2026 
WHERE order_Date BETWEEN '2024-01-01' and '2026-02-28' 
group by category
union ALL
select 'Blinkit' as channel, bgr, sum(reported_offtake_qty) as qty, sum(reported_offtake_sp) as gross_sales
FROM mtr_orders.mtr_blinkit_orders_mar2025_mar2026 
WHERE order_Date BETWEEN '2024-01-01' and '2026-02-28' 
group by bgr
union ALL
select 'FKmin' as channel, category as bgr, sum(qty) as qty, sum(gsv) as gross_sales
FROM mtr_orders.mtr_fk_minutes_orders_monthwise_sept2024_mar2026 
WHERE order_Date BETWEEN '2024-01-01' and '2026-02-28' 
group by category
union ALL
select 'FKgrocery' as channel, category as bgr, sum(qty) as qty, sum(gsv) as gross_sales
FROM mtr_orders.mtr_flipkart_grocery_orders_monthwise_jan2023_feb2026 
WHERE order_Date BETWEEN '2024-01-01' and '2026-02-28' 
group by category
union ALL
select 'Instamart' as channel, bgr, sum(reported_offtake_qty) as qty, sum(reported_offtake_sp) as gross_sales
FROM mtr_orders.mtr_instamrt_orders_mar2025_mar2026 
WHERE order_Date BETWEEN '2024-01-01' and '2026-02-28' 
group by bgr
union ALL
select 'Zepto' as channel, bgr, sum(reported_offtake_qty) as qty, sum(reported_offtake_sp) as gross_sales
FROM mtr_orders.mtr_zepto_orders_mar2025_mar2026 
WHERE order_Date BETWEEN '2024-01-01' and '2026-02-28' 
group by bgr),
categorized as(select *,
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
        END AS bgr_map
from base)
select channel,bgr_map,sum(gross_sales)/sum(qty) 
from categorized
group by channel,bgr_map
order by channel