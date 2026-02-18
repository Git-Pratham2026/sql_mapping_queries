update casagrand_fb_ads.casagrand_fb_cmp_attr_2024_2026
set project = 
CASE
    WHEN campaign_name ILIKE '%mercury%' THEN 'mercury'
    WHEN campaign_name ILIKE '%suncity%' THEN 'suncity'
    WHEN campaign_name ILIKE '%hola%' THEN 'holachennai'
    WHEN campaign_name ILIKE '%flagship%' THEN 'flagship'
    WHEN campaign_name ILIKE '%majestica%' THEN 'majestica'
    WHEN campaign_name ILIKE '%casablanca%' THEN 'casablanca'
    WHEN campaign_name ILIKE '%primrose%' THEN 'primrose'
    WHEN campaign_name ILIKE '%elysium%' THEN 'elysium'
    WHEN campaign_name ILIKE '%firstcity%' THEN 'firstcity'
    WHEN campaign_name ILIKE '%massimo%' THEN 'massimo'
    WHEN campaign_name ILIKE '%french%town%' THEN 'frenchtown'
    WHEN campaign_name ILIKE '%aria%' THEN 'aria'
    WHEN campaign_name ILIKE '%cloud%9%' THEN 'cloud9'
    WHEN campaign_name ILIKE '%evon%' THEN 'evon'
    WHEN campaign_name ILIKE '%selenia%' THEN 'selenia'
    WHEN campaign_name ILIKE '%flamingo%' THEN 'flamingo'
    WHEN campaign_name ILIKE '%madelyn%' THEN 'madelyn'
    WHEN campaign_name ILIKE '%amor%' THEN 'amor'
    WHEN campaign_name ILIKE '%estilo%' THEN 'estilo'
    WHEN campaign_name ILIKE '%viva%city%' THEN 'vivacity'
    WHEN campaign_name ILIKE '%laurels%' THEN 'laurels'
    WHEN campaign_name ILIKE '%linore%' THEN 'linore'
    WHEN campaign_name ILIKE '%cluster%chn%' THEN 'cluster_chn'
    WHEN campaign_name ILIKE '%Chennai Cluster%' THEN 'cluster_chn'
    WHEN campaign_name ILIKE '%Chennai_Cluster%' THEN 'cluster_chn'
    WHEN campaign_name ILIKE '%elinor%' THEN 'elinor'
    WHEN campaign_name ILIKE '%aspires%' THEN 'aspires'
	else 'other'
END
where campaign_date between '2024-05-14' and '2025-05-19';

update casagrand_fb_ads.casagrand_fb_cmp_attr_2024_2026
set project = 
CASE
    WHEN campaign_name ILIKE '%casamia%' THEN 'casamia'
    WHEN campaign_name ILIKE '%mercury%' THEN 'mercury'
    WHEN campaign_name ILIKE '%hola%' THEN 'holachennai'
    WHEN campaign_name ILIKE '%suncity%' THEN 'suncity_ph2'
    WHEN campaign_name ILIKE '%estancia%' THEN 'estancia'
    WHEN campaign_name ILIKE '%chn%cluster%' THEN 'chn_cluster'
    WHEN campaign_name ILIKE '%Chennai Cluster%' THEN 'chn_cluster'
    WHEN campaign_name ILIKE '%caladium%' THEN 'caladium'
    WHEN campaign_name ILIKE '%reva%' THEN 'reva'
    WHEN campaign_name ILIKE '%osaka%' THEN 'osaka'
    WHEN campaign_name ILIKE '%majestica%' THEN 'majestica'
    WHEN campaign_name ILIKE '%jarvis%' THEN 'jarvis'
    WHEN campaign_name ILIKE '%evon%' THEN 'evon'
    WHEN campaign_name ILIKE '%massimo%' THEN 'massimo'
    WHEN campaign_name ILIKE '%flagship%' THEN 'flagship'
    WHEN campaign_name ILIKE '%madelyn%' THEN 'madelyn'
    WHEN campaign_name ILIKE '%promenade%' THEN 'promenade'
    WHEN campaign_name ILIKE '%elysium%' THEN 'elysium'
    WHEN campaign_name ILIKE '%primrose%' THEN 'primrose'
    WHEN campaign_name ILIKE '%aria%' THEN 'aria'
    WHEN campaign_name ILIKE '%southbrooke%' THEN 'southbrooke'
    WHEN campaign_name ILIKE '%belair%' THEN 'belair'
    WHEN campaign_name ILIKE '%french%town%' THEN 'frenchtown'
    WHEN campaign_name ILIKE '%first%city%' THEN 'firstcity'
    WHEN campaign_name ILIKE '%casablanca%' THEN 'casablanca'
    WHEN campaign_name ILIKE '%HYD Cluster%' THEN 'hyd_cluster'
    WHEN campaign_name ILIKE '%Hyderabad Cluster%' THEN 'hyd_cluster'
	else 'other'
