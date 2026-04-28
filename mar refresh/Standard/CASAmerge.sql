create table day_level_data as (WITH step1 AS (
  SELECT 
    COALESCE(d1."Date", d2."Date") AS date,
    COALESCE(d1."Geo", d2."Geo") AS region,
    COALESCE(d1.meta_all, 0) AS meta_all,
    COALESCE(d2.Google_Search, 0) AS Google_Search,
    COALESCE(d2.Google_Video, 0) AS Google_Video,
    COALESCE(d2.Google_Perf_Max, 0) AS Google_Perf_Max,
    COALESCE(d2.Google_Demand_Gen, 0) AS Google_Demand_Gen,
    COALESCE(d2.Google_Display, 0) AS Google_Display,
    COALESCE(d2.Google_smart, 0) AS Google_smart,
    COALESCE(d2.Google_all, 0) AS Google_all
  FROM DS_fb d1
  FULL OUTER JOIN DS_gads d2 
    ON d1."Date" = d2."Date" AND d1."Geo" = d2."Geo"
),

step2 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    COALESCE(d2.unique_leads, 0) AS unique_leads
  FROM step1 d1
  FULL OUTER JOIN DS_unique_leads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step3 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    COALESCE(d2.enquired_project_unique_leads, 0) AS enquired_project_unique_leads
  FROM step2 d1
  FULL OUTER JOIN DS_unique_leads_project d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step4 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    COALESCE(d2.unique_project_site_visit_leads, 0) AS unique_project_site_visit_leads
  FROM step3 d1
  FULL OUTER JOIN DS_unique_project_site_visit_leads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step5 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    COALESCE(d2.unique_site_visit_leads, 0) AS unique_site_visit_leads
  FROM step4 d1
  FULL OUTER JOIN DS_unique_site_visit_leads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step6 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    COALESCE(d2.active_unique_leads, 0) AS active_unique_leads,
    COALESCE(d2.inactive_unique_leads, 0) AS inactive_unique_leads
  FROM step5 d1
  FULL OUTER JOIN DS_unique_leads_active_inactive d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step7 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    COALESCE(d2.unique_leads_tl_new, 0) AS unique_leads_tl_new
  FROM step6 d1
  FULL OUTER JOIN DS_unique_leads_TL_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step8 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    COALESCE(d2.tl_new_enquired_project_unique_leads, 0) AS tl_new_enquired_project_unique_leads
  FROM step7 d1
  FULL OUTER JOIN DS_unique_leads_project_tl_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step9 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    COALESCE(d2.unique_site_visit_leads_tl_new, 0) AS unique_site_visit_leads_tl_new
  FROM step8 d1
  FULL OUTER JOIN DS_unique_site_visit_leads_TL_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step10 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    COALESCE(d2.new_active_unique_leads, 0) AS new_active_unique_leads,
    COALESCE(d2.new_inactive_unique_leads, 0) AS new_inactive_unique_leads
  FROM step9 d1
  FULL OUTER JOIN DS_unique_leads_active_inactive_TL_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step11 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    COALESCE(d2.unique_leads_tl_repeat, 0) AS unique_leads_tl_repeat
  FROM step10 d1
  FULL OUTER JOIN DS_unique_leads_TL_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step12 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_leads_tl_repeat,
    COALESCE(d2.tl_repeat_enquired_project_unique_leads, 0) AS tl_repeat_enquired_project_unique_leads
  FROM step11 d1
  FULL OUTER JOIN DS_unique_leads_project_tl_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step13 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    COALESCE(d2.unique_site_visit_leads_tl_repeat, 0) AS unique_site_visit_leads_tl_repeat
  FROM step12 d1
  FULL OUTER JOIN DS_unique_site_visit_leads_TL_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step14 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    COALESCE(d2.repeat_active_unique_leads, 0) AS repeat_active_unique_leads,
    COALESCE(d2.repeat_inactive_unique_leads, 0) AS repeat_inactive_unique_leads
  FROM step13 d1
  FULL OUTER JOIN DS_unique_repeat_leads_active_inactive d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step15 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.meta_all,
    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,
    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,
    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    COALESCE(d2.unique_project_site_visit_leads_tl_new, 0) AS unique_project_site_visit_leads_tl_new
  FROM step14 d1
  FULL OUTER JOIN DS_unique_project_site_visit_leads_TL_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step16 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    COALESCE(d2.unique_project_site_visit_leads_tl_repeat, 0) AS unique_project_site_visit_leads_tl_repeat
  FROM step15 d1
  FULL OUTER JOIN DS_unique_project_site_visit_leads_TL_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step17 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    COALESCE(d2.unique_leads_CASA_new, 0) AS unique_leads_CASA_new
  FROM step16 d1
  FULL OUTER JOIN DS_unique_leads_CASA_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step18 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    COALESCE(d2.CASA_new_enquired_project_unique_leads, 0) AS CASA_new_enquired_project_unique_leads
  FROM step17 d1
  FULL OUTER JOIN DS_unique_leads_project_CASA_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),


