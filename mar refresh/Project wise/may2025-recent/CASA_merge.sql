create table public.day_level as (WITH step1 as (
    SELECT
        COALESCE(t1."Date", t2."Date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_fb" as t1
    FULL OUTER JOIN "ds_project_google" as t2
        ON t1."Date" = t2."Date"and t1."Project" = t2."Project"
),
step2 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads" as t1
    FULL OUTER JOIN step1 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step3 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."active_unique_leads",
        t1."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_active_inactive" as t1
    FULL OUTER JOIN step2 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),

step4 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."casa_new_active_unique_leads",
        t1."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_active_inactive_casa_new" as t1
    FULL OUTER JOIN step3 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step5 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."casa_repeat_active_unique_leads",
        t1."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_active_inactive_casa_repeat" as t1
    FULL OUTER JOIN step4 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step6 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."new_active_unique_leads",
        t1."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_active_inactive_tl_new" as t1
    FULL OUTER JOIN step5 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step7 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."repeat_active_unique_leads",
        t1."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_active_inactive_tl_repeat" as t1
    FULL OUTER JOIN step6 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step8 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_casa_new" as t1
    FULL OUTER JOIN step7 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step9 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_casa_repeat" as t1
    FULL OUTER JOIN step8 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step10 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_tl_new" as t1
    FULL OUTER JOIN step9 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step11 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_leads_tl_repeat" as t1
    FULL OUTER JOIN step10 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step12 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_site_visit_leads" as t1
    FULL OUTER JOIN step11 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step13 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_site_visit_leads_casa_new" as t1
    FULL OUTER JOIN step12 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step14 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_site_visit_leads_casa_repeat" as t1
    FULL OUTER JOIN step13 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step15 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_site_visit_leads_tl_new" as t1
    FULL OUTER JOIN step14 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step16 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unique_site_visit_leads_tl_repeat" as t1
    FULL OUTER JOIN step15 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step17 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_print_ads" as t1
    FULL OUTER JOIN step16 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step18 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."radio_spends",

        t2."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_radio_ads" as t1
    FULL OUTER JOIN step17 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step19 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."tv_spends",

        t2."radio_spends",

        t2."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_tv_ads" as t1
    FULL OUTER JOIN step18 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step20 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."ott_spends",

        t2."tv_spends",

        t2."radio_spends",

        t2."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_ott_ads" as t1
    FULL OUTER JOIN step19 as t2
        ON t1."Date" = t2."date"and t1."Project" = t2."Project"
),
step21 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        coalesce(t1."Project",t2."Project") as "Project",
        t1."unkown_spends",

        t2."ott_spends",

        t2."tv_spends",

        t2."radio_spends",

        t2."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_unkown_ads" as t1
    FULL OUTER JOIN step20 as t2
        ON t1."Date" = t2."date" and t1."Project" = t2."Project"
),
step22 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        t2."Project",

        t1."print_ads_brand",
        t1."radio_ads_brand",
        t1."tv_ads_brand",
        t1."ott_ads_brand",
        t1."unkown_ads_brand",

        t2."unkown_spends",

        t2."ott_spends",

        t2."tv_spends",

        t2."radio_spends",

        t2."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_project_media_brand_ads" as t1
    FULL OUTER JOIN step21 as t2
        ON t1."Date" = t2."date"
),
step23 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        COALESCE(t1."Project", t2."Project") as "Project",

        t1."online_spends",
        t2."print_ads_brand",
        t2."radio_ads_brand",
        t2."tv_ads_brand",
        t2."ott_ads_brand",
        t2."unkown_ads_brand",

        t2."unkown_spends",

        t2."ott_spends",

        t2."tv_spends",

        t2."radio_spends",

        t2."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all"
    FROM "ds_online_ads" as t1
    FULL OUTER JOIN step22 as t2
        ON t1."Date" = t2."date" and t1."Project" = t2."Project"
),
step24 as (
    SELECT
        COALESCE(t1."Date", t2."date") as date,
        COALESCE(t2."Project", t1."Project") as "Project",

        t2."online_spends",
        t2."print_ads_brand",
        t2."radio_ads_brand",
        t2."tv_ads_brand",
        t2."ott_ads_brand",
        t2."unkown_ads_brand",

        t2."unkown_spends",

        t2."ott_spends",

        t2."tv_spends",

        t2."radio_spends",

        t2."print_spends",

        t2."unique_site_visit_leads_tl_repeat",
        
        t2."unique_site_visit_leads_tl_new",
        
        t2."unique_site_visit_leads_casa_repeat",
        
        t2."unique_site_visit_leads_casa_new",
        
        t2."unique_site_visit_leads",
        
        t2."unique_leads_tl_repeat",
        
        t2."unique_leads_tl_new",
        
        t2."unique_leads_casa_repeat",
        
        t2."unique_leads_casa_new",
        
        t2."repeat_active_unique_leads",
        t2."repeat_inactive_unique_leads",
        
        t2."new_active_unique_leads",
        t2."new_inactive_unique_leads",
        
        t2."casa_repeat_active_unique_leads",
        t2."casa_repeat_inactive_unique_leads",
        
        t2."casa_new_active_unique_leads",
        t2."casa_new_inactive_unique_leads",
        
        t2."active_unique_leads",
        t2."inactive_unique_leads",
        
        t2."unique_leads",
        
        t2."meta_all",
        
        t2."google_search",
        t2."google_video",
        t2."google_perf_max",
        t2."google_demand_gen",
        t2."google_display",
        t2."google_smart",
        t2."google_all",

        t1."unique_referral_leads",
        t3."unique_referral_leads_tl_new",
        t4."unique_referral_leads_tl_repeat",
        t5."unique_referral_leads_casa_new",
        t6."unique_referral_leads_casa_repeat"
    FROM step23 as t2
    FULL OUTER JOIN DS_project_unique_referral_leads as t1
        ON t2."date" = t1."Date" and t2."Project" = t1."Project"
    FULL OUTER JOIN DS_project_unique_referral_leads_TL_new as t3
        ON t2."date" = t3."Date" and t2."Project" = t3."Project"
    FULL OUTER JOIN DS_project_unique_referral_leads_TL_repeat as t4
        ON t2."date" = t4."Date" and t2."Project" = t4."Project"
    FULL OUTER JOIN DS_project_unique_referral_leads_CASA_new as t5
        ON t2."date" = t5."Date" and t2."Project" = t5."Project"
    FULL OUTER JOIN DS_project_unique_referral_leads_CASA_repeat as t6
        ON t2."date" = t6."Date" and t2."Project" = t6."Project"
)