END
where campaign_date between '2025-05-20' and '2026-05-15';


alter table casagrand_leads.casagrand_leads_jan2024_22dec2025 add column tl_project_mapping varchar;
update casagrand_leads.casagrand_leads_jan2024_22dec2025
set tl_project_mapping = 
case
WHEN enquired_project = 'CG Mercury' THEN 'mercury'
WHEN enquired_project = 'CG Casablanca' THEN 'casablanca'
WHEN enquired_project = 'CG Suncity' THEN 'suncity'
WHEN enquired_project = 'CG Hola Chennai' THEN 'holachennai'
WHEN enquired_project = 'ALL CHN Projects' THEN 'cluster_chn'
WHEN enquired_project = 'CG Flagship' THEN 'flagship'
WHEN enquired_project = 'CG First City' THEN 'firstcity'
WHEN enquired_project = 'CG Primrose' THEN 'primrose'
WHEN enquired_project = 'CG Vivacity' THEN 'vivacity'
WHEN enquired_project = 'CG Aria' THEN 'aria'
WHEN enquired_project = 'CG Majestica' THEN 'majestica'
WHEN enquired_project = 'CG Massimo' THEN 'massimo'
WHEN enquired_project = 'CG Elysium' THEN 'elysium'
WHEN enquired_project = 'CG Flamingo' THEN 'flamingo'
WHEN enquired_project = 'CG Amor' THEN 'amor'
WHEN enquired_project = 'CG Cloud 9' THEN 'cloud9'
WHEN enquired_project = 'CG Frenchtown' THEN 'frenchtown'
WHEN enquired_project = 'CG Selenia' THEN 'selenia'
WHEN enquired_project = 'CG Madelyn' THEN 'madelyn'
WHEN enquired_project = 'CG Elinor' THEN 'elinor'
WHEN enquired_project = 'CG Linore' THEN 'linore'
WHEN enquired_project = 'CG Laurels' THEN 'laurels'
WHEN enquired_project = 'CG Estilo' THEN 'estilo'
WHEN enquired_project = 'CG Evon' THEN 'evon'
WHEN enquired_project ilike '%aspires%' THEN 'aspires'
else 'other'
end
where lead_gen_date between '2024-05-14' and '2025-05-19';

update casagrand_leads.casagrand_leads_jan2024_22dec2025
set tl_project_mapping = 
case
WHEN enquired_project = 'CG Casamia' THEN 'casamia'
WHEN enquired_project = 'CG Suncity' THEN 'suncity'
WHEN enquired_project = 'ALL CHN Projects' THEN 'cluster_chn'
WHEN enquired_project = 'CG Hola Chennai' THEN 'holachennai'
WHEN enquired_project = 'CG Mercury' THEN 'mercury'
WHEN enquired_project = 'CG Estancia' THEN 'estancia'
WHEN enquired_project = 'CG Osaka' THEN 'osaka'
WHEN enquired_project = 'CG Flagship' THEN 'flagship'
WHEN enquired_project = 'CG Promenade' THEN 'promenade'
WHEN enquired_project = 'CG Reva' THEN 'reva'
WHEN enquired_project = 'CG Caladium' THEN 'caladium'
WHEN enquired_project = 'CG Jarvis' THEN 'jarvis'
WHEN enquired_project = 'CG Madelyn' THEN 'madelyn'
WHEN enquired_project = 'CG Majestica' THEN 'majestica'
WHEN enquired_project = 'CG Primrose' THEN 'primrose'
WHEN enquired_project = 'CG Elysium' THEN 'elysium'
WHEN enquired_project = 'CG Aria' THEN 'aria'
WHEN enquired_project = 'CG Evon' THEN 'evon'
WHEN enquired_project = 'CG Frenchtown' THEN 'frenchtown'
WHEN enquired_project = 'CG Southbrooke' THEN 'southbrooke'
WHEN enquired_project = 'CG First City' THEN 'firstcity'
WHEN enquired_project = 'CG Massimo' THEN 'massimo'
WHEN enquired_project = 'CG Belair' THEN 'belair'
else 'other'
end
where lead_gen_date between '2025-05-20' and '2026-05-15';