step20 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    COALESCE(d2.unique_site_visit_leads_CASA_new, 0) AS unique_site_visit_leads_CASA_new

  FROM step18 d1
  FULL OUTER JOIN DS_unique_site_visit_leads_CASA_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step21 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    COALESCE(d2.unique_project_site_visit_leads_CASA_new, 0) AS unique_project_site_visit_leads_CASA_new

  FROM step20 d1
  FULL OUTER JOIN DS_unique_project_site_visit_leads_CASA_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step22 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    COALESCE(d2.casa_new_active_unique_leads, 0) AS casa_new_active_unique_leads,
    COALESCE(d2.casa_new_inactive_unique_leads, 0) AS casa_new_inactive_unique_leads
  FROM step21 d1
  FULL OUTER JOIN DS_unique_leads_active_inactive_CASA_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step23 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    COALESCE(d2.unique_leads_CASA_repeat, 0) AS unique_leads_CASA_repeat
  FROM step22 d1
  FULL OUTER JOIN DS_unique_leads_CASA_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step24 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    COALESCE(d2.CASA_repeat_enquired_project_unique_leads, 0) AS CASA_repeat_enquired_project_unique_leads

  FROM step23 d1
  FULL OUTER JOIN DS_unique_leads_project_CASA_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step25 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    COALESCE(d2.unique_site_visit_leads_CASA_repeat, 0) AS unique_site_visit_leads_CASA_repeat

  FROM step24 d1
  FULL OUTER JOIN DS_unique_site_visit_leads_CASA_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step26 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    COALESCE(d2.unique_project_site_visit_leads_CASA_repeat, 0) AS unique_project_site_visit_leads_CASA_repeat

  FROM step25 d1
  FULL OUTER JOIN DS_unique_project_site_visit_leads_CASA_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step27 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,
    COALESCE(d2.casa_repeat_active_unique_leads, 0) AS casa_repeat_active_unique_leads,
    COALESCE(d2.casa_repeat_inactive_unique_leads, 0) AS casa_repeat_inactive_unique_leads
  FROM step26 d1
  FULL OUTER JOIN DS_unique_repeat_leads_active_inactive_CASA d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step28 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    COALESCE(d2.print_spends, 0) AS print_spends
  FROM step27 d1
  FULL OUTER JOIN DS_print_ads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step29 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    COALESCE(d2.radio_spends, 0) AS radio_spends
  FROM step28 d1
  FULL OUTER JOIN DS_radio_ads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step30 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    COALESCE(d2.online_spends, 0) AS online_spends
  FROM step29 d1
  FULL OUTER JOIN DS_online_ads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step31 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    COALESCE(d2.ott_spends, 0) AS ott_spends
  FROM step30 d1
  FULL OUTER JOIN DS_ott_ads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step32 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    d1.ott_spends,

    COALESCE(d2.tv_spends, 0) AS tv_spends
  FROM step31 d1
  FULL OUTER JOIN DS_tv_ads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step33 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    d1.ott_spends,

    d1.tv_spends,

    COALESCE(d2.unkown_spends, 0) AS unkown_spends
  FROM step32 d1
  FULL OUTER JOIN DS_unkown_ads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step34 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    d1.ott_spends,

    d1.tv_spends,

    d1.unkown_spends,

    COALESCE(d2.unique_referral_leads, 0) AS unique_referral_leads
  FROM step33 d1
  FULL OUTER JOIN DS_unique_referral_leads d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step35 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    d1.ott_spends,

    d1.tv_spends,

    d1.unkown_spends,

    d1.unique_referral_leads,
    
    COALESCE(d2.unique_referral_leads_tl_new, 0) AS unique_referral_leads_tl_new
  FROM step34 d1
  FULL OUTER JOIN DS_unique_referral_leads_TL_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step36 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    d1.ott_spends,

    d1.tv_spends,

    d1.unkown_spends,

    d1.unique_referral_leads,

    d1.unique_referral_leads_tl_new,

    COALESCE(d2.unique_referral_leads_tl_repeat, 0) AS unique_referral_leads_tl_repeat
  FROM step35 d1
  FULL OUTER JOIN DS_unique_referral_leads_TL_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step37 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    d1.ott_spends,

    d1.tv_spends,

    d1.unkown_spends,

    d1.unique_referral_leads,

    d1.unique_referral_leads_tl_new,

    d1.unique_referral_leads_tl_repeat,

    COALESCE(d2.unique_referral_leads_CASA_new, 0) AS unique_referral_leads_CASA_new
  FROM step36 d1
  FULL OUTER JOIN DS_unique_referral_leads_CASA_new d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step38 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,

    d1.meta_all,

    d1.Google_Search,
    d1.Google_Video,
    d1.Google_Perf_Max,
    d1.Google_Demand_Gen,
    d1.Google_Display,
    d1.Google_smart,
    d1.Google_all,

    d1.unique_leads,
    d1.enquired_project_unique_leads,
    d1.unique_project_site_visit_leads,
    d1.unique_site_visit_leads,
    d1.active_unique_leads,
    d1.inactive_unique_leads,

    d1.unique_leads_tl_new,
    d1.tl_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_new,
    d1.new_active_unique_leads,
    d1.new_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_new,

    d1.unique_leads_tl_repeat,
    d1.tl_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_tl_repeat,
    d1.repeat_active_unique_leads,
    d1.repeat_inactive_unique_leads,
    d1.unique_project_site_visit_leads_tl_repeat,

    d1.unique_leads_CASA_new,
    d1.CASA_new_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_new,
    d1.unique_project_site_visit_leads_CASA_new,
    d1.casa_new_active_unique_leads,
    d1.casa_new_inactive_unique_leads,

    d1.unique_leads_CASA_repeat,
    d1.CASA_repeat_enquired_project_unique_leads,
    d1.unique_site_visit_leads_CASA_repeat,
    d1.unique_project_site_visit_leads_CASA_repeat,

    d1.casa_repeat_active_unique_leads,
    d1.casa_repeat_inactive_unique_leads,

    d1.print_spends,

    d1.radio_spends,

    d1.online_spends,

    d1.ott_spends,

    d1.tv_spends,

    d1.unkown_spends,

    d1.unique_referral_leads,

    d1.unique_referral_leads_tl_new,

    d1.unique_referral_leads_tl_repeat,

    d1.unique_referral_leads_CASA_new,

    COALESCE(d2.unique_referral_leads_CASA_repeat, 0) AS unique_referral_leads_CASA_repeat
  FROM step37 d1
  FULL OUTER JOIN DS_unique_referral_leads_CASA_repeat d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
)

