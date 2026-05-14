--Update table using this mapping


-- check the split for hyd-chen in the orders, this refresh it was 60-40 for hyd-chen
with base as(select *,
case
	when campaign_name ilike '%DEL NCR%' or campaign_name ilike '%Delhi-NCR%' then 'delhi'
	when campaign_name ilike '%BLR%' or campaign_name ilike '%Bangalore%' then 'bangalore'
	when campaign_name ilike '%KTK%' then 'kolkata'
	when campaign_name like '%UP%' then 'uttar pradesh'
	when campaign_name ilike '%mum%' and campaign_name ilike '%pune%' then 'mum-pune'
	when (campaign_name ilike '%Mumbai%' or campaign_name ilike '%mum%') and campaign_name not ilike '%pune%' then 'mumbai'
	when campaign_name ilike '%pune%' then 'pune'
	when campaign_name ilike '%AP & TS%' then 'andhra pradesh'
	when campaign_name ilike '%punjab%' then 'punjab'
	when campaign_name ilike '%hyd%' and campaign_name ilike '%chen%' then 'hyd-chen'
	when campaign_name ilike '%hyd%' then 'hyderabad'
	when campaign_name ilike '%chen%' or campaign_name like '%TN%' then 'chennai'
	else 'unmapped'
end as geo
from mtr_blinkit_ads_product_listing_7jan2025_march2026)
select geo,sum(estimated_budget_consumed) as spend from base
group by geo
order by geo


with base as(select *,
case
	when campaign_name ilike '%NCR%' then 'delhi'
	when (campaign_name ilike '%KAR%' or campaign_name ilike '%beng%' or campaign_name ilike '%mys%' or campaign_name ilike '%BLR%') and campaign_name not ilike '%mysore_pak%' then 'bangalore'
	when campaign_name like '%AP%' and campaign_name not ilike '%Apr%' then 'andhra pradesh'
	when campaign_name ilike '%hyd%' then 'hyderabad'
	when campaign_name ilike '%chen%' then 'chennai'
	else 'umapped'
end as geo
from mtr_swiggy_monthly_ads_april2025_april2026)
select geo,campaign_name,sum(total_budget_burnt) as spend from base
group by geo,campaign_name
order by geo 