alter table casagrand_media_spends_15oct2024_jan2026 add column project_mapping varchar;
update casagrand_media_spends_15oct2024_jan2026 cmsoj 
set project_mapping = 
CASE
    WHEN plant_name ILIKE '%mercury%' THEN 'mercury'
    WHEN plant_name ILIKE '%suncity%' THEN 'suncity'
    WHEN plant_name ILIKE '%hola%' THEN 'holachennai'
    WHEN plant_name ILIKE '%flagship%' THEN 'flagship'
    WHEN plant_name ILIKE '%majestica%' THEN 'majestica'
    WHEN plant_name ILIKE '%casablanca%' THEN 'casablanca'
    WHEN plant_name ILIKE '%primrose%' THEN 'primrose'
    WHEN plant_name ILIKE '%elysium%' THEN 'elysium'
    WHEN plant_name ILIKE '%firstcity%' THEN 'firstcity'
    WHEN plant_name ILIKE '%massimo%' THEN 'massimo'
    WHEN plant_name ILIKE '%french%town%' THEN 'frenchtown'
    WHEN plant_name ILIKE '%aria%' THEN 'aria'
    WHEN plant_name ILIKE '%cloud%9%' THEN 'cloud9'
    WHEN plant_name ILIKE '%evon%' THEN 'evon'
    WHEN plant_name ILIKE '%selenia%' THEN 'selenia'
    WHEN plant_name ILIKE '%flamingo%' THEN 'flamingo'
    WHEN plant_name ILIKE '%medelyn%' THEN 'madelyn'
    WHEN plant_name ILIKE '%amor%' THEN 'amor'
    WHEN plant_name ILIKE '%estilo%' THEN 'estilo'
    WHEN plant_name ILIKE '%viva%city%' THEN 'vivacity'
    WHEN plant_name ILIKE '%laurels%' THEN 'laurels'
    WHEN plant_name ILIKE '%linore%' THEN 'linore'
    WHEN plant_name ILIKE '%cluster%chn%' THEN 'cluster_chn'
    WHEN plant_name ILIKE '%Chennai Cluster%' THEN 'cluster_chn'
    WHEN plant_name ILIKE '%elinor%' THEN 'elinor'
    WHEN plant_name ILIKE '%brand%' THEN 'brand'
    WHEN plant_name ILIKE '%TRIO%' THEN 'trio'
	else 'other'
end
where campaign_date between '2024-05-14' and '2025-05-19';



update casagrand_media_spends_15oct2024_jan2026 cmsoj 
set project_mapping = 
CASE
    WHEN plant_name ILIKE '%casamia%' THEN 'casamia'
    WHEN plant_name ILIKE '%mercury%' THEN 'mercury'
    WHEN plant_name ILIKE '%hola%' THEN 'holachennai'
    WHEN plant_name ILIKE '%suncity%' THEN 'suncity_ph2'
    WHEN plant_name ILIKE '%estancia%' THEN 'estancia'
    WHEN plant_name ILIKE '%chn%cluster%' THEN 'chn_cluster'
    WHEN plant_name ILIKE '%Chennai Cluster%' THEN 'chn_cluster'
    WHEN plant_name ILIKE '%caladium%' THEN 'caladium'
    WHEN plant_name ILIKE '%reva%' THEN 'reva'
    WHEN plant_name ILIKE '%osaka%' THEN 'osaka'
    WHEN plant_name ILIKE '%majestica%' THEN 'majestica'
    WHEN plant_name ILIKE '%jarvis%' THEN 'jarvis'
    WHEN plant_name ILIKE '%evon%' THEN 'evon'
    WHEN plant_name ILIKE '%massimo%' THEN 'massimo'
    WHEN plant_name ILIKE '%flagship%' THEN 'flagship'
    WHEN plant_name ILIKE '%madelyn%' THEN 'madelyn'
    WHEN plant_name ILIKE '%promenade%' THEN 'promenade'
    WHEN plant_name ILIKE '%elysium%' THEN 'elysium'
    WHEN plant_name ILIKE '%primrose%' THEN 'primrose'
    WHEN plant_name ILIKE '%aria%' THEN 'aria'
    WHEN plant_name ILIKE '%southbrooke%' THEN 'southbrooke'
    WHEN plant_name ILIKE '%belair%' THEN 'belair'
    WHEN plant_name ILIKE '%french%town%' THEN 'frenchtown'
    WHEN plant_name ILIKE '%first%city%' THEN 'firstcity'
    WHEN plant_name ILIKE '%casablanca%' THEN 'casablanca'
    WHEN plant_name ILIKE '%HYD Cluster%' THEN 'hyd_cluster'
    WHEN plant_name ILIKE '%Hyderabad Cluster%' THEN 'hyd_cluster'
    WHEN plant_name ILIKE '%brand%' THEN 'brand'
    WHEN plant_name ILIKE '%admin%' and plant_name not ilike '%gardencity%' THEN 'brand'
    WHEN plant_name ILIKE '%TRIO%' THEN 'trio'
    WHEN plant_name ILIKE '%kogilu%' THEN 'estancia'
	else 'other'
END
where campaign_date between '2025-05-20' and '2026-05-15';