SELECT 
	date,
  (date_trunc('week', date - INTERVAL '1 days') + INTERVAL '1 days')::date as week_date,
  region as geo,
    meta_all                                  AS "gr1_META_MD_META_ALL",

    Google_Search                             AS "grp2_GOGLE_MD_SEARCH",
    Google_Video                              AS "grp2_GOGLE_MD_VIDEO",
    Google_Perf_Max                           AS "grp2_GOGLE_MD_PMAX",
    Google_Demand_Gen                         AS "grp2_GOGLE_MD_DEMAND_GEN",
    Google_Display                            AS "grp2_GOGLE_MD_DISPLAY",
    Google_smart                              AS "grp2_GOGLE_MD_SMART",
    Google_all                                AS "grp2_GOGLE_MD_GOOGLE_ALL",

    -- print_spends                                AS "grp3_OTHER_SPENDS_MD_PRINT_ALL",
    -- radio_spends                                AS "grp4_OTHER_SPENDS_MD_RADIO_ALL",
    -- ott_spends                                AS "grp5_OTHER_SPENDS_MD_OTT_ALL",
    -- tv_spends                                AS "grp6_OTHER_SPENDS_MD_TV_ALL",
    -- unkown_spends                                AS "grp7_OTHER_SPENDS_MD_UNKOWN_ALL",
    -- online_spends                                AS "grp8_OTHER_SPENDS_MD_ONLINE_ALL",

    unique_leads                              AS "grp_LEADS_Y_UNIQUE_LEADS",
    enquired_project_unique_leads      	      AS "grp_LEADS_Y_UNIQUE_LEADS_BY_PROJECT",
    unique_site_visit_leads                   AS "grp_LEADS_Y_UNIQUE_SITE_VISITS",
    unique_project_site_visit_leads           AS "grp_LEADS_Y_UNIQUE_SITE_VISIT_LEADS_BY_PROJECT",
    active_unique_leads                       AS "grp_LEADS_Y_UNIQUE_ACTIVE_LEADS",
    inactive_unique_leads                     AS "grp_LEADS_Y_UNIQUE_INACTIVE_LEADS",
    unique_referral_leads                              AS "grp_LEADS_Y_UNIQUE_REFERRAL_LEADS",

    unique_leads_tl_new                       AS "grp_TL_NEW_LEADS_Y_UNIQUE_LEADS_NEW",
    tl_new_enquired_project_unique_leads      AS "grp_TL_NEW_LEADS_Y_UNIQUE_LEADS_BY_PROJECT_NEW",
    unique_site_visit_leads_tl_new            AS "grp_TL_NEW_LEADS_Y_UNIQUE_SITE_VISITS_NEW",
    unique_project_site_visit_leads_tl_new    AS "grp_TL_NEW_LEADS_Y_UNIQUE_SITE_VISITS_BY_PROJECT_NEW",
    new_active_unique_leads                   AS "grp_TL_NEW_LEADS_Y_UNIQUE_ACTIVE_LEADS_NEW",
    new_inactive_unique_leads                 AS "grp_TL_NEW_LEADS_Y_UNIQUE_INACTIVE_LEADS_NEW",
    unique_referral_leads_tl_new                       AS "grp_TL_NEW_LEADS_Y_UNIQUE_REFERRAL_LEADS_NEW",

    unique_leads_tl_REPEAT                       AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_LEADS_REPEAT",
    tl_REPEAT_enquired_project_unique_leads      AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_LEADS_BY_PROJECT_REPEAT",
    unique_site_visit_leads_tl_REPEAT            AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_SITE_VISITS_REPEAT",
    unique_project_site_visit_leads_tl_REPEAT    AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_SITE_VISITS_BY_PROJECT_REPEAT",
    REPEAT_active_unique_leads                   AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_ACTIVE_LEADS_REPEAT",
    REPEAT_inactive_unique_leads                 AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_INACTIVE_LEADS_REPEAT",
    unique_referral_leads_tl_REPEAT                       AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_REFERRAL_LEADS_REPEAT",

    unique_leads_CASA_new                        AS "grp_CASA_NEW_LEADS_Y_UNIQUE_LEADS_NEW",
    CASA_new_enquired_project_unique_leads       AS "grp_CASA_NEW_LEADS_Y_UNIQUE_LEADS_BY_PROJECT_NEW",
    unique_site_visit_leads_CASA_new             AS "grp_CASA_NEW_LEADS_Y_UNIQUE_SITE_VISITS_NEW",
    unique_project_site_visit_leads_CASA_new     AS "grp_CASA_NEW_LEADS_Y_UNIQUE_SITE_VISITS_NEW_BY_PROJECT",
    casa_new_active_unique_leads                 AS "grp_CASA_NEW_LEADS_Y_UNIQUE_ACTIVE_LEADS_NEW",
    casa_new_inactive_unique_leads               AS "grp_CASA_NEW_LEADS_Y_UNIQUE_INACTIVE_LEADS_NEW",
    unique_referral_leads_CASA_new                        AS "grp_CASA_NEW_LEADS_Y_UNIQUE_REFERRAL_LEADS_NEW",

    unique_leads_CASA_repeat                     AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_LEADS_REPEAT",
    CASA_repeat_enquired_project_unique_leads    AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_LEADS_BY_PROJECT_REPEAT",
    unique_site_visit_leads_CASA_repeat          AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_SITE_VISITS_REPEAT",
    unique_project_site_visit_leads_CASA_repeat  AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_SITE_VISITS_BY_PROJECT_REPEAT",
    casa_repeat_active_unique_leads              AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_ACTIVE_LEADS_REPEAT",  
    casa_repeat_inactive_unique_leads            AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_INACTIVE_LEADS_REPEAT",
    unique_referral_leads_CASA_repeat                     AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_REFERRAL_LEADS_REPEAT"

FROM step38
order by region,date);