SELECT 
date,
(date_trunc('week', date - INTERVAL '1 days') + INTERVAL '1 days')::date as week_date,
"Project",
meta_all                                  AS "gr1_META_MD_META_ALL",

    Google_Search                             AS "grp2_GOGLE_MD_SEARCH",
    Google_Video                              AS "grp2_GOGLE_MD_VIDEO",
    Google_Perf_Max                           AS "grp2_GOGLE_MD_PMAX",
    Google_Demand_Gen                         AS "grp2_GOGLE_MD_DEMAND_GEN",
    Google_Display                            AS "grp2_GOGLE_MD_DISPLAY",
    Google_smart                              AS "grp2_GOGLE_MD_SMART",
    Google_all                                AS "grp2_GOGLE_MD_GOOGLE_ALL",

    print_spends                                AS "grp3_OTHER_SPENDS_MD_PRINT_ALL",
    radio_spends                                AS "grp4_OTHER_SPENDS_MD_RADIO_ALL",
    ott_spends                                AS "grp5_OTHER_SPENDS_MD_OTT_ALL",
    tv_spends                                AS "grp6_OTHER_SPENDS_MD_TV_ALL",
    online_spends                                AS "grp8_OTHER_SPENDS_MD_ONLINE_ALL",
    unkown_spends                                AS "grp7_OTHER_SPENDS_MD_UNKOWN_ALL",

    unique_leads                              AS "grp_LEADS_Y_UNIQUE_LEADS",
    unique_site_visit_leads                   AS "grp_LEADS_Y_UNIQUE_SITE_VISITS",
    active_unique_leads                       AS "grp_LEADS_Y_UNIQUE_ACTIVE_LEADS",
    inactive_unique_leads                     AS "grp_LEADS_Y_UNIQUE_INACTIVE_LEADS",
    unique_referral_leads                              AS "grp_LEADS_Y_UNIQUE_REFERRAL_LEADS",

    unique_leads_tl_new                       AS "grp_TL_NEW_LEADS_Y_UNIQUE_LEADS_NEW",
    unique_site_visit_leads_tl_new            AS "grp_TL_NEW_LEADS_Y_UNIQUE_SITE_VISITS_NEW",
    new_active_unique_leads                   AS "grp_TL_NEW_LEADS_Y_UNIQUE_ACTIVE_LEADS_NEW",
    new_inactive_unique_leads                 AS "grp_TL_NEW_LEADS_Y_UNIQUE_INACTIVE_LEADS_NEW",
    unique_referral_leads_tl_new                       AS "grp_TL_NEW_LEADS_Y_UNIQUE_REFERRAL_LEADS_NEW",

    unique_leads_tl_REPEAT                       AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_LEADS_REPEAT",
    unique_site_visit_leads_tl_REPEAT            AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_SITE_VISITS_REPEAT",
    REPEAT_active_unique_leads                   AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_ACTIVE_LEADS_REPEAT",
    REPEAT_inactive_unique_leads                 AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_INACTIVE_LEADS_REPEAT",
    unique_referral_leads_tl_REPEAT                       AS "grp_TL_REPEAT_LEADS_Y_UNIQUE_REFERRAL_LEADS_REPEAT",

    unique_leads_CASA_new                        AS "grp_CASA_NEW_LEADS_Y_UNIQUE_LEADS_NEW",
    unique_site_visit_leads_CASA_new             AS "grp_CASA_NEW_LEADS_Y_UNIQUE_SITE_VISITS_NEW",
    casa_new_active_unique_leads                 AS "grp_CASA_NEW_LEADS_Y_UNIQUE_ACTIVE_LEADS_NEW",
    casa_new_inactive_unique_leads               AS "grp_CASA_NEW_LEADS_Y_UNIQUE_INACTIVE_LEADS_NEW",
    unique_referral_leads_CASA_new                        AS "grp_CASA_NEW_LEADS_Y_UNIQUE_REFERRAL_LEADS_NEW",

    unique_leads_CASA_repeat                     AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_LEADS_REPEAT",
    unique_site_visit_leads_CASA_repeat          AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_SITE_VISITS_REPEAT",
    casa_repeat_active_unique_leads              AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_ACTIVE_LEADS_REPEAT",  
    casa_repeat_inactive_unique_leads            AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_INACTIVE_LEADS_REPEAT",
    unique_referral_leads_CASA_repeat                     AS "grp_CASA_REPEAT_LEADS_Y_UNIQUE_REFERRAL_LEADS_REPEAT",

    print_ads_brand                                AS "grp3_OTHER_SPENDS_MD_PRINT_BRAND",
    radio_ads_brand                                AS "grp4_OTHER_SPENDS_MD_RADIO_BRAND",
    ott_ads_brand                                AS "grp5_OTHER_SPENDS_MD_OTT_BRAND",
    tv_ads_brand                                AS "grp6_OTHER_SPENDS_MD_TV_BRAND",
    unkown_ads_brand                                AS "grp7_OTHER_SPENDS_MD_UNKOWN_BRAND"
FROM step24
order by date,"Project")