alter table casagrand_other_ads.casagrand_ads_15may2024_20may2025 add column project_mapping varchar;
update casagrand_other_ads.casagrand_ads_15may2024_20may2025
set project_mapping = 
CASE
    WHEN week_and_projects ILIKE '%mercury%' THEN 'mercury'
    WHEN week_and_projects ILIKE '%suncity%' THEN 'suncity'
    WHEN week_and_projects ILIKE '%hola%' THEN 'holachennai'
    WHEN week_and_projects ILIKE '%flagship%' THEN 'flagship'
    WHEN week_and_projects ILIKE '%majestica%' THEN 'majestica'
    WHEN week_and_projects ILIKE '%casablanca%' THEN 'casablanca'
    WHEN week_and_projects ILIKE '%primrose%' THEN 'primrose'
    WHEN week_and_projects ILIKE '%elysium%' THEN 'elysium'
    WHEN week_and_projects ILIKE '%firstcity%' THEN 'firstcity'
    WHEN week_and_projects ILIKE '%massimo%' THEN 'massimo'
    WHEN week_and_projects ILIKE '%french%town%' THEN 'frenchtown'
    WHEN week_and_projects ILIKE '%aria%' THEN 'aria'
    WHEN week_and_projects ILIKE '%cloud%9%' THEN 'cloud9'
    WHEN week_and_projects ILIKE '%evon%' THEN 'evon'
    WHEN week_and_projects ILIKE '%selenia%' THEN 'selenia'
    WHEN week_and_projects ILIKE '%flamingo%' THEN 'flamingo'
    WHEN week_and_projects ILIKE '%madelyn%' THEN 'madelyn'
    WHEN week_and_projects ILIKE '%amor%' THEN 'amor'
    WHEN week_and_projects ILIKE '%estilo%' THEN 'estilo'
    WHEN week_and_projects ILIKE '%viva%city%' THEN 'vivacity'
    WHEN week_and_projects ILIKE '%laurels%' THEN 'laurels'
    WHEN week_and_projects ILIKE '%linore%' THEN 'linore'
    WHEN week_and_projects ILIKE '%cluster%chn%' THEN 'cluster_chn'
    WHEN week_and_projects ILIKE '%Chennai Cluster%' THEN 'cluster_chn'
    WHEN week_and_projects ILIKE '%Chennai_Cluster%' THEN 'cluster_chn'
    WHEN week_and_projects ILIKE '%elinor%' THEN 'elinor'
    WHEN week_and_projects ILIKE '%aspires%' THEN 'aspires'
	else 'other'
END;

alter table casagrand_other_ads.casagrand_ads_20may2025_06jan2026 add column project_mapping varchar;
update casagrand_other_ads.casagrand_ads_20may2025_06jan2026
set project_mapping = 
CASE
    WHEN projects ILIKE '%casamia%' THEN 'casamia'
    WHEN projects ILIKE '%mercury%' THEN 'mercury'
    WHEN projects ILIKE '%hola%' THEN 'holachennai'
    WHEN projects ILIKE '%suncity%' THEN 'suncity_ph2'
    WHEN projects ILIKE '%estancia%' THEN 'estancia'
    WHEN projects ILIKE '%chn%cluster%' THEN 'chn_cluster'
    WHEN projects ILIKE '%Chennai Cluster%' THEN 'chn_cluster'
    WHEN projects ILIKE '%caladium%' THEN 'caladium'
    WHEN projects ILIKE '%reva%' THEN 'reva'
    WHEN projects ILIKE '%osaka%' THEN 'osaka'
    WHEN projects ILIKE '%majestica%' THEN 'majestica'
    WHEN projects ILIKE '%jarvis%' THEN 'jarvis'
    WHEN projects ILIKE '%evon%' THEN 'evon'
    WHEN projects ILIKE '%massimo%' THEN 'massimo'
    WHEN projects ILIKE '%flagship%' THEN 'flagship'
    WHEN projects ILIKE '%madelyn%' THEN 'madelyn'
    WHEN projects ILIKE '%promenade%' THEN 'promenade'
    WHEN projects ILIKE '%elysium%' THEN 'elysium'
    WHEN projects ILIKE '%primrose%' THEN 'primrose'
    WHEN projects ILIKE '%aria%' THEN 'aria'
    WHEN projects ILIKE '%southbrooke%' THEN 'southbrooke'
    WHEN projects ILIKE '%belair%' THEN 'belair'
    WHEN projects ILIKE '%french%town%' THEN 'frenchtown'
    WHEN projects ILIKE '%first%city%' THEN 'firstcity'
    WHEN projects ILIKE '%casablanca%' THEN 'casablanca'
    WHEN projects ILIKE '%HYD Cluster%' THEN 'hyd_cluster'
    WHEN projects ILIKE '%Hyderabad Cluster%' THEN 'hyd_cluster'
	else 'other'
END