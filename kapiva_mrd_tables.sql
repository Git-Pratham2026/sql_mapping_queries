/*------------- KAPIVA MRD --------------------*/
 
 
/*------------- CREATING SCHEMA  --------------------*/
 CREATE SCHEMA IF NOT EXISTS kapiva_mrd;
 
 
/*---------------------------------------------------------------------------------------------------------------------------------------------------------------*/
/*-------------------------------------------------------------ADS TABLES----------------------------------------------------------------------------------------*/
/*---------------------------------------------------------------------------------------------------------------------------------------------------------------*/


/*-------------------------------------------------------------------------*/
-- 1. CREATING GOOGLE SPENDS (GRP1, GRP2)


CREATE TABLE kapiva_mrd.kapiva_google_spends_1stjan2025_30thapril2026 AS (

WITH base AS (
	SELECT campaign_date AS "date",
		   geo_state AS geo,
		   campaign_name,
		   campaign_type,
		   spend
	FROM kapiva_gads.kapiva_gads_cmp_geo
	WHERE geo_country = 'India'
	AND campaign_date BETWEEN '2025-01-01' AND '2026-04-30'
),
mapped AS (
	SELECT "date",
			-- GEO MAPPING (14 REGIONS)
		   CASE
				WHEN geo IN ('Karnataka') THEN 'Karnataka'
				WHEN geo IN ('Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
				WHEN geo IN ('Punjab','Himachal Pradesh','Jammu and Kashmir') THEN 'PB_HP_JK' 
				WHEN geo IN ('Tamil Nadu') THEN 'Tamil_Nadu' 
				WHEN geo IN ('Gujarat') THEN 'Gujarat' 
				WHEN geo IN ('West Bengal') THEN 'West_Bengal'
				WHEN geo IN ('Rajasthan') THEN 'Rajasthan'
				WHEN geo IN ('Kerala') THEN 'Kerala'
				WHEN geo IN ('Odisha') THEN 'Odisha'
				WHEN geo IN ('Goa', 'Maharashtra') THEN 'Maha'
				WHEN geo IN ('Telangana', 'Andhra Pradesh') THEN 'APT'
				WHEN geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
				WHEN geo IN ('Chhattisgarh','Madhya Pradesh') THEN 'MP'
				WHEN geo IN ('Assam','Meghalaya','Tripura','Arunachal Pradesh','Manipur','Sikkim','Nagaland','Mizoram') THEN 'NE'
			END AS "geo",
			campaign_type,
			
			-- PRODUCT MAPPING
			CASE
				WHEN campaign_name ILIKE '%diafree%' THEN 'Dia Free'
				WHEN campaign_name ILIKE '%shilajitgold%' OR campaign_name ILIKE '%sjgold%' THEN 'Shilajit Gold'
				WHEN campaign_name ILIKE '%shilajitsips%' OR campaign_name ILIKE '%shilajitplusgummies%' OR campaign_name ILIKE '%shilajitplusfizz%' OR campaign_name ILIKE '%shilajit%' THEN 'Himalaya Shilajit'
				WHEN campaign_name ILIKE '%cholestfit%' THEN 'Cholest Fit'
				WHEN campaign_name ILIKE '%bpcare%' THEN 'BP Care'
				WHEN campaign_name ILIKE '%livercare%' THEN 'Liver Care Juice'
				WHEN campaign_name ILIKE '%shatavari%' THEN 'Shatavari'
				ELSE 'Others'
			END AS "product_category",
			spend
	FROM base
),
aggregated AS (
	SELECT "date",
			"geo",
			
			-- CAMPAIGN SPENDS
			SUM(CASE WHEN campaign_type = 'VIDEO' THEN spend ELSE 0 END) AS "GRP1_GOOGLE_MD_CMP_VIDEO",
			SUM(CASE WHEN campaign_type = 'PERFORMANCE_MAX' THEN spend ELSE 0 END) AS "GRP1_GOOGLE_MD_CMP_PERFORMANCE_MAX",
			SUM(CASE WHEN campaign_type = 'DEMAND_GEN' THEN spend ELSE 0 END) AS "GRP1_GOOGLE_MD_CMP_DEMANDGEN",
			SUM(CASE WHEN campaign_type = 'SEARCH' THEN spend ELSE 0 END) AS "GRP1_GOOGLE_MD_CMP_SEARCH",
			SUM(CASE WHEN campaign_type = 'SHOPPING' THEN spend ELSE 0 END) AS "GRP1_GOOGLE_MD_CMP_SHOPPING",
			SUM(CASE WHEN campaign_type = 'MULTI_CHANNEL' THEN spend ELSE 0 END) AS "GRP1_GOOGLE_MD_CMP_MULTI_CHANNEL",

			-- PRODUCT SPENDS
			SUM(CASE WHEN product_category = 'Dia Free' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_DIAFREE",
			SUM(CASE WHEN product_category = 'Shilajit Gold' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_SHILAJITGOLD",
			SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_HIMALAYASHILAJIT",
			SUM(CASE WHEN product_category = 'Cholest Fit' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_CHOLESTFIT",
			SUM(CASE WHEN product_category = 'BP Care' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_BPCARE",
			SUM(CASE WHEN product_category = 'Liver Care Juice' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_LIVERCARE",
			SUM(CASE WHEN product_category = 'Shatavari' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_SHATAVARI",
			SUM(CASE WHEN product_category = 'Others' THEN spend ELSE 0 END) AS "GRP2_GOOGLE_MD_PRODUCT_OTHERS",
			
			-- TOTAL GOOGLE SPEND
			SUM(spend) AS "GOOGLE_MD_ALL"

	FROM mapped
	GROUP BY "date", "geo"
)

SELECT * FROM aggregated
ORDER BY "date", "geo"
);
 
 

/*-------------------------------------------------------------------------*/
-- 25. META SPENDS TABLE  (GRP77)

CREATE TABLE kapiva_mrd.kapiva_meta_funnel_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        region AS raw_geo,
        UPPER(TRIM(cmp_mapping)) AS funnel_category_mapped,
        SUM(spend) AS spend
    FROM kapiva_fb_ads.kapiva_dims_measures_mapped
    WHERE campaign_date >= '2025-01-01' AND campaign_date < '2026-05-01'
    GROUP BY 1,2,3
),

mapped AS (
    SELECT
        "date",
        CASE
            WHEN raw_geo = 'Karnataka' THEN 'Karnataka'
            WHEN raw_geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
            WHEN raw_geo IN ('Punjab region','Himachal Pradesh','Jammu and Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN raw_geo IN ('Tamil Nadu','Puducherry') THEN 'Tamil_Nadu'
            WHEN raw_geo IN ('Gujarat','Dadra and Nagar Haveli') THEN 'Gujarat'
            WHEN raw_geo = 'West Bengal' THEN 'West_Bengal'
            WHEN raw_geo = 'Rajasthan' THEN 'Rajasthan'
            WHEN raw_geo = 'Kerala' THEN 'Kerala'
            WHEN raw_geo = 'Odisha' THEN 'Odisha'
            WHEN raw_geo IN ('Goa','Maharashtra') THEN 'Maha'
            WHEN raw_geo IN ('Telangana','Andhra Pradesh') THEN 'APT'
            WHEN raw_geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN raw_geo IN ('Chhattisgarh','Madhya Pradesh') THEN 'MP'
            WHEN raw_geo IN (
                'Assam','Meghalaya','Tripura','Arunachal Pradesh',
                'Manipur','Sikkim','Nagaland','Mizoram'
            ) THEN 'NE'
            ELSE 'Others'
        END AS geo,

        spend,

        CASE
            WHEN funnel_category_mapped IN ('TOF-VV','TOF_VV') THEN 'TOF_VV'
            WHEN funnel_category_mapped IN ('TOF-VC','TOF_VC') THEN 'TOF_VC'
            WHEN funnel_category_mapped IN ('TOF-RNF','TOF_RNF') THEN 'TOF_RNF'
            WHEN funnel_category_mapped = 'TOF' THEN 'TOF'
            WHEN funnel_category_mapped IN ('BOF-ND','BOF_ND') THEN 'BOF_ND'
            WHEN funnel_category_mapped = 'BOF' THEN 'BOF'
            WHEN funnel_category_mapped = 'ADVANTAGE' THEN 'ADVANTAGE'
            WHEN funnel_category_mapped = 'RETENTION' THEN 'RETENTION'
            WHEN funnel_category_mapped IS NOT NULL OR funnel_category_mapped <> ''
            THEN 'OTHERS'
        END AS funnel_category
    FROM base
)

SELECT
    "date",
    geo,
    SUM(CASE WHEN funnel_category = 'TOF_VV' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_TOFVV",
    SUM(CASE WHEN funnel_category = 'TOF_VC' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_TOFVC",
    SUM(CASE WHEN funnel_category = 'TOF_RNF' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_TOFRNF",
    SUM(CASE WHEN funnel_category = 'TOF' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_TOF",
    SUM(CASE WHEN funnel_category = 'BOF_ND' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_BOFND",
    SUM(CASE WHEN funnel_category = 'BOF' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_BOF",
    SUM(CASE WHEN funnel_category = 'ADVANTAGE' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_ADVANTAGE",
    SUM(CASE WHEN funnel_category = 'RETENTION' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_RETENTION",
    SUM(CASE WHEN funnel_category = 'OTHERS' THEN spend ELSE 0 END) AS "GRP77_META_MD_FUNNEL_OTHERS"
FROM mapped
GROUP BY 1,2
);


/*-------------------------------------------------------------------------*/
-- 2. META SPENDS TABLE  (GRP3,4)

CREATE TABLE kapiva_mrd.kapiva_meta_campaign_product_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        region AS raw_geo,
        UPPER(TRIM(objective)) AS objective,
        LOWER(campaign_name) AS campaign_name,
        SUM(spend) AS spend
    FROM kapiva_fb_ads.kapiva_fb_cmp_geo
    WHERE country = 'IN'
      AND campaign_date >= '2025-01-01'
      AND campaign_date < '2026-05-01'
    GROUP BY 1,2,3,4
),

mapped AS (

    SELECT
        "date",

        -- GEO MAPPING
        CASE
            WHEN raw_geo = 'Karnataka' THEN 'Karnataka'
            WHEN raw_geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
            WHEN raw_geo IN ('Punjab region','Himachal Pradesh','Jammu and Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN raw_geo IN ('Tamil Nadu','Puducherry') THEN 'Tamil_Nadu'
            WHEN raw_geo IN ('Gujarat','Dadra and Nagar Haveli') THEN 'Gujarat'
            WHEN raw_geo = 'West Bengal' THEN 'West_Bengal'
            WHEN raw_geo = 'Rajasthan' THEN 'Rajasthan'
            WHEN raw_geo = 'Kerala' THEN 'Kerala'
            WHEN raw_geo = 'Odisha' THEN 'Odisha'
            WHEN raw_geo IN ('Goa','Maharashtra') THEN 'Maha'
            WHEN raw_geo IN ('Telangana','Andhra Pradesh') THEN 'APT'
            WHEN raw_geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN raw_geo IN ('Chhattisgarh','Madhya Pradesh') THEN 'MP'
            WHEN raw_geo IN ('Assam','Meghalaya','Tripura','Arunachal Pradesh','Manipur','Sikkim','Nagaland','Mizoram') THEN 'NE'
            ELSE 'Others'
        END AS geo,
        campaign_name,
        objective,
        spend,

        -- CAMAPIGN MAPPING
        CASE
            WHEN objective = 'OUTCOME_SALES' AND campaign_name LIKE '%tof_diafree%' THEN 'TOF_Diafree'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name LIKE '%tof_shilajitgold%' OR campaign_name LIKE '%tof_sgold%') THEN 'TOF_ShilajitGold'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name LIKE '%tof_shilajit%' OR campaign_name LIKE '%tof_energy%'
                     OR campaign_name LIKE '%tof_whey%' OR campaign_name LIKE '%tof_testofuel%') THEN 'TOF_HimalayaShilajit'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name LIKE '%tof%' THEN 'TOF_Others'
            WHEN objective = 'OUTCOME_SALES' AND ( campaign_name LIKE '%nocap_shilajitgold%' OR campaign_name LIKE '%nocap_sgold%') THEN 'NOCAP_ShilajitGold'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name LIKE '%nocap_shilajit%' OR campaign_name LIKE '%nocap_energy%'  OR campaign_name LIKE '%nocap_whey%'
                     OR campaign_name LIKE '%nocap_testofuel%' OR campaign_name LIKE '%nocap_shilajitplusgummies%' OR campaign_name LIKE '%nocap_energysips%'
                     OR campaign_name LIKE '%nocap_energymix%') THEN 'NOCAP_HimalayaShilajit'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name LIKE '%nocap%' THEN 'NOCAP_Others'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name LIKE '%retention%' THEN 'RETENTION'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name LIKE '%dpa%' OR campaign_name LIKE '%ndpa%' OR campaign_name LIKE '%cataloguesales%') THEN 'DPA_CATALOGUE'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name LIKE '%bof%' THEN 'BOF'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name LIKE 'cap_%' THEN 'CAP'
            ELSE 'Others'
        END AS campaign_category,

        -- PRODUCT MAPPING
        CASE
            WHEN campaign_name LIKE '%diafree%' THEN 'Dia Free'
            WHEN campaign_name LIKE '%shilajitgold%' OR campaign_name LIKE '%sgold%' THEN 'Shilajit Gold'
            WHEN campaign_name LIKE '%shilajit%' OR campaign_name LIKE '%energy%'  OR campaign_name LIKE '%shilajitplusgummies%' THEN 'Himalaya Shilajit'
            WHEN campaign_name LIKE '%cholestfit%' THEN 'Cholest Fit'
            WHEN campaign_name LIKE '%bpcare%' THEN 'BP Care'
            WHEN campaign_name LIKE '%livercare%' THEN 'Liver Care Juice'
            WHEN campaign_name LIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category

    FROM base
)

SELECT
    "date",
    geo,

    -- CAMPAIGN PRODUCT VARIABLES
    SUM(CASE WHEN campaign_category = 'TOF_Diafree' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_DIAFREE",
    SUM(CASE WHEN campaign_category = 'TOF_ShilajitGold' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_SHILAJITGOLD",
    SUM(CASE WHEN campaign_category = 'TOF_HimalayaShilajit' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_HIMALAYASHILAJIT",
    SUM(CASE WHEN campaign_category = 'TOF_Others' THEN spend ELSE 0 END)  AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_OTHERS",
    SUM(CASE WHEN campaign_name LIKE '%tof%' THEN spend ELSE 0 END) AS "META_MD_CMP_OUTCOMESALES_TOF_ALL",
    SUM(CASE WHEN campaign_category = 'NOCAP_HimalayaShilajit' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_NOCAP_HIMALAYASHILAJIT",
    SUM(CASE WHEN campaign_category = 'NOCAP_ShilajitGold' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_NOCAP_SHILAJITGOLD",
    SUM(CASE WHEN campaign_category = 'NOCAP_Others' THEN spend ELSE 0 END)  AS "GRP3_META_MD_CMP_OUTCOMESALES_NOCAP_OTHERS",
    SUM(CASE WHEN campaign_name LIKE '%nocap%' THEN spend ELSE 0 END) AS "META_MD_CMP_OUTCOMESALES_NOCAP_ALL",
    SUM(CASE WHEN campaign_category = 'RETENTION' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_RETENTION",
    SUM(CASE WHEN campaign_category = 'DPA_CATALOGUE' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_DPA_CATALOGUE",
    SUM(CASE WHEN campaign_category = 'CAP' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_CAP",
    SUM(CASE WHEN campaign_category = 'BOF' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_BOF",
    SUM(CASE WHEN campaign_category = 'Others' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OTHERS",

    -- PRODUCT VARIABLES
    SUM(CASE WHEN product_category = 'Dia Free' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_DIAFREE",
    SUM(CASE WHEN product_category = 'Shilajit Gold' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_SHILAJITGOLD",
    SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_HIMALAYASHILAJIT",
    SUM(CASE WHEN product_category = 'Cholest Fit' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_CHOLESTFIT",
    SUM(CASE WHEN product_category = 'BP Care' THEN spend ELSE 0 END)  AS "GRP4_META_MD_PRODUCT_BPCARE",
    SUM(CASE WHEN product_category = 'Liver Care Juice' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_LIVERCARE",
    SUM(CASE WHEN product_category = 'Shatavari' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_SHATAVARI",
    SUM(CASE WHEN product_category = 'Others' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_OTHERS",

    SUM(spend) AS "META_MD_ALL"

FROM mapped
GROUP BY 1,2
);

/*-------------------------------------------------------------------------*/
-- 3. AMAZON SPENDS TABLE (AMAZON ADS TABLE) GRP5
 
CREATE TABLE kapiva_mrd.kapiva_amazon_spends_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        total_cost AS spend,
        campaign_name
    FROM kapiva_other_ads.kapiva_amazon_ads_20jan2025_mar2026 kaajm 
    
    UNION ALL

    SELECT
        kaas.campaign_date::date AS "date",
        kaas.spend AS spend,
        kaas.campaign_name
    FROM kapiva_other_ads.kapiva_amazon_ads_spend kaas
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30'
),

mapped AS (
    SELECT
        "date",
        spend,

        CASE
            WHEN campaign_name ILIKE '%DIA FREE%' OR campaign_name ILIKE '%DIAFREE%' THEN 'DIAFREE'
            WHEN campaign_name ILIKE '%SHILAJIT GOLD%' OR campaign_name ILIKE '%SHILAJITGOLD%' THEN 'SHILAJITGOLD'
            WHEN campaign_name ILIKE '%SHILAJIT%' OR campaign_name ILIKE '%HIMALAYA%' OR campaign_name ILIKE '%ENERGY%' OR campaign_name ILIKE '%GUMMIES%' OR campaign_name ILIKE '%ENERGY CAP%' OR campaign_name ILIKE '%SIPS 15N%' OR campaign_name ILIKE '%SIPS%' THEN 'HIMALAYASHILAJIT'
            WHEN campaign_name ILIKE '%CHOLEST FIT%' OR campaign_name ILIKE '%CHOLEST JUICE%' THEN 'CHOLESTFIT'
            WHEN campaign_name ILIKE '%BP CARE%' THEN 'BPCARE'
            WHEN campaign_name ILIKE '%LIVER%' THEN 'LIVERCARE'
            WHEN campaign_name ILIKE '%SHATAVARI%' THEN 'SHATAVARI'
            ELSE 'OTHERS'
        END AS product_mapping
    FROM base
),

aggregated AS (
    SELECT
        "date",

        SUM(CASE WHEN product_mapping = 'BPCARE' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_BPCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'CHOLESTFIT' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_CHOLESTFIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'DIAFREE' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_DIAFREE_NOGEO",
        SUM(CASE WHEN product_mapping = 'LIVERCARE' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_LIVERCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_OTHERS_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHATAVARI' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_SHATAVARI_NOGEO",
        SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_HIMALAYASHILAJIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN spend ELSE 0 END) AS "GRP5_AMAZON_MD_SHILAJITGOLD_NOGEO",
        SUM(spend) AS "AMAZON_MD_ALL_NOGEO"
        
    FROM mapped
    GROUP BY "date"
)

SELECT *
FROM aggregated
ORDER BY "date"

); 
 


/*-------------------------------------------------------------------------*/
-- 4. BLINKIT SPENDS TABLE GRP6

CREATE TABLE kapiva_mrd.kapiva_blinkit_spends_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "Date",
        LOWER(campaign_name) AS campaign_name,
        estimated_budget_consumed AS spend
    FROM kapiva_other_ads.kapiva_blinkit_ads_2025_mar2026
    WHERE campaign_date::date BETWEEN '2025-01-01' AND '2026-03-31'

    UNION ALL

    SELECT
        campaign_date::date AS "Date",
        LOWER(campaign_name) AS campaign_name,
        spend
    FROM kapiva_other_ads.kapiva_metabase_blinkit_ads
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30'

),

mapped AS (
    SELECT
        "Date",
        spend,

        -- GEO MAPPING 
        CASE
            WHEN campaign_name ILIKE ANY (ARRAY['%hyderabad%','%hyd%','%andhra%','%telangana%']) THEN 'APT'
            WHEN campaign_name ILIKE ANY (ARRAY['%mumbai%','%pune%','%maharashtra%','%goa%']) THEN 'Maha'
            WHEN campaign_name ILIKE ANY (ARRAY['%bangalore%','%bengaluru%','%karnataka%']) THEN 'Karnataka'
            WHEN campaign_name ILIKE ANY (ARRAY['%delhi%','%gurugram%','%gurgaon%','%noida%','%meerut%','%faridabad%','%lucknow%','%kanpur%','%uttar pradesh%','%uttarakhand%','%haryana%']) THEN 'Delhi_UP_H'
            WHEN campaign_name ILIKE ANY (ARRAY['%chennai%','%tamil nadu%','%puducherry%']) THEN 'Tamil_Nadu'
            WHEN campaign_name ILIKE ANY (ARRAY['%ahd%','%ahmedabad%','%gujarat%']) THEN 'Gujarat'
            WHEN campaign_name ILIKE ANY (ARRAY['%kol%','%kolkata%','%west bengal%']) THEN 'West_Bengal'
            WHEN campaign_name ILIKE ANY (ARRAY['%chandigarh%','%ludhiana%','%punjab%','%himachal%','%jammu%','%kashmir%']) THEN 'PB_HP_JK'
            WHEN campaign_name ILIKE ANY (ARRAY['%rajasthan%','%jaipur%']) THEN 'Rajasthan'
        END AS "Geo",

        --- PRODUCT MAPPING
        CASE
            WHEN campaign_name ILIKE ANY (ARRAY['%dia free%','%diafree%','%karela jamun%']) THEN 'Dia Free'
            WHEN campaign_name ILIKE ANY (ARRAY['%shilajit gold%','%shilajitgold%']) THEN 'Shilajit Gold'
            WHEN campaign_name ILIKE ANY (ARRAY['%energy shilajit%','%himalayan shilajit%','%himalaya shilajit%','%shilajit capsules%','%shilajit%']) THEN 'Himalaya Shilajit'
            WHEN campaign_name ILIKE ANY (ARRAY['%cholest fit%','%cholestfit%','%cholest-fit%']) THEN 'Cholest Fit'
            WHEN campaign_name ILIKE ANY (ARRAY['%bp care%','%bpcare%','%bp-care%']) THEN 'BP Care'
            WHEN campaign_name ILIKE ANY (ARRAY['%liver care%','%livercare%','%liver-care%','%liver detox%']) THEN 'Liver Care Juice'
            WHEN campaign_name ILIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category
    FROM base

    WHERE campaign_name NOT ILIKE ANY (
        ARRAY[
            '%india%',
            '%pan india%',
            '%pan-india%',
            '%all india%',
            '%tier1%',
            '%tier 1%',
            '%tier2%',
            '%tier 2%',
            '%roc%',
            '%rest of the cities%',
            '%brand booster%',
            '%shilajit - category - all%'])
),

aggregated AS (
    SELECT
        "Date",
        "Geo",
        SUM(CASE WHEN product_category='Others' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_OTHERS"      
    FROM mapped
    WHERE "Geo" IS NOT NULL
    GROUP BY "Date","Geo"
)

SELECT *
FROM aggregated
ORDER BY "Date","Geo"
);


/*-------------------------------------------------------------------------*/
-- 5. CRM-AFFILIATE-DOCT-HCT SPENDS TABLE (GRP7,GRP8,GRP9,GRP10)

CREATE TABLE kapiva_mrd.kapiva_crm_aff_doc_hct_spends_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        affiliate_spends::NUMERIC AS affiliate_spends,
        crm_spends::NUMERIC AS crm_spends,
        doctors_spends::NUMERIC AS doctors_spends,
        hct_spends::NUMERIC AS hct_spends,
        universal_product_name AS product_name
    FROM kapiva_other_ads.kapiva_crm_aff_doc_hct_spends kcadhs 
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-03-31'
    
    UNION ALL

    SELECT
        campaign_date::date AS "date",
        aff_spend::NUMERIC AS affiliate_spends,
        crm_spend::NUMERIC AS crm_spends,
        doc_spend::NUMERIC AS doctors_spends,
        hct_spend::NUMERIC AS hct_spends,
        universal_product_name AS product_name
    FROM kapiva_other_ads.kapiva_metabase_crm_aff_doc_hct_ads kmcadha 
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30'    
    
),

mapped AS (
    SELECT
        "date",
        affiliate_spends,
        crm_spends,
        doctors_spends,
        hct_spends,

        CASE
    		WHEN product_name ILIKE '%dia%free%' OR product_name ILIKE '%diafree%' THEN 'DIAFREE'
    		WHEN product_name ILIKE '%shilajit%gold%' OR product_name ILIKE '%sgold%' THEN 'SHILAJITGOLD'
    		WHEN product_name ILIKE '%shilajit%' OR product_name ILIKE '%energy%' OR product_name ILIKE '%gummies%' OR product_name ILIKE '%whey%' OR product_name ILIKE '%sips%' THEN 'HIMALAYASHILAJIT'
    		WHEN product_name ILIKE '%liver%' THEN 'LIVERCARE'
   		 	WHEN product_name ILIKE '%shatavari%' THEN 'SHATAVARI'
    		WHEN product_name ILIKE '%bp%care%' OR product_name ILIKE '%bpcare%' THEN 'BPCARE'
    		WHEN product_name ILIKE '%cholest%' THEN 'CHOLESTFIT'
    	ELSE 'OTHERS'
END AS product_mapping

    FROM base
),

aggregated AS (
    SELECT
        "date",
        SUM(CASE WHEN product_mapping = 'DIAFREE' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_DIAFREE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_SHILAJITGOLD_NOGEO",
        SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_HIMALAYASHILAJIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'BPCARE' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_BPCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'CHOLESTFIT' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_CHOLESTFIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'LIVERCARE' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_LIVERCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHATAVARI' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_SHATAVARI_NOGEO",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN affiliate_spends ELSE 0 END) AS "GRP7_AFFILIATE_MD_OTHERS_NOGEO",
        SUM(affiliate_spends) AS "AFFILIATE_MD_ALL_NOGEO",
        
        SUM(CASE WHEN product_mapping = 'DIAFREE' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_DIAFREE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_SHILAJITGOLD_NOGEO",
        SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_HIMALAYASHILAJIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'BPCARE' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_BPCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'CHOLESTFIT' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_CHOLESTFIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'LIVERCARE' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_LIVERCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHATAVARI' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_SHATAVARI_NOGEO",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN crm_spends ELSE 0 END) AS "GRP8_CRM_MD_OTHERS_NOGEO",
        SUM(crm_spends) AS "CRM_MD_ALL_NOGEO",
        
        SUM(CASE WHEN product_mapping = 'DIAFREE' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_DIAFREE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_SHILAJITGOLD_NOGEO",
        SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_HIMALAYASHILAJIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'BPCARE' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_BPCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'CHOLESTFIT' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_CHOLESTFIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'LIVERCARE' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_LIVERCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHATAVARI' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_SHATAVARI_NOGEO",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN doctors_spends ELSE 0 END) AS "GRP9_DOCTOR_MD_OTHERS_NOGEO",
        SUM(doctors_spends) AS "DOCTOR_MD_ALL_NOGEO",    

        SUM(CASE WHEN product_mapping = 'DIAFREE' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_DIAFREE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_SHILAJITGOLD_NOGEO",
        SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_HIMALAYASHILAJIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'BPCARE' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_BPCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'CHOLESTFIT' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_CHOLESTFIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'LIVERCARE' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_LIVERCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHATAVARI' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_SHATAVARI_NOGEO",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN hct_spends ELSE 0 END) AS "GRP10_HCT_MD_OTHERS_NOGEO",
        SUM(hct_spends) AS "HCT_MD_ALL_NOGEO",
        
        SUM(COALESCE(affiliate_spends,0)+COALESCE(crm_spends,0)+COALESCE(doctors_spends,0)+COALESCE(hct_spends,0)) AS "AFFILIATE_CRM_DOCTOR_HCT_MD_ALL_NOGEO"
        
    FROM mapped
    GROUP BY "date"
)

SELECT *
FROM aggregated
ORDER BY "date"

); 



/*-------------------------------------------------------------------------*/
-- 6. FLIPKART SPENDS TABLE GRP11
 
CREATE TABLE kapiva_mrd.kapiva_flipkart_spends_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        spend,
        campaign_name
    FROM kapiva_other_ads.kapiva_flipkart_ads_jan2025_mar2026 kfajm 
    
    UNION ALL

    SELECT
        campaign_date::date AS "date",
        spend,
        campaign_name
    FROM kapiva_other_ads.kapiva_metabase_flipkart_ads kmfa 
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30'  
      
),

mapped AS (
    SELECT
        "date",
        spend,

        CASE
            WHEN campaign_name ILIKE '%DIA FREE%' OR campaign_name ILIKE '%DIAFREE%' THEN 'DIAFREE'
            WHEN campaign_name ILIKE '%SHILAJIT GOLD%' OR campaign_name ILIKE '%SHILAJITGOLD%' THEN 'SHILAJITGOLD'
            WHEN campaign_name ILIKE '%SHILAJIT RESIN%' OR campaign_name ILIKE '%ENERGY%' OR campaign_name ILIKE '%SHILAJIT%' THEN 'HIMALAYASHILAJIT'
            WHEN campaign_name ILIKE '%CHOLEST FIT%' OR campaign_name ILIKE '%CHOLEST JUICE%' THEN 'CHOLESTFIT'
            WHEN campaign_name ILIKE '%BP CARE%' THEN 'BPCARE'
            WHEN campaign_name ILIKE '%LIVER CARE%' THEN 'LIVERCARE'
            WHEN campaign_name ILIKE '%SHATAVARI%' THEN 'SHATAVARI'
            ELSE 'OTHERS'
        END AS product_mapping
    FROM base
),

aggregated AS (
    SELECT
        "date",

        SUM(CASE WHEN product_mapping = 'BPCARE' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_BPCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'CHOLESTFIT' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_CHOLESTFIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'DIAFREE' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_DIAFREE_NOGEO",
        SUM(CASE WHEN product_mapping = 'LIVERCARE' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_LIVERCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_OTHERS_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHATAVARI' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_SHATAVARI_NOGEO",
        SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_HIMALAYASHILAJIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN spend ELSE 0 END) AS "GRP11_FLIPKART_MD_SHILAJITGOLD_NOGEO",
        SUM(spend) AS "FLIPKART_MD_ALL_NOGEO"
        
    FROM mapped
    GROUP BY "date"
)

SELECT *
FROM aggregated
ORDER BY "date"

); 

 
/*-------------------------------------------------------------------------*/
-- 7. INFLUENCERS SPENDS TABLE GRP12
 
CREATE TABLE kapiva_mrd.kapiva_influencer_spends_2ndjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        cost AS spend,
        product
    FROM kapiva_other_ads.kapiva_influencer_spends_2025_mar2026 kism 
    
    UNION ALL

    SELECT
        campaign_date::date AS "date",
        cost AS spend,
        product
    FROM kapiva_other_ads.kapiva_metabase_influencer_ads kmia 
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30' 
),

mapped AS (
    SELECT
        "date",
        spend,

        CASE
            WHEN COALESCE(product,'') ILIKE '%DIA FREE%' THEN 'DIAFREE'
            WHEN COALESCE(product,'') ILIKE '%SHILAJIT GOLD%' THEN 'SHILAJITGOLD'
            WHEN COALESCE(product,'') ILIKE '%ENERGY%' OR COALESCE(product,'') ILIKE '%SHILAJIT%' THEN 'HIMALAYASHILAJIT'
            WHEN COALESCE(product,'') ILIKE '%CHOLEST FIT%' THEN 'CHOLESTFIT'
            WHEN COALESCE(product,'') ILIKE '%BP CARE%' THEN 'BPCARE'
            WHEN COALESCE(product,'') ILIKE '%LIVER CARE%' THEN 'LIVERCARE'
            WHEN COALESCE(product,'') ILIKE '%SHATAVARI%' THEN 'SHATAVARI'
            ELSE 'OTHERS'
        END AS product_mapping
    FROM base
),

aggregated AS (
    SELECT
        "date",
		SUM(CASE WHEN product_mapping = 'DIAFREE' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_DIAFREE_NOGEO",
		SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_SHILAJITGOLD_NOGEO",
		SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_HIMALAYASHILAJIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'CHOLESTFIT' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_CHOLESTFIT_NOGEO",
        SUM(CASE WHEN product_mapping = 'BPCARE' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_BPCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'LIVERCARE' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_LIVERCARE_NOGEO",
        SUM(CASE WHEN product_mapping = 'SHATAVARI' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_SHATAVARI_NOGEO",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN spend ELSE 0 END) AS "GRP12_INFLUENCER_MD_OTHERS_NOGEO",
        SUM(spend) AS "INFLUENCER_MD_ALL_NOGEO"
    FROM mapped
    GROUP BY "date"
)

SELECT *
FROM aggregated
ORDER BY "date"

); 
 
/*-------------------------------------------------------------------------*/
-- 8. INSTAMART SPENDS TABLE  (GRP 13)

CREATE TABLE kapiva_mrd.kapiva_instamart_spends_1stjan2025_30thapril2026 AS (

WITH base AS (

    SELECT
        campaign_date::date AS "date",
        total_budget_burnt AS spend,
        product_name,
        keyword,
        campaign_name
    FROM kapiva_other_ads.kapiva_instamart_spends_2025_mar2026
    WHERE campaign_date::date BETWEEN '2025-01-01' AND '2026-03-31'

    UNION ALL

    SELECT
        campaign_date::date AS "date",
        spend,
        product_name,
        keyword,
        campaign_name
    FROM kapiva_other_ads.kapiva_metabase_instamart_ads kmia
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30'

),

mapped AS (

    SELECT
        "date",
        spend,

        CASE

            WHEN CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%dia free%' 
              OR CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%diafree%'
              OR CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%karela jamun%'
              OR CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%sugar free juice%'
            THEN 'DIAFREE'

            WHEN CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%shilajit gold%'
            THEN 'SHILAJITGOLD'

            WHEN CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%himalayan shilajit%'
              OR CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%himalaya shilajit%'
              OR CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%shilajit energy%'
              OR (
                    CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%shilajit%'
                    AND CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) NOT ILIKE '%shilajit gold%'
                 )
            THEN 'HIMALAYASHILAJIT'

            WHEN CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%cholest%'
            THEN 'CHOLEST'

            WHEN CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%bp care%'
              OR CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%bp%'
            THEN 'BPCARE'

            WHEN CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%liver%'
            THEN 'LIVER'

            WHEN CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%shatavari%'
              OR CONCAT_WS(' ',COALESCE(product_name,''),COALESCE(keyword,''),COALESCE(campaign_name,'')) ILIKE '%perf max%'
            THEN 'SHATAVARI'

            ELSE 'OTHERS'

        END AS product_mapping

    FROM base

),

aggregated AS (

    SELECT

        "date",

        SUM(CASE WHEN product_mapping='DIAFREE' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_DIAFREE_NATIONAL",
        SUM(CASE WHEN product_mapping='SHILAJITGOLD' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_SHILAJITGOLD_NATIONAL",
        SUM(CASE WHEN product_mapping='HIMALAYASHILAJIT' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_HIMALAYASHILAJIT_NATIONAL",
        SUM(CASE WHEN product_mapping='CHOLEST' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_CHOLEST_NATIONAL",
        SUM(CASE WHEN product_mapping='BPCARE' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_BPCARE_NATIONAL",
        SUM(CASE WHEN product_mapping='LIVER' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_LIVER_NATIONAL",
        SUM(CASE WHEN product_mapping='SHATAVARI' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_SHATAVARI_NATIONAL",
        SUM(CASE WHEN product_mapping='OTHERS' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_OTHERS_NATIONAL",
        SUM(spend) AS "INSTAMART_MD_ALL_NATIONAL"

    FROM mapped
    GROUP BY "date"

)

SELECT *
FROM aggregated
ORDER BY "date"

);


/*-------------------------------------------------------------------------*/
-- 9. ZEPTO SPENDS TABLE  GRP14
 
CREATE TABLE kapiva_mrd.kapiva_zepto_spends_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date AS "date",
        spends AS spend,
        universal_product_name
    FROM kapiva_other_ads.kapiva_zepto_spends_2025_mar2026
    
    UNION ALL

    SELECT
        campaign_date::date AS "date",
        spend,
        product_name
    FROM kapiva_other_ads.kapiva_metabase_zepto_ads kmza 
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30'  

),

mapped AS (
    SELECT
        "date",
        spend,

        CASE
            WHEN universal_product_name ILIKE '%DIA FREE%'THEN 'DIAFREE'
            WHEN universal_product_name ILIKE '%SHILAJIT GOLD%' THEN 'SHILAJITGOLD'
            WHEN universal_product_name ILIKE '%SHILAJIT ENERGY%' OR universal_product_name ILIKE '%HIMALAYA SHILAJIT%' OR universal_product_name ILIKE '%SHILAJIT%' THEN 'HIMALAYASHILAJIT'
            WHEN universal_product_name ILIKE '%CHOLEST FIT%'THEN 'CHOLESTFIT'
            WHEN universal_product_name ILIKE '%BP CARE%'THEN 'BPCARE'
            WHEN universal_product_name ILIKE '%LIVER CARE%'THEN 'LIVERCARE'
            WHEN universal_product_name ILIKE '%SHATAVARI%'THEN 'SHATAVARI'
            ELSE 'OTHERS'
        END AS product_mapping
    FROM base

),

aggregated AS (

SELECT
    "date",

    SUM(CASE WHEN product_mapping = 'DIAFREE'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_DIAFREE_NOGEO",
    SUM(CASE WHEN product_mapping = 'SHILAJITGOLD'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_SHILAJITGOLD_NOGEO",
    SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_HIMALAYASHILAJIT_NOGEO",
    SUM(CASE WHEN product_mapping = 'CHOLESTFIT'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_CHOLESTFIT_NOGEO",
    SUM(CASE WHEN product_mapping = 'BPCARE'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_BPCARE_NOGEO",
    SUM(CASE WHEN product_mapping = 'LIVERCARE'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_LIVERCARE_NOGEO",
    SUM(CASE WHEN product_mapping = 'SHATAVARI'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_SHATAVARI_NOGEO",
    SUM(CASE WHEN product_mapping = 'OTHERS'THEN spend ELSE 0 END) AS "GRP14_ZEPTO_MD_OTHERS_NOGEO",
    
    SUM(spend) AS "ZEPTO_MD_ALL_NOGEO"
	FROM mapped
	GROUP BY "date"

)
SELECT *
FROM aggregated
ORDER BY "date"
);
 
/*-------------------------------------------------------------------------*/
-- 10. OFFLINE SPENDS TABLE GRP 15

CREATE TABLE kapiva_mrd.kapiva_offline_spends_feb2025_aug2025 AS (

WITH base AS (
    SELECT 
        campaign_date::date AS "date",
        region_matched AS geo,
        campaign,
        customer,
        cost AS spends
    FROM kapiva_other_ads.kapiva_offline_ads_2025_mar2026 koam 
    WHERE campaign_date BETWEEN '2025-02-01' AND '2025-08-31'
),

mapped AS (
    SELECT 
        "date",
        -- GEO MAPPING (only Karnataka in this dataset)
        CASE 
            WHEN geo ILIKE '%Karnataka%' THEN 'Karnataka'
        END AS geo,

        -- CAMPAIGN MAPPING (only Offline Brand in this dataset)
        CASE 
            WHEN campaign ILIKE '%Offline Brand%' THEN 'Offline Brand'
        END AS campaign_category,
        spends
    FROM base
),

aggregated AS (
    SELECT "date",
           "geo",

           -- spends variable
           SUM(spends) AS "GRP15_OFFLINE_MD_ALL"
    FROM mapped
    GROUP BY "date", "geo"
)
SELECT *
FROM aggregated
ORDER BY "date", "geo"

);




/*---------------------------------------------------------------------------------------------------------------------------------------------------------------*/
/*-------------------------------------------------------------ORDERS TABLES--------------------------------------------------------------------------------------*/
/*---------------------------------------------------------------------------------------------------------------------------------------------------------------*/


/*-------------------------------------------------------------------------*/
-- 11. AMAZON MARKETPLACE ORDERS TABLE  GRP 16

CREATE TABLE kapiva_mrd.kapiva_amazon_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT 
        order_date::date AS "date",
        ship_state AS geo,
        product_name AS product,
        quantity AS orders
    FROM kapiva_orders_mmm.kapiva_amazon_orders
    WHERE ship_country = 'IN' AND order_date BETWEEN '2025-01-01' AND '2026-04-30'
    AND order_status = 'Shipped' AND item_price > 0
),

mapped AS (
	SELECT 
		"date",
		
		-- GEO MAPPING
		CASE
			WHEN geo IN ('KARNATAKA','Karnataka','karnataka','Karanataka','karnatka','KARNATKA','Karnata','karnanataka','Karnataka','karnataka','KA','Kranataka') THEN 'Karnataka'
            WHEN geo IN ('DELHI','Delhi','New Delhi','delhi','NEW DELHI','new delhi','New delhi','new Delhi','DELHI NCR','Near Mother Convent School, East Delhi, New Delhi','NEW DELHI NEAR PNB BANK','DL',
            			 'UTTARAKHAND','Uttarakhand','uttarakhand','UTTRAKHAND','Uttra khand','UT',
            			 'HARYANA','Haryana','haryana','Harayana','harayana','HR',
            			 'UTTAR PRADESH','Uttar Pradesh','Uttar pradesh','uttar pradesh','uttar Pradesh','UTTAR Pradesh','UTTARPRADESH','Utter Pardesh','utter pradesh','Utter Pradesh','UTTER PRADESH','Utter predesh',
            			 'Ballia,uttar pradeah','UP','Up','u.p.','U.p','U.P','U.P.','up','U. P.','U.p.','U. P') THEN 'Delhi_UP_H' 
            WHEN geo IN ('PUNJAB','Punjab','punjab','Punjabi','PB',
            			 'HIMACHAL PRADESH','Himachal Pradesh','Himachal pradesh','himachal pradesh','HP','Himachal pardesh','Hp','Himacha pradesh',
            			 'JAMMU & KASHMIR','Jammu and Kashmir','Jammu and kashmir','jammu and kashmir','Jammu And Kashmir','Jammu & Kashmir','JAMMU& KASHMIR','J&K','Jammu&kashmiri','Jammu Kashmir','Jammu kashmir','JAMMU AND KASHMIR','JK',
            			 'CHANDIGARH','Chandigarh','CH','chandigarh','U.T. chandigarh') THEN 'PB_HP_JK'
            WHEN geo IN ('TAMIL NADU','Tamil Nadu','Tamilnadu','tamilnadu','TAMILNADU','Tamil nadu','tamil nadu','TamilNadu','Taamil Nadu','TAMILNADU.','TAMUL NADU','Tn','TN'
            		    ,'PUDUCHERRY','Pondicherry','Puducherry','PONDICHERRY','PY') THEN 'Tamil_Nadu' 
            WHEN geo IN ('GUJARAT','Gujarat','gujarat','GJ','Gujrat','GUJARAT .Time 10AM to1 PM','GUJRAT','gujrat','Gujurat',
            			 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU','DADRA & NAGAR HAVELI','DAMAN & DIU','UT of Dadra and Nagar Haveli','dadra & nagar haveli','U.T. OF DADRA & NAGAR HAVELI') THEN 'Gujarat' 
            WHEN geo IN ('WEST BENGAL','West Bengal','west bengal','WB','West bengal','Westbengal','WEST BENGAL','West Bengal/purba Medinipur/hanschara','WESTBENGAL','West Bengal - 700116','WestBengal','West Bengal.','West bangal','westbengal') THEN 'West_Bengal'
            WHEN geo IN ('Rajasthan','RAJASTHAN','RJ','rajasthan','RAJJASTHAN','RÄjasthÄn') THEN 'Rajasthan'
            WHEN geo IN ('Kerala','KERALA','keala','kerala','KL') THEN 'Kerala'
            WHEN geo IN ('ODISHA','Odisha','orissa','odisha','Orissa','OR','Odisa ganjam','ORISSA') THEN 'Odisha'
            WHEN geo IN ('MAHARASHTRA','Maharashtra','maharashtra','MH','Maharastra','maharastra','MAHARASTRA','Pune Maharashtra','Maharasthra','Maharashtra mumbai','MAharashtra','Maharashtr','Maharadhtra','Mahasrastra','Maharshtra','maharshtra',
            			 'GOA','Goa','SALCETE, GOA','goa','GA','GOA (N)','GOA INDIA') THEN 'Maha'
            WHEN geo IN ('TELANGANA','TELANGANA, / JJ Nagar Colony / Medchal Malkajgiri','TELENGANA','TS','TG','Telangana','Telengana','telangana','telengana','Telegana','Telangana,hindu','Telangana State','Telagana','telangana.','Talangana',
            			 'ANDHRA PRADESH','Andhra Pradesh','AP','Andhra pradesh','andhra pradesh','Andhrapradesh','Ap','Andhrapradesh','ANDRAPRADESH','Andrapradesh','ANDHRAPRADESH','TELANGANA|ANDHRA PRADESH','Andhar Pradesh','Andhrapradesh.',
            			 'andhra Pradesh','A.P.','A.P','ap','andra prqadesh','Andra Pradesh','Andhra  Pradesh','andrapradesh') THEN 'APT'
            WHEN geo IN ('BIHAR','Bihar','bihar','BR','JHARKHAND','Jharkhand','jharkhand') THEN 'BiharJ'
            WHEN geo IN ('MADHYA PRADESH','MP','Madhya Pradesh','Madhya pradesh','madhya pradesh','Mp','M.P.','Madhyapradesh','M.P','madhyapradesh','M.p.','MAdhya Pradesh','M. P','Madhy prades',
            			 'CHHATTISGARH','CHATTISGARH','CT','Chhattisgarh','Chattisgarh','CHATISGARH-CG','CHHATTISHGARH','chhattisgarh','Chhattisagadh') THEN 'MP'
            WHEN geo IN ('ASSAM','MANIPUR','MEGHALAYA','ARUNACHAL PRADESH','NAGALAND','TRIPURA','SIKKIM','MIZORAM',
            			 'Assam','Manipur','AS','Arunachal Pradesh','Meghalaya','Nagaland','MZ','Tripura west','Mizoram','MN','manipur','AR','Sikkim','Tripura') THEN 'NE'
        END AS "geo",

		-- PRODUCT MAPPING
        CASE
        	WHEN product ILIKE '%Dia Free%' OR product ILIKE '%DiaFree%' THEN 'Dia Free'
        	WHEN product ILIKE '%shilajit gold%' OR product ILIKE '%Shilajit/Shilajeet Gold%' OR product ILIKE 'Shilait Gold' THEN 'Shilajit Gold'
        	WHEN product ILIKE '%shilajit energy%' OR product ILIKE '%Shilajit/Shilajeet Energy%' OR product ILIKE '%Himalayan Shilajit%' OR product ILIKE '%Shilajit%' THEN 'Himalaya Shilajit'
        	WHEN product ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
        	WHEN product ILIKE '%bp care%' THEN 'BP Care'
        	WHEN product ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
        	WHEN product ILIKE '%Shatavari%' THEN 'Shatavari'
        	ELSE 'Others'
        END AS product_category,
        orders
    FROM base
),

aggregated AS (
	SELECT "date",
		   "geo",
			
-- orders variable
SUM(CASE WHEN product_category = 'Dia Free' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_DIAFREE",
SUM(CASE WHEN product_category = 'Shilajit Gold' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_SHILAJITGOLD",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_HIMALAYASHILAJIT",
SUM(CASE WHEN product_category = 'Cholest Fit' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_CHOLESTFIT",
SUM(CASE WHEN product_category = 'BP Care' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_BPCARE",
SUM(CASE WHEN product_category = 'Liver Care Juice' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_LIVERCARE",
SUM(CASE WHEN product_category = 'Shatavari' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_SHATAVARI",
SUM(CASE WHEN product_category = 'Others' THEN orders ELSE 0 END) AS "GRP16_AMAZON_Y_PRODUCT_OTHERS",

-- overall orders
SUM(orders) AS "AMAZON_Y_PRODUCT_ALL"
	FROM mapped
	GROUP BY "date", "geo"
)
SELECT *
FROM aggregated
ORDER BY "date", "geo"

);


/*-------------------------------------------------------------------------*/
-- 12. AMAZON VENDORS MARKETPLACE ORDERS TABLE  GRP 17

CREATE TABLE kapiva_mrd.kapiva_amazon_vendors_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT 
        order_date::date AS "date",
        product_title AS product,
        ordered_units AS orders
    FROM kapiva_orders_mmm.kapiva_amazon_vendor kavjm 
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30' AND ordered_revenue > 0
),

mapped AS (
	SELECT 
		"date",

		-- PRODUCT MAPPING
        CASE
        	WHEN product ILIKE '%Dia Free%' OR product ILIKE '%DiaFree%' THEN 'Dia Free'
        	WHEN product ILIKE '%shilajit gold%' OR product ILIKE '%Shilajit/Shilajeet Gold%' OR product ILIKE 'Shilait Gold' THEN 'Shilajit Gold'
        	WHEN product ILIKE '%Himalayan Shilajit/Shilajeet%' OR product ILIKE '%Himalayan Shilajit%' OR product ILIKE '%Energy%' OR product ILIKE '%shilajit%' THEN 'Himalaya Shilajit'
        	WHEN product ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
        	WHEN product ILIKE '%bp care%' THEN 'BP Care'
        	WHEN product ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
        	WHEN product ILIKE '%Shatavari%' THEN 'Shatavari'
        	ELSE 'Others'
        END AS product_category,
        orders
    FROM base
),

aggregated AS (
	SELECT "date",
			
-- orders variable
SUM(CASE WHEN product_category = 'Dia Free' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_DIAFREE_NOGEO",
SUM(CASE WHEN product_category = 'Shilajit Gold' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_SHILAJITGOLD_NOGEO",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_HIMALAYASHILAJIT_NOGEO",
SUM(CASE WHEN product_category = 'Cholest Fit' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_CHOLESTFIT_NOGEO",
SUM(CASE WHEN product_category = 'BP Care' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_BPCARE_NOGEO",
SUM(CASE WHEN product_category = 'Liver Care Juice' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_LIVERCARE_NOGEO",
SUM(CASE WHEN product_category = 'Shatavari' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_SHATAVARI_NOGEO",
SUM(CASE WHEN product_category = 'Others' THEN orders ELSE 0 END) AS "GRP17_AMAZON_VENDORS_Y_PRODUCT_OTHERS_NOGEO",

-- overall orders
SUM(orders) AS "AMAZON_VENDORS_Y_ALL_NOGEO"

	FROM mapped
	GROUP BY "date"
)
SELECT *
FROM aggregated
ORDER BY "date"

);


/*-------------------------------------------------------------------------*/
-- 13. BLINKIT, ZEPTO, INSTAMART MARKETPLACE ORDERS TABLE  (GRP 18, GRP 19, GRP 20, GRP21)

CREATE TABLE kapiva_mrd.kapiva_blinkit_zepto_instamart_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        shipping_city AS city_name,
        channel_name,
        product_title AS product,
        quantity
    FROM kapiva_orders_mmm.kapiva_blinkit_zepto_instamart_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30' AND gross_sale_value > 0
),

mapped AS (
	SELECT 
		"date",
    
    /* -------- STATE MAPPING -------- */
        CASE
            WHEN LOWER(city_name) IN ('bengaluru','bangalore','mysore','mangaluru','belgaum','hubli','mysuru','mangalore','manipal','hubballi','devanagere','gulbarga','dharwad','belgavi','tumkur','ballari','shimoga','bijapur','bidar','shivamogga','udupi','hassan','tumakuru','tumkuru','devangere','raichur','hosapete','chitradurga','mandya','chikkamagaluru') THEN 'Karnataka'
            WHEN LOWER(city_name) IN ('delhi','ghaziabad','gurgaon','lucknow','faridabad','dehradun','noida','kanpur','gurugram','varanasi','noida 1','meerut','prayagraj','agra','gorakhpur','panchkula','sonipat','bareilly','rohtak','panipat','haldwani','haridwar','aligarh','karnal','moradabad','mathura','ambala','jhansi','hisar','bahadurgarh','saharanpur','roorkee','rudrapur','rishikesh','rewari','kurukshetra','yamunanagar','ayodhya','muzaffarnagar','raebareli','vrindavan','palwal','allahabad','sirsa','barabanki','jind','sitapur','bhiwani','hapur','jaunpur','lakhimpur','modinagar','kaithal','deoria','unnao','firozabad','gonda','rampur','fatehpur','kotdwar','muzzaffarnagar','farrukhabad','pinjore','mainpuri','etawah','hardoi','kashipur','shahjahanpur','bijnor','muradnagar','roorke','mirzapur','vikasnagar','hapur','amroha','ghazipur','basti','pilibhit','shikohabad','charkhi dadri','azamgarh','khurja','sultanpur','jhajjar','hathras','baraut','budaun') THEN 'Delhi_UP_H' 
            WHEN LOWER(city_name) IN ('chandigarh','ludhiana','mohali','amritsar','jalandhar','zirakpur','kharar','jammu','patiala','sas nagar','bathinda','phagwara','new chandigarh','hoshiarpur','pathankot','firozpur','khanna','baddi','kapurthala','hamirpur','una','solan','dharamshala','rajpura','batala','moga','sangrur','sundar nagar','newchandigarh','solan','manali','sundar_nagar','faridkot') THEN 'PB_HP_JK'
            WHEN LOWER(city_name) IN ('chennai','coimbatore','pondicherry','madurai','salem','trichy','vellore','tirupur','hosur','puducherry','erode','tirunelveli','thanjavur','tiruchirappalli','thoothukudi','kanchipuram','nagercoil','thiruvallur','karur','karaikkudi') THEN 'Tamil_Nadu' 
            WHEN LOWER(city_name) IN ('ahmedabad','vadodara','surat','rajkot','anand','vapi','gandhidham','vadodra','bharuch','mehsana','navsari','jamnagar','bhavnagar','ankleshwar','bhuj','nadiad','valsad','kalol','morbi','junagadh','palanpur','silvassa') THEN 'Gujarat' 
            WHEN LOWER(city_name) IN ('kolkata','siliguri','durgapur','kharagpur','asansol','bardhaman','bolpur') THEN 'West_Bengal'
            WHEN LOWER(city_name) IN ('jaipur','kota','udaipur','jodhpur','bhiwadi','ajmer','alwar','bikaner','sikar','sri ganganagar','bikaner','bharatpur','neemrana','bhilwara') THEN 'Rajasthan'
            WHEN LOWER(city_name) IN ('kochi','thiruvananthapuram','thrissur','kozhikode','kottayam','trivandrum','kollam','palakkad','alappuzha','thiruvalla','kannur') THEN 'Kerala'
            WHEN LOWER(city_name) IN ('bhubaneswar','cuttack','berhampur','puri','sambalpur') THEN 'Odisha'
            WHEN LOWER(city_name) IN ('mumbai','pune','nagpur','goa','nashik','central goa','aurangabad','kolhapur','amravati','solapur','chandrapur','akola','chatrapati sambhaji nagar','latur','satara','nanded','lonavala','jalgaon','ahmednagar','sangli','wardha','lonavla','yavatmal','shirdi') THEN 'Maha'
            WHEN LOWER(city_name) IN ('hyderabad','visakhapatnam','vijayawada','vizag','guntur','tirupati','warangal','kakinada','rajahmundry','nellore','kurnool','karimnagar','khammam','vizianagaram','eluru','bhimavaram','nizamabad','anantapur','ongole','srikakulam','etah') THEN 'APT'
            WHEN LOWER(city_name) IN ('patna','ranchi','jamshedpur','dhanbad','muzaffarpur','bokaro','bhagalpur','purnia','gaya','hazaribagh','begusarai','darbhanga','deoghar','bihar sharif','katihar','giridih','bettiah','ramgarh','motihari','samastipur') THEN 'BiharJ'
            WHEN LOWER(city_name) IN ('indore','bhopal','raipur','gwalior','jabalpur','durg','bilaspur','rewa','ujjain','satna','dewas','narmadapuram','ratlam','bhilai','sagar') THEN 'MP'
            WHEN LOWER(city_name) IN ('guwahati','dibrugarh','silchar','shillong') THEN 'NE'
        END AS "geo",		

    
    /* -------- PRODUCT MAPPING -------- */
        CASE
        	WHEN product ILIKE '%Dia Free%' THEN 'Dia Free'
        	WHEN product ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
        	WHEN product ILIKE '%himalaya shilajit%' OR product ILIKE '%energy%' THEN 'Himalaya Shilajit'
        	WHEN product ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
        	WHEN product ILIKE '%bp care%' THEN 'BP Care'
        	WHEN product ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
        	WHEN product ILIKE '%Shatavari%' THEN 'Shatavari'
        	ELSE 'Others'
        END AS product_category,
        
    /* -------- CHANNEL MAPPING -------- */    
        CASE
        	WHEN channel_name = 'Blinkit' THEN 'Blinkit'
        	WHEN channel_name = 'Instamart' THEN 'Instamart'
        	WHEN channel_name = 'Zepto' THEN 'Zepto'
        END AS channel_name, 
        quantity
    FROM base
),


aggregated AS (
	SELECT "date",
		   "geo",
			
/* -------- PRODUCT + CHANNEL VARIABLES -------- */

SUM(CASE WHEN product_category = 'Dia Free' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_DIAFREE",
SUM(CASE WHEN product_category = 'Shilajit Gold' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_SHILAJITGOLD",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_HIMALAYASHILAJIT",
SUM(CASE WHEN product_category = 'Cholest Fit' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_CHOLESTFIT",
SUM(CASE WHEN product_category = 'BP Care' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_BPCARE",
SUM(CASE WHEN product_category = 'Liver Care Juice' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_LIVERCARE",
SUM(CASE WHEN product_category = 'Shatavari' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_SHATAVARI",
SUM(CASE WHEN product_category = 'Others' AND channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "GRP18_BLINKIT_Y_PRODUCT_OTHERS",

SUM(CASE WHEN product_category = 'Dia Free' AND channel_name = 'Instamart' THEN quantity ELSE 0 END) AS "GRP19_INSTAMART_Y_PRODUCT_DIAFREE",
SUM(CASE WHEN product_category = 'Shilajit Gold' AND channel_name = 'Instamart' THEN quantity ELSE 0 END) AS "GRP19_INSTAMART_Y_PRODUCT_SHILAJITGOLD",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' AND channel_name = 'Instamart' THEN quantity ELSE 0 END) AS "GRP19_INSTAMART_Y_PRODUCT_HIMALAYASHILAJIT",
SUM(CASE WHEN product_category = 'BP Care' AND channel_name = 'Instamart' THEN quantity ELSE 0 END) AS "GRP19_INSTAMART_Y_PRODUCT_BPCARE",
SUM(CASE WHEN product_category = 'Others' AND channel_name = 'Instamart' THEN quantity ELSE 0 END) AS "GRP19_INSTAMART_Y_PRODUCT_OTHERS",

SUM(CASE WHEN product_category = 'Dia Free' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_DIAFREE",
SUM(CASE WHEN product_category = 'Shilajit Gold' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_SHILAJITGOLD",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_HIMALAYASHILAJIT",
SUM(CASE WHEN product_category = 'Cholest Fit' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_CHOLESTFIT",
SUM(CASE WHEN product_category = 'BP Care' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_BPCARE",
SUM(CASE WHEN product_category = 'Liver Care Juice' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_LIVERCARE",
SUM(CASE WHEN product_category = 'Shatavari' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_SHATAVARI",
SUM(CASE WHEN product_category = 'Others' AND channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "GRP20_ZEPTO_Y_PRODUCT_OTHERS",

/* -------- ONLY CHANNEL VARIABLES -------- */

SUM(CASE WHEN channel_name = 'Blinkit' THEN quantity ELSE 0 END) AS "BLINKIT_Y_PRODUCT_ALL",
SUM(CASE WHEN channel_name = 'Instamart' THEN quantity ELSE 0 END) AS "INSTAMART_Y_PRODUCT_ALL",
SUM(CASE WHEN channel_name = 'Zepto' THEN quantity ELSE 0 END) AS "ZEPTO_Y_PRODUCT_ALL",

/* -------- ONLY PRODUCT VARIABLES (ALL CHANNELS COMBINED) -------- */

SUM(CASE WHEN product_category = 'Dia Free' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_DIAFREE_ALL",
SUM(CASE WHEN product_category = 'Shilajit Gold' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_SHILAJITGOLD_ALL",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_HIMALAYASHILAJIT_ALL",
SUM(CASE WHEN product_category = 'Cholest Fit' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_CHOLESTFIT_ALL",
SUM(CASE WHEN product_category = 'BP Care' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_BPCARE_ALL",
SUM(CASE WHEN product_category = 'Liver Care Juice' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_LIVERCARE_ALL",
SUM(CASE WHEN product_category = 'Shatavari' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_SHATAVARI_ALL",
SUM(CASE WHEN product_category = 'Others' THEN quantity ELSE 0 END) AS "GRP21_BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_OTHERS_ALL",

/* -------- OVERALL TOTAL -------- */

SUM(quantity) AS "BLINKIT_INSTAMART_ZEPTO_Y_PRODUCT_ALL"

	FROM mapped
	GROUP BY "date", "geo"
)

SELECT *
FROM aggregated
WHERE "geo" IS NOT NULL
ORDER BY "date", "geo"
);



/*-------------------------------------------------------------------------*/
-- 14. FLIPKART MARKETPLACE ORDERS TABLE  GRP 22

CREATE TABLE kapiva_mrd.kapiva_flipkart_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        TRIM(delivery_state) AS geo,
        universal_product_name AS product,
        item_quantity AS orders
    FROM kapiva_orders_mmm.kapiva_flipkart_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
    AND price_before_discount > 0 AND event_sub_type = 'Sale'
),

mapped AS (
	SELECT 
		"date",
		
		/* -------- GEO MAPPING -------- */
		CASE
			WHEN geo = 'Karnataka' THEN 'Karnataka'
            WHEN geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H' 
            WHEN geo IN ('Punjab','Himachal Pradesh','Jammu and Kashmir','Jammu And Kashmir','Jammu & Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN geo IN ('Tamil Nadu','Pondicherry','Puducherry') THEN 'Tamil_Nadu' 
            WHEN geo IN ('Gujarat','Dadra and Nagar Haveli and Daman and Diu','Dadra & Nagar Haveli & Daman & Diu','Daman and Diu','Daman & Diu') THEN 'Gujarat' 
            WHEN geo = 'West Bengal' THEN 'West_Bengal'
            WHEN geo = 'Rajasthan' THEN 'Rajasthan'
            WHEN geo = 'Kerala' THEN 'Kerala'
            WHEN geo = 'Odisha' THEN 'Odisha'
            WHEN geo IN ('Maharashtra','Goa') THEN 'Maha'
            WHEN geo IN ('Telangana','Andhra Pradesh') THEN 'APT'
            WHEN geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN geo IN ('Madhya Pradesh','Chhattisgarh') THEN 'MP'
            WHEN geo IN ('Assam','Manipur','Arunachal Pradesh','Meghalaya','Nagaland','Tripura','Mizoram','Sikkim') THEN 'NE'
        END AS "geo",
    	
		
		
    	/* -------- PRODUCT MAPPING -------- */
        CASE
        	WHEN product ILIKE '%Dia Free%' THEN 'Dia Free'
        	WHEN product ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
        	WHEN product ILIKE '%himalaya shilajit%' OR product ILIKE '%himalayan shilajit%' OR product ILIKE '%energy%' THEN 'Himalaya Shilajit'
        	WHEN product ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
        	WHEN product ILIKE '%bp care%' THEN 'BP Care'
        	WHEN product ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
        	WHEN product ILIKE '%Shatavari%' THEN 'Shatavari'
        	ELSE 'Others'
        END AS product_category,
        orders
    FROM base
),


aggregated AS (
	SELECT "date",
		   "geo",
			
-- orders variable
SUM(CASE WHEN product_category = 'Dia Free' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_DIAFREE",
SUM(CASE WHEN product_category = 'Shilajit Gold' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_SHILAJITGOLD",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_HIMALAYASHILAJIT",
SUM(CASE WHEN product_category = 'Cholest Fit' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_CHOLESTFIT",
SUM(CASE WHEN product_category = 'BP Care' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_BPCARE",
SUM(CASE WHEN product_category = 'Liver Care Juice' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_LIVERCARE",
SUM(CASE WHEN product_category = 'Shatavari' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_SHATAVARI",
SUM(CASE WHEN product_category = 'Others' THEN orders ELSE 0 END) AS "GRP22_FLIPKART_Y_PRODUCT_OTHERS",

-- overall orders
SUM(orders) AS "FLIPKART_Y_PRODUCT_ALL"
	FROM mapped
	GROUP BY "date", "geo"
)
SELECT *
FROM aggregated
ORDER BY "date", "geo"
);


/*-------------------------------------------------------------------------*/
-- 15. FLIPKART MARKETPLACE ALPHA ORDERS TABLE  GRP 23

CREATE TABLE kapiva_mrd.kapiva_flipkart_alpha_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        product_name AS product,
        net_quantity AS orders
    FROM kapiva_orders_mmm.kapiva_flipkart_alpha_orders kfao 
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
),

mapped AS (
	SELECT 
		"date",
		
    	/* -------- PRODUCT MAPPING -------- */
        CASE
        	WHEN product ILIKE '%Dia Free%' THEN 'Dia Free'
        	WHEN product ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
        	WHEN product ILIKE '%himalaya shilajit%' OR product ILIKE '%himalayan shilajit%' OR product ILIKE '%energy%' THEN 'Himalaya Shilajit'
        	WHEN product ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
        	WHEN product ILIKE '%bp care%' THEN 'BP Care'
        	WHEN product ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
        	WHEN product ILIKE '%Shatavari%' THEN 'Shatavari'   	
        	ELSE 'Others'
        END AS product_category,
        orders
    FROM base
),


aggregated AS (
	SELECT "date",
			
-- orders variable
SUM(CASE WHEN product_category = 'Dia Free' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_DIAFREE_NOGEO",
SUM(CASE WHEN product_category = 'Shilajit Gold' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_SHILAJITGOLD_NOGEO",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_HIMALAYASHILAJIT_NOGEO",
SUM(CASE WHEN product_category = 'Cholest Fit' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_CHOLESTFIT_NOGEO",
SUM(CASE WHEN product_category = 'BP Care' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_BPCARE_NOGEO",
SUM(CASE WHEN product_category = 'Liver Care Juice' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_LIVERCARE_NOGEO",
SUM(CASE WHEN product_category = 'Shatavari' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_SHATAVARI_NOGEO",
SUM(CASE WHEN product_category = 'Others' THEN orders ELSE 0 END) AS "GRP23_FLIPKART_ALPHA_Y_PRODUCT_OTHERS_NOGEO",

-- overall orders
SUM(orders) AS "FLIPKART_ALPHA_Y_PRODUCT_ALL_NOGEO"
	FROM mapped
	GROUP BY "date"
)
SELECT *
FROM aggregated
ORDER BY "date"
);



/*-------------------------------------------------------------------------*/
-- 16. D2C ORDERS TABLE (GRP 24,25,26,27)

CREATE TABLE kapiva_mrd.kapiva_d2c_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        state_name AS geo,
        universal_product_name AS product,
        new_repeat,
        gross_value,
        orders
    FROM kapiva_orders_mmm.kapiva_d2c_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
      AND order_status = 'DELIVERED'
   
),

mapped AS (
    SELECT 
        "date",

        /* ---------------- CLEAN GEO (STRICT 14 BUCKETS) ---------------- */
        CASE
            WHEN geo IS NULL OR TRIM(geo) = '' THEN 'IGNORE'
            WHEN geo = 'Karnataka' THEN 'Karnataka'
            WHEN geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
            WHEN geo IN ('Punjab','Himachal Pradesh','Jammu & Kashmir','Jammu & Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN geo IN ('Tamil Nadu','Pondicherry','Puducherry') THEN 'Tamil_Nadu'
            WHEN geo IN ('Gujarat','Dadra and Nagar Haveli','Dadra And Nagar Haveli','Daman Diu','Daman & Diu') THEN 'Gujarat'
            WHEN geo = 'West Bengal' THEN 'West_Bengal'
            WHEN geo = 'Rajasthan' THEN 'Rajasthan'
            WHEN geo = 'Kerala' THEN 'Kerala'
            WHEN LOWER(geo) IN ('orissa','odisha') THEN 'Odisha'
            WHEN geo IN ('Maharashtra','Goa') THEN 'Maha'
            WHEN geo IN ('TELANGANA','Telangana','Andhra Pradesh','ANDHRA PRADESH') THEN 'APT'
            WHEN geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN geo IN ('Madhya Pradesh','Chhattisgarh') THEN 'MP'
            WHEN geo IN ('Assam','Manipur','Arunachal Pradesh','Meghalaya','Nagaland','Tripura','Mizoram','Sikkim') THEN 'NE'
            ELSE 'IGNORE'
        END AS geo,

        /* ---------------- PRODUCT MAPPING ---------------- */
        CASE
            WHEN product ILIKE '%Dia Free%' OR product ILIKE '%Dia%' THEN 'Dia Free'
            WHEN product ILIKE '%Shilajit Gold%' THEN 'Shilajit Gold'
            WHEN product ILIKE '%himalaya shilajit%' OR product ILIKE '%energy%' OR product ILIKE '%shilajit%' THEN 'Himalaya Shilajit'
            WHEN product ILIKE '%cholest fit%' THEN 'Cholest Fit'
            WHEN product ILIKE '%bp care%' THEN 'BP Care'
            WHEN product ILIKE '%liver care juice%' THEN 'Liver Care Juice'
            WHEN product ILIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        new_repeat,
        gross_value,
        orders

    FROM base
),

cleaned AS (
    SELECT *
    FROM mapped
    WHERE geo <> 'IGNORE'
),

aggregated AS (
    SELECT 
        "date",
        "geo",

        /* ---------------- CORE METRICS ---------------- */
        SUM(CASE WHEN product_category = 'Dia Free' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_DIAFREE_NEW",
        SUM(CASE WHEN product_category = 'Dia Free' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_DIAFREE_REPEAT",
        SUM(CASE WHEN product_category = 'Dia Free' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_DIAFREE",
        SUM(CASE WHEN product_category = 'Shilajit Gold' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_SHILAJITGOLD_NEW",
        SUM(CASE WHEN product_category = 'Shilajit Gold' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_SHILAJITGOLD_REPEAT",
        SUM(CASE WHEN product_category = 'Shilajit Gold' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_SHILAJITGOLD",
        SUM(CASE WHEN product_category = 'Himalaya Shilajit' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_HIMALAYASHILAJIT_NEW",
        SUM(CASE WHEN product_category = 'Himalaya Shilajit' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_HIMALAYASHILAJIT_REPEAT",
        SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_HIMALAYASHILAJIT",
        SUM(CASE WHEN product_category = 'Liver Care Juice' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_LIVERCARE_NEW",
        SUM(CASE WHEN product_category = 'Liver Care Juice' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_LIVERCARE_REPEAT",
        SUM(CASE WHEN product_category = 'Liver Care Juice' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_LIVERCARE",
        SUM(CASE WHEN product_category = 'Cholest Fit' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_CHOLESTFIT_NEW",
        SUM(CASE WHEN product_category = 'Cholest Fit' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_CHOLESTFIT_REPEAT",
        SUM(CASE WHEN product_category = 'Cholest Fit' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_CHOLESTFIT",
        SUM(CASE WHEN product_category = 'BP Care' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_BPCARE_NEW",
        SUM(CASE WHEN product_category = 'BP Care' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_BPCARE_REPEAT",
        SUM(CASE WHEN product_category = 'BP Care' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_BPCARE",
        SUM(CASE WHEN product_category = 'Shatavari' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_SHATAVARI_NEW",
        SUM(CASE WHEN product_category = 'Shatavari' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_SHATAVARI_REPEAT",
        SUM(CASE WHEN product_category = 'Shatavari' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_SHATAVARI",
        SUM(CASE WHEN product_category = 'Others' AND new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP24_D2C_Y_OTHERS_NEW",
        SUM(CASE WHEN product_category = 'Others' AND new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP25_D2C_Y_OTHERS_REPEAT",
        SUM(CASE WHEN product_category = 'Others' THEN orders ELSE 0 END) AS "GRP26_D2C_Y_OTHERS",

        /* ---------------- TOTALS ---------------- */
        SUM(CASE WHEN new_repeat = 'NEW' THEN orders ELSE 0 END) AS "GRP27_D2C_Y_NEW_ALL",
        SUM(CASE WHEN new_repeat = 'REPEAT' THEN orders ELSE 0 END) AS "GRP27_D2C_Y_REPEAT_ALL",

        
        SUM(orders) AS "D2C_Y_ALL"

    FROM cleaned
    GROUP BY 1,2
)

SELECT *
FROM aggregated
ORDER BY "date", "geo"

);



/*-------------------------------------------------------------------------*/
-- 17. OFFLINE ORDERS TABLE GRP 32

CREATE TABLE kapiva_mrd.kapiva_offline_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        state AS "geo",
        products,
        qty_unit AS orders
    FROM kapiva_orders_mmm.kapiva_offline_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
    AND price!=0
),

mapped AS (
	SELECT 
		"date",
		
		/* -------- GEO MAPPING -------- */
		CASE
			WHEN geo IN ('Karnataka','KARNATAKA','Karnataka-Bangalore','Rest of Karnataka') THEN 'Karnataka'
            WHEN geo IN ('Delhi','DELHI','Delhi Ncr','UTTARAKHAND','Uttarakhand','Uttrakhand','Haryana','HARYANA','हरियाणा','Uttar Pradesh','UTTAR PRADESH','UttarPradesh','Lucknow-UP') THEN 'Delhi_UP_H' 
            WHEN geo IN ('Punjab','PUNJAB','Himachal Pradesh','HIMACHAL PRADESH','Jammu & Kashmir','Jammu and Kashmir','jammu & Kashmir','JAMMU & KASHMIR','JAMMU AND KASHMIR','Chandigarh','Chandhigrah','CHANDIGARH') THEN 'PB_HP_JK'
            WHEN geo IN ('Tamil Nadu','TAMIL NADU','Tamilnadu','PUDUCHERRY','Puducherry') THEN 'Tamil_Nadu' 
            WHEN geo IN ('Gujarat','GUJARAT','Dadra and Nagar Haveli','DADRA AND NAGAR HAVELI','Dadra And Nagar Haveli And Daman And Diu','DAMAN AND DIU') THEN 'Gujarat' 
            WHEN geo IN ('West Bengal','WEST BENGAL','West Bengal - Kolkata') THEN 'West_Bengal'
            WHEN geo IN ('Rajasthan','RAJASTHAN') THEN 'Rajasthan'
            WHEN geo IN ('Kerala','KERALA') THEN 'Kerala'
            WHEN geo = 'ODISHA' THEN 'Odisha'
            WHEN geo IN ('Maharashtra','MAHARASHTRA','Maharastha','Rest of Maharashtra','महाराष्ट्र','GOA') THEN 'Maha'
            WHEN geo IN ('TELANGANA','Telangana','Hyderabad','Andhra Pradesh','ANDHRA PRADESH','ఆంధ్ర ప్రదేశ్') THEN 'APT'
            WHEN geo IN ('Bihar','BIHAR','Jharkhand','JHARKHAND') THEN 'BiharJ'
            WHEN geo IN ('Madhya Pradesh','MADHYA PRADESH','Indore-MP','Chhattisgarh','CHHATTISGARH') THEN 'MP'
            WHEN geo IN ('Assam','ASSAM','MANIPUR','ARUNACHAL PRADESH','MEGHALAYA','NAGALAND','TRIPURA','SIKKIM') THEN 'NE'
        END AS "geo",
    	
		
		
    	/* -------- PRODUCT MAPPING -------- */
        CASE
        	WHEN products ILIKE '%Dia Free%' THEN 'Dia Free'
        	WHEN products ILIKE '%Shilajit Gold%' THEN 'Shilajit Gold'
        	WHEN products ILIKE '%Himalaya Shilajit%' OR products ILIKE '%Energy%' THEN 'Himalaya Shilajit'
        	WHEN products ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
        	WHEN products ILIKE '%BP Care%' THEN 'BP Care'
        	WHEN products ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
        	WHEN products ILIKE '%Shatavari%' THEN 'Shatavari'
        	ELSE 'Others'
        END AS product_category,
        orders
    FROM base
),


aggregated AS (
	SELECT "date",
		   "geo",
			
-- orders variable
SUM(CASE WHEN product_category = 'Dia Free' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_DIAFREE",
SUM(CASE WHEN product_category = 'Shilajit Gold' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_SHILAJITGOLD",
SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_HIMALAYASHILAJIT",
SUM(CASE WHEN product_category = 'Cholest Fit' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_CHOLESTFIT",
SUM(CASE WHEN product_category = 'BP Care' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_BPCARE",
SUM(CASE WHEN product_category = 'Liver Care Juice' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_LIVERCARE",
SUM(CASE WHEN product_category = 'Shatavari' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_SHATAVARI",
SUM(CASE WHEN product_category = 'Others' THEN orders ELSE 0 END) AS "GRP32_OFFLINE_Y_PRODUCT_OTHERS",

-- overall orders
SUM(orders) AS "OFFLINE_Y_ALL"

	FROM mapped
	GROUP BY "date", "geo"
)

SELECT *
FROM aggregated
WHERE "geo" IS NOT NULL
ORDER BY "date", "geo"

);



/*-------------------------------------------------------------------------*/
-- 18. BLINKIT NATIONAL TABLE GRP 33

CREATE TABLE kapiva_mrd.kapiva_blinkit_national_spends_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "Date",
        LOWER(campaign_name) AS campaign_name,
        estimated_budget_consumed AS spend
    FROM kapiva_other_ads.kapiva_blinkit_ads_2025_mar2026
    WHERE campaign_date::date BETWEEN '2025-01-01' AND '2026-03-31'

    UNION ALL

    SELECT
        campaign_date::date AS "Date",
        LOWER(campaign_name) AS campaign_name,
        spend
    FROM kapiva_other_ads.kapiva_metabase_blinkit_ads
    WHERE campaign_date::date BETWEEN '2026-04-01' AND '2026-04-30'

),

mapped AS (
    SELECT
        "Date",
        spend,

        /* ---------------- PRODUCT MAPPING ---------------- */
        CASE
            WHEN campaign_name ILIKE ANY (ARRAY['%dia free%','%diafree%','%karela jamun%']) THEN 'Dia Free'
            WHEN campaign_name ILIKE ANY (ARRAY['%shilajit gold%','%shilajitgold%']) THEN 'Shilajit Gold'
            WHEN campaign_name ILIKE ANY (ARRAY['%energy shilajit%','%himalayan shilajit%','%himalaya shilajit%','%shilajit capsules%','%shilajit%']) THEN 'Himalaya Shilajit'
            WHEN campaign_name ILIKE ANY (ARRAY['%cholest fit%','%cholestfit%','%cholest-fit%']) THEN 'Cholest Fit'
            WHEN campaign_name ILIKE ANY (ARRAY['%bp care%','%bpcare%','%bp-care%']) THEN 'BP Care'
            WHEN campaign_name ILIKE ANY (ARRAY['%liver care%','%livercare%','%liver-care%','%liver detox%']) THEN 'Liver Care Juice'
            WHEN campaign_name ILIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        /* ---------------- NATIONAL GEO ---------------- */
        CASE
    		WHEN LOWER(campaign_name) LIKE '%pan india%' OR LOWER(campaign_name) LIKE '%pan-india%' OR LOWER(campaign_name) LIKE '%all india%' THEN 'India'
    		WHEN LOWER(campaign_name) LIKE '%bangalore%' OR LOWER(campaign_name) LIKE '%bengaluru%' THEN 'karnataka'
    		WHEN LOWER(campaign_name) LIKE '%delhi%' OR LOWER(campaign_name) LIKE '%gurugram%' OR LOWER(campaign_name) LIKE '%gurgaon%' OR LOWER(campaign_name) LIKE '%noida%' THEN 'delhi'
    		WHEN LOWER(campaign_name) LIKE '%faridabad%' THEN 'haryana'
    		WHEN LOWER(campaign_name) LIKE '%hyderabad%' THEN 'andhra pradesh'
    		WHEN LOWER(campaign_name) LIKE '%jaipur%' THEN 'rajasthan'
    		WHEN LOWER(campaign_name) LIKE '%kolkata%' THEN 'west bengal'
    		WHEN LOWER(campaign_name) LIKE '%lucknow%' OR LOWER(campaign_name) LIKE '%kanpur%' OR LOWER(campaign_name) LIKE '%meerut%' THEN 'uttar pradesh'
    		WHEN LOWER(campaign_name) LIKE '%mumbai%' OR LOWER(campaign_name) LIKE '%pune%' THEN 'maharashtra'
    		WHEN LOWER(campaign_name) LIKE '%chandigarh%' OR LOWER(campaign_name) LIKE '%ludhiana%' THEN 'punjab'
    		WHEN LOWER(campaign_name) LIKE '%chennai%' THEN 'tamil nadu'
    		ELSE 'India'
		END AS "geo"
    FROM base
),

final AS (
    SELECT
        "Date",
        SUM(CASE WHEN product_category='Dia Free' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_DIAFREE_NATIONAL",
        SUM(CASE WHEN product_category='Shilajit Gold' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_SHILAJITGOLD_NATIONAL",
        SUM(CASE WHEN product_category='Himalaya Shilajit' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_HIMALAYASHILAJIT_NATIONAL",
        SUM(CASE WHEN product_category='Cholest Fit' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_CHOLESTFIT_NATIONAL",
        SUM(CASE WHEN product_category='BP Care' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_BPCARE_NATIONAL",
        SUM(CASE WHEN product_category='Liver Care Juice' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_LIVERCARE_NATIONAL",
        SUM(CASE WHEN product_category='Shatavari' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_SHATAVARI_NATIONAL",
        SUM(CASE WHEN product_category='Others' AND geo='India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_OTHERS_NATIONAL",

        SUM(CASE WHEN geo='India' THEN spend ELSE 0 END) AS "BLINKIT_MD_ALL_NATIONAL"

    FROM mapped
    GROUP BY "Date"
)

SELECT *
FROM final
ORDER BY "Date"

);



/*-------------------------------------------------------------------------*/
-- 19. D2C DISCOUNT % TABLE (GRP 33,34,35,36)

CREATE TABLE kapiva_mrd.kapiva_d2c_discount_orders_1stjan2025_30thapril2026 AS (

WITH base AS (

    SELECT 
        order_date AS "date",
        state_name AS geo,
        universal_product_name AS product,
        new_repeat,
        COALESCE(gross_value,0) AS gross_value,
        COALESCE(discount,0) AS discount,
        (COALESCE(gross_value,0) + COALESCE(discount,0)) AS mrp,
        orders

    FROM kapiva_orders_mmm.kapiva_d2c_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
      AND order_status = 'DELIVERED'

),

mapped AS (

    SELECT 
        "date",

        /* ---------------- GEO MAPPING ---------------- */
        CASE
            WHEN geo IS NULL OR TRIM(geo) = '' THEN 'IGNORE'
            WHEN geo = 'Karnataka' THEN 'Karnataka'
            WHEN geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
            WHEN geo IN ('Punjab','Himachal Pradesh','Jammu & Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN geo IN ('Tamil Nadu','Pondicherry','Puducherry') THEN 'Tamil_Nadu'
            WHEN geo IN ('Gujarat','Dadra and Nagar Haveli','Dadra And Nagar Haveli','Daman Diu','Daman & Diu') THEN 'Gujarat'
            WHEN geo = 'West Bengal' THEN 'West_Bengal'
            WHEN geo = 'Rajasthan' THEN 'Rajasthan'
            WHEN geo = 'Kerala' THEN 'Kerala'
            WHEN LOWER(geo) IN ('orissa','odisha') THEN 'Odisha'
            WHEN geo IN ('Maharashtra','Goa') THEN 'Maha'
            WHEN geo IN ('TELANGANA','Telangana','Andhra Pradesh','ANDHRA PRADESH') THEN 'APT'
            WHEN geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN geo IN ('Madhya Pradesh','Chhattisgarh') THEN 'MP'
            WHEN geo IN ('Assam','Manipur','Arunachal Pradesh','Meghalaya','Nagaland','Tripura','Mizoram','Sikkim') THEN 'NE'
            ELSE 'IGNORE'
        END AS geo,

        /* ---------------- PRODUCT MAPPING ---------------- */
        CASE
            WHEN product ILIKE '%Dia Free%' OR product ILIKE '%Dia%' THEN 'Dia Free'
            WHEN product ILIKE '%Shilajit Gold%' THEN 'Shilajit Gold'
            WHEN product ILIKE '%himalaya shilajit%' OR product ILIKE '%energy%' OR product ILIKE '%shilajit%' THEN 'Himalaya Shilajit'
            WHEN product ILIKE '%cholest fit%' THEN 'Cholest Fit'
            WHEN product ILIKE '%bp care%' THEN 'BP Care'
            WHEN product ILIKE '%liver care juice%' THEN 'Liver Care Juice'
            WHEN product ILIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        new_repeat,
        gross_value,
        discount,
        mrp,
        orders

    FROM base

),

cleaned AS (
    SELECT *
    FROM mapped
    WHERE geo <> 'IGNORE'
),

aggregated AS (
    SELECT 
        "date",
        geo,

        /* ---------------- DISCOUNT % VARIABLES ---------------- */
        COALESCE(SUM(discount) FILTER (WHERE product_category='Dia Free' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Dia Free' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_DIAFREE_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Dia Free' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Dia Free' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_DIAFREE_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Dia Free')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Dia Free'),0),0)*100 AS "GRP35_D2C_Y_DIAFREE_DISCOUNT_PCT",

        COALESCE(SUM(discount) FILTER (WHERE product_category='Shilajit Gold' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Shilajit Gold' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_SHILAJITGOLD_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Shilajit Gold' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Shilajit Gold' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_SHILAJITGOLD_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Shilajit Gold')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Shilajit Gold'),0),0)*100 AS "GRP35_D2C_Y_SHILAJITGOLD_DISCOUNT_PCT",

        COALESCE(SUM(discount) FILTER (WHERE product_category='Himalaya Shilajit' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Himalaya Shilajit' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_HIMALAYASHILAJIT_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Himalaya Shilajit' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Himalaya Shilajit' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_HIMALAYASHILAJIT_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Himalaya Shilajit')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Himalaya Shilajit'),0),0)*100 AS "GRP35_D2C_Y_HIMALAYASHILAJIT_DISCOUNT_PCT",

        COALESCE(SUM(discount) FILTER (WHERE product_category='Liver Care Juice' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Liver Care Juice' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_LIVERCARE_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Liver Care Juice' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Liver Care Juice' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_LIVERCARE_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Liver Care Juice')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Liver Care Juice'),0),0)*100 AS "GRP35_D2C_Y_LIVERCARE_DISCOUNT_PCT",

        COALESCE(SUM(discount) FILTER (WHERE product_category='Cholest Fit' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Cholest Fit' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_CHOLESTFIT_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Cholest Fit' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Cholest Fit' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_CHOLESTFIT_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Cholest Fit')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Cholest Fit'),0),0)*100 AS "GRP35_D2C_Y_CHOLESTFIT_DISCOUNT_PCT",

        COALESCE(SUM(discount) FILTER (WHERE product_category='BP Care' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='BP Care' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_BPCARE_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='BP Care' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='BP Care' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_BPCARE_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='BP Care')/NULLIF(SUM(mrp) FILTER (WHERE product_category='BP Care'),0),0)*100 AS "GRP35_D2C_Y_BPCARE_DISCOUNT_PCT",

        COALESCE(SUM(discount) FILTER (WHERE product_category='Shatavari' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Shatavari' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_SHATAVARI_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Shatavari' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Shatavari' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_SHATAVARI_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Shatavari')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Shatavari'),0),0)*100 AS "GRP35_D2C_Y_SHATAVARI_DISCOUNT_PCT",

        COALESCE(SUM(discount) FILTER (WHERE product_category='Others' AND new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Others' AND new_repeat='NEW'),0),0)*100 AS "GRP33_D2C_Y_OTHERS_NEW_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Others' AND new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Others' AND new_repeat='REPEAT'),0),0)*100 AS "GRP34_D2C_Y_OTHERS_REPEAT_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE product_category='Others')/NULLIF(SUM(mrp) FILTER (WHERE product_category='Others'),0),0)*100 AS "GRP35_D2C_Y_OTHERS_DISCOUNT_PCT",

        /* ---------------- ALL DISCOUNT % ---------------- */
        COALESCE(SUM(discount) FILTER (WHERE new_repeat='NEW')/NULLIF(SUM(mrp) FILTER (WHERE new_repeat='NEW'),0),0)*100 AS "GRP36_D2C_Y_NEW_ALL_DISCOUNT_PCT",
        COALESCE(SUM(discount) FILTER (WHERE new_repeat='REPEAT')/NULLIF(SUM(mrp) FILTER (WHERE new_repeat='REPEAT'),0),0)*100 AS "GRP36_D2C_Y_REPEAT_ALL_DISCOUNT_PCT",
        COALESCE(SUM(discount)/NULLIF(SUM(mrp),0),0)*100 AS "D2C_Y_ALL_DISCOUNT_PCT"

    FROM cleaned
    GROUP BY 1,2
)

SELECT *
FROM aggregated
ORDER BY "date", geo

);



--/*-------------------------------------------------------------------------*/
---- 20. D2C PROMOTIONAL DISCOUNT % ORDER LEVEL TABLE (GRP 37,38,39,40)
--
--
--CREATE TABLE kapiva_mrd.kapiva_d2c_promo_pct_orders_1stjan2025_30thapril2026 AS (
--
--WITH base AS (
--
--    SELECT
--        order_id,
--        order_date AS "date",
--        state_name AS raw_geo,
--        universal_product_name,
--        new_repeat,
--        COALESCE(discount,0) AS discount,
--        COALESCE(net_revenue,0) AS net_revenue,
--        COALESCE(gross_value,0) AS gross_value
--
--    FROM kapiva_orders_mmm.kapiva_d2c_orders
--
--    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
--      AND order_status = 'DELIVERED'
--
--),
--
--mapped AS (
--
--    SELECT
--
--        order_id,
--        "date",
--
--        CASE
--            WHEN raw_geo IS NULL OR TRIM(raw_geo) = '' THEN 'IGNORE'
--            WHEN raw_geo = 'Karnataka' THEN 'Karnataka'
--            WHEN raw_geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
--            WHEN raw_geo IN ('Punjab','Himachal Pradesh','Jammu & Kashmir','Chandigarh') THEN 'PB_HP_JK'
--            WHEN raw_geo IN ('Tamil Nadu','Pondicherry','Puducherry') THEN 'Tamil_Nadu'
--            WHEN raw_geo IN ('Gujarat','Dadra and Nagar Haveli','Dadra And Nagar Haveli','Daman Diu','Daman & Diu') THEN 'Gujarat'
--            WHEN raw_geo = 'West Bengal' THEN 'West_Bengal'
--            WHEN raw_geo = 'Rajasthan' THEN 'Rajasthan'
--            WHEN raw_geo = 'Kerala' THEN 'Kerala'
--            WHEN LOWER(raw_geo) IN ('orissa','odisha') THEN 'Odisha'
--            WHEN raw_geo IN ('Maharashtra','Goa') THEN 'Maha'
--            WHEN raw_geo IN ('TELANGANA','Telangana','Andhra Pradesh','ANDHRA PRADESH') THEN 'APT'
--            WHEN raw_geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
--            WHEN raw_geo IN ('Madhya Pradesh','Chhattisgarh') THEN 'MP'
--            WHEN raw_geo IN ('Assam','Manipur','Arunachal Pradesh','Meghalaya','Nagaland','Tripura','Mizoram','Sikkim') THEN 'NE'
--            ELSE 'IGNORE'
--        END AS geo,
--
--        new_repeat,
--        universal_product_name,
--        discount,
--        gross_value,
--
--        /* ---------------- MRP ---------------- */
--        (COALESCE(gross_value,0) + COALESCE(discount,0)) AS mrp,
--
--        /* ---------------- PROMO TYPE ---------------- */
--
--        CASE
--            WHEN LOWER(universal_product_name) LIKE '%ghee%' AND COALESCE(gross_value,0) <= 2 THEN 'FREEGHEE'
--            WHEN LOWER(universal_product_name) LIKE '%kesar%' AND COALESCE(gross_value,0) <= 2 THEN 'FREEKESAR'
--            WHEN COALESCE(gross_value,0) <= 2
--                 AND (LOWER(universal_product_name) NOT LIKE '%ghee%'
--                 OR LOWER(universal_product_name) NOT LIKE '%kesar%') THEN 'OTHERPROMO'
--            ELSE NULL
--        END AS promo_type
--
--    FROM base
--
--),
--
--cleaned AS (
--
--    SELECT *
--    FROM mapped
--    WHERE geo <> 'IGNORE'
--
--),
--
--order_level AS (
--
--    SELECT
--
--        order_id,
--        "date",
--        geo,
--        new_repeat,
--
--        MAX(CASE WHEN promo_type = 'FREEGHEE' THEN 1 ELSE 0 END) AS freeghee_flag,
--        MAX(CASE WHEN promo_type = 'FREEKESAR' THEN 1 ELSE 0 END) AS freekesar_flag,
--        MAX(CASE WHEN promo_type = 'OTHERPROMO' THEN 1 ELSE 0 END) AS otherpromo_flag,
--
--        SUM(discount) AS order_discount,
--        SUM(mrp) AS order_mrp
--
--    FROM cleaned
--
--    GROUP BY 1,2,3,4
--
--),
--
--final AS (
--
--    SELECT
--
--        "date",
--        geo,
--
--        /* ---------------- FREEGHEE ---------------- */
--        COALESCE(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP37_D2C_FREEGHEE_NEW_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP38_D2C_FREEGHEE_REPEAT_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN freeghee_flag=1 THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freeghee_flag=1 THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP39_D2C_FREEGHEE_PROMO_PCT",
--
--        /* ---------------- FREEKESAR ---------------- */
--        COALESCE(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP37_D2C_FREEKESAR_NEW_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP38_D2C_FREEKESAR_REPEAT_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN freekesar_flag=1 THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freekesar_flag=1 THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP39_D2C_FREEKESAR_PROMO_PCT",
--
--        /* ---------------- OTHERPROMO ---------------- */
--        COALESCE(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP37_D2C_OTHERPROMO_NEW_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP38_D2C_OTHERPROMO_REPEAT_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN otherpromo_flag=1 THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN otherpromo_flag=1 THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP39_D2C_OTHERPROMO_PROMO_PCT",
--
--        /* ---------------- TOTAL PROMO ---------------- */
--        COALESCE(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP40_D2C_NEW_ALL_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP40_D2C_REPEAT_ALL_PROMO_PCT",
--        COALESCE(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) THEN order_mrp ELSE 0 END),0),0)*100 AS "D2C_ALL_PROMO_PCT"
--
--    FROM order_level
--    GROUP BY 1,2
--
--)
--
--SELECT *
--FROM final
--ORDER BY "date", geo
--
--);




/*-------------------------------------------------------------------------*/
-- 21. D2C SAVINGS % ORDER LEVEL TABLE (GRP 41,42,43)
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026
--
-- FORMULA:
-- SAVINGS % = SUM(DISCOUNT) / SUM(GROSS_VALUE) * 100
--
-- LOGIC:
-- 1. Calculate savings at ORDER_ID level
-- 2. Map each ORDER_ID to ONE PRIMARY PRODUCT using priority logic
-- 3. Aggregate by Date + Geo
--
-- PRIORITY:
-- 1. DIA FREE
-- 2. SHILAJIT GOLD
-- 3. HIMALAYA SHILAJIT
-- 4. CHOLEST FIT
-- 5. BPCARE
-- 6. LIVERCARE
-- 7. SHATAVARI
-- 8. OTHERS
/*-------------------------------------------------------------------------*/

CREATE TABLE kapiva_mrd.kapiva_d2c_savings_pct_orders_1stjan2025_30thapril2026 AS (

WITH base AS (

    SELECT
        order_id,
        order_date AS "date",
        state_name AS raw_geo,
        universal_product_name,
        new_repeat,

        COALESCE(discount,0) AS discount,
        COALESCE(gross_value,0) AS gross_value

    FROM kapiva_orders_mmm.kapiva_d2c_orders

    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
      AND order_status = 'DELIVERED'

),

/* ---------------------------------------------------------------------- */
/* GEO MAPPING */
/* ---------------------------------------------------------------------- */

mapped AS (

    SELECT

        order_id,
        "date",

        CASE
            WHEN raw_geo IS NULL OR TRIM(raw_geo) = '' THEN 'IGNORE'
            WHEN raw_geo = 'Karnataka' THEN 'Karnataka'
            WHEN raw_geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
            WHEN raw_geo IN ('Punjab','Himachal Pradesh','Jammu & Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN raw_geo IN ('Tamil Nadu','Pondicherry','Puducherry') THEN 'Tamil_Nadu'
            WHEN raw_geo IN ('Gujarat','Dadra and Nagar Haveli','Dadra And Nagar Haveli','Daman Diu','Daman & Diu') THEN 'Gujarat'
            WHEN raw_geo = 'West Bengal' THEN 'West_Bengal'
            WHEN raw_geo = 'Rajasthan' THEN 'Rajasthan'
            WHEN raw_geo = 'Kerala' THEN 'Kerala'
            WHEN LOWER(raw_geo) IN ('orissa','odisha') THEN 'Odisha'
            WHEN raw_geo IN ('Maharashtra','Goa') THEN 'Maha'
            WHEN raw_geo IN ('TELANGANA','Telangana','Andhra Pradesh','ANDHRA PRADESH') THEN 'APT'
            WHEN raw_geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN raw_geo IN ('Madhya Pradesh','Chhattisgarh') THEN 'MP'
            WHEN raw_geo IN (
                'Assam','Manipur','Arunachal Pradesh',
                'Meghalaya','Nagaland','Tripura',
                'Mizoram','Sikkim'
            ) THEN 'NE'
            ELSE 'IGNORE'
        END AS geo,

        new_repeat,
        universal_product_name,
        discount,
        gross_value,

        /* -------------------------------------------------------------- */
        /* PRIMARY PRODUCT PRIORITY */
        /* -------------------------------------------------------------- */

        CASE
            WHEN LOWER(universal_product_name) LIKE '%dia free%'OR LOWER(universal_product_name) LIKE '%dia juice%'OR LOWER(universal_product_name) LIKE '%dia%' THEN 'Dia_Free'
            WHEN LOWER(universal_product_name) LIKE '%shilajit gold%' THEN 'Shilajit_Gold'
            WHEN LOWER(universal_product_name) LIKE '%himalaya shilajit%' OR LOWER(universal_product_name) LIKE '%shilajit energy%'OR LOWER(universal_product_name) = 'shilajit'
            OR LOWER(universal_product_name) LIKE '% shilajit%'THEN 'Himalaya_Shilajit'
            WHEN LOWER(universal_product_name) LIKE '%cholest fit%'THEN 'Cholest_Fit'
            WHEN LOWER(universal_product_name) LIKE '%bpcare%'OR LOWER(universal_product_name) LIKE '%bp care%'THEN 'BP_Care'
            WHEN LOWER(universal_product_name) LIKE '%livercare%'OR LOWER(universal_product_name) LIKE '%liver care%'THEN 'Liver_Care'
            WHEN LOWER(universal_product_name) LIKE '%shatavari%'THEN 'Shatavari'
            ELSE 'Others'
        END AS product_bucket,

        CASE
            WHEN LOWER(universal_product_name) LIKE '%dia free%'OR LOWER(universal_product_name) LIKE '%dia juice%' OR LOWER(universal_product_name) LIKE '%dia%' THEN 1
            WHEN LOWER(universal_product_name) LIKE '%shilajit gold%' THEN 2
            WHEN LOWER(universal_product_name) LIKE '%himalaya shilajit%' OR LOWER(universal_product_name) LIKE '%shilajit energy%' OR LOWER(universal_product_name) = 'shilajit'
              OR LOWER(universal_product_name) LIKE '% shilajit%' THEN 3
            WHEN LOWER(universal_product_name) LIKE '%cholest fit%' THEN 4
            WHEN LOWER(universal_product_name) LIKE '%bpcare%' OR LOWER(universal_product_name) LIKE '%bp care%' THEN 5
            WHEN LOWER(universal_product_name) LIKE '%livercare%' OR LOWER(universal_product_name) LIKE '%liver care%' THEN 6
            WHEN LOWER(universal_product_name) LIKE '%shatavari%' THEN 7
            ELSE 8
        END AS priority_rank

    FROM base

),

cleaned AS (

    SELECT *
    FROM mapped
    WHERE geo <> 'IGNORE'

),

/* ---------------------------------------------------------------------- */
/* IDENTIFY PRIMARY PRODUCT AT ORDER LEVEL */
/* ---------------------------------------------------------------------- */

primary_product AS (

    SELECT *
    FROM (
        SELECT
            order_id,
            "date",
            geo,
            new_repeat,
            product_bucket,
            ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY priority_rank ASC) AS rn
        FROM cleaned
    ) x
    WHERE rn = 1

),

/* ---------------------------------------------------------------------- */
/* ORDER LEVEL SAVINGS */
/* ---------------------------------------------------------------------- */

order_level AS (

    SELECT
        c.order_id,
        c."date",
        c.geo,
        p.product_bucket,
        c.new_repeat,
        SUM(c.discount) AS order_discount,
        SUM(c.gross_value) AS order_gross_value
    FROM cleaned c
    LEFT JOIN primary_product p ON c.order_id = p.order_id
    GROUP BY 1,2,3,4,5

),

/* ---------------------------------------------------------------------- */
/* FINAL AGGREGATION */
/* ---------------------------------------------------------------------- */

final AS (

    SELECT
        "date",
        geo,
        -- GRP41 : NEW 
        COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_DIAFREE_NEW_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_SHILAJITGOLD_NEW_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_HIMALAYASHILAJIT_NEW_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_CHOLESTFIT_NEW_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_BPCARE_NEW_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_LIVERCARE_NEW_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_SHATAVARI_NEW_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW'THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW'THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP41_D2C_OTHERS_NEW_SAVINGS_PCT",

        -- GRP42 : REPEAT 
        COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_DIAFREE_REPEAT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_SHILAJITGOLD_REPEAT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_HIMALAYASHILAJIT_REPEAT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_CHOLESTFIT_REPEAT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_BPCARE_REPEAT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_LIVERCARE_REPEAT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_SHATAVARI_REPEAT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP42_D2C_OTHERS_REPEAT_SAVINGS_PCT",

        -- GRP43 : OVERALL
        COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_DIAFREE_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_SHILAJITGOLD_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_HIMALAYASHILAJIT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_CHOLESTFIT_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='BP_Care' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='BP_Care' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_BPCARE_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_LIVERCARE_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shatavari' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shatavari' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_SHATAVARI_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Others' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Others' THEN order_gross_value ELSE 0 END),0),0)*100 AS "GRP43_D2C_OTHERS_SAVINGS_PCT",

        -- TOTAL VARIABLES 
        COALESCE(SUM(CASE WHEN new_repeat='NEW' THEN order_discount ELSE 0 END) / NULLIF( SUM(CASE WHEN new_repeat='NEW' THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP76_D2C_NEW_ALL_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN new_repeat='REPEAT' THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP76_D2C_REPEAT_ALL_SAVINGS_PCT",
        COALESCE(SUM(order_discount) /NULLIF(SUM(order_gross_value),0),0) * 100 AS "D2C_ALL_SAVINGS_PCT"
    FROM order_level
    GROUP BY 1,2

)

SELECT *
FROM final
ORDER BY "date", geo

);


/*-------------------------------------------------------------------------*/
-- 22. D2C FREEBIE DISCOUNT SPLIT TABLE (GRP 44,45,46)


CREATE TABLE kapiva_mrd.kapiva_d2c_freebie_pct_1stjan2025_30thapr2026 AS (

WITH base AS (

    SELECT
        f.order_date AS "date",

        CASE
            WHEN d.state_name='Karnataka' THEN 'Karnataka'
            WHEN d.state_name IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
            WHEN d.state_name IN ('Punjab','Himachal Pradesh','Jammu & Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN d.state_name IN ('Tamil Nadu','Pondicherry','Puducherry') THEN 'Tamil_Nadu'
            WHEN d.state_name IN ('Gujarat','Dadra and Nagar Haveli','Dadra And Nagar Haveli','Daman Diu','Daman & Diu') THEN 'Gujarat'
            WHEN d.state_name='West Bengal' THEN 'West_Bengal'
            WHEN d.state_name='Rajasthan' THEN 'Rajasthan'
            WHEN d.state_name='Kerala' THEN 'Kerala'
            WHEN LOWER(d.state_name) IN ('orissa','odisha') THEN 'Odisha'
            WHEN d.state_name IN ('Maharashtra','Goa') THEN 'Maha'
            WHEN d.state_name IN ('TELANGANA','Telangana','Andhra Pradesh','ANDHRA PRADESH') THEN 'APT'
            WHEN d.state_name IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN d.state_name IN ('Madhya Pradesh','Chhattisgarh') THEN 'MP'
            WHEN d.state_name IN ('Assam','Manipur','Arunachal Pradesh','Meghalaya','Nagaland','Tripura','Mizoram','Sikkim') THEN 'NE'
            ELSE NULL
        END AS geo,

        d.new_repeat,

        CASE
            WHEN LOWER(f.product_name_uc) LIKE '%dia free%'
              OR LOWER(f.product_name_uc) LIKE '%dia juice%'
              OR LOWER(f.product_name_uc) LIKE '%dia%'
                THEN 'Dia_Free'

            WHEN LOWER(f.product_name_uc) LIKE '%shilajit gold%'
                THEN 'Shilajit_Gold'

            WHEN LOWER(f.product_name_uc) LIKE '%himalaya shilajit%'
              OR LOWER(f.product_name_uc) LIKE '%shilajit energy%'
              OR LOWER(f.product_name_uc)='shilajit'
              OR LOWER(f.product_name_uc) LIKE '% shilajit%'
                THEN 'Himalaya_Shilajit'

            WHEN LOWER(f.product_name_uc) LIKE '%cholest fit%'
                THEN 'Cholest_Fit'

            WHEN LOWER(f.product_name_uc) LIKE '%bpcare%'
              OR LOWER(f.product_name_uc) LIKE '%bp care%'
                THEN 'BP_Care'

            WHEN LOWER(f.product_name_uc) LIKE '%livercare%'
              OR LOWER(f.product_name_uc) LIKE '%liver care%'
                THEN 'Liver_Care'

            WHEN LOWER(f.product_name_uc) LIKE '%shatavari%'
                THEN 'Shatavari'

            ELSE 'Others'
        END AS product_bucket,

        COALESCE(f.ld_split,0) AS ld_split,
        COALESCE(f.cd_split,0) AS cd_split,
        COALESCE(f.sc_split,0) AS sc_split,
        COALESCE(f.pd_split,0) AS pd_split,
        COALESCE(f.mrp,0)      AS mrp

    FROM kapiva_orders_mmm.kapiva_metabase_freebie_discount_split f

    INNER JOIN (
        SELECT DISTINCT
            order_id,
            state_name,
            new_repeat
        FROM kapiva_orders_mmm.kapiva_d2c_orders
        WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30'
          AND LOWER(order_status)='delivered'
    ) d
        ON f.order_id=d.order_id

    WHERE f.order_date BETWEEN '2025-01-01' AND '2026-04-30'
),

final AS (

    SELECT

        "date",
        geo,

        -- LD SPLIT VARIABLES
        COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_DIAFREE_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_DIAFREE_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_DIAFREE_ALL_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_SHILAJIT_GOLD_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_SHILAJIT_GOLD_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_SHILAJIT_GOLD_ALL_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_HIMALAYA_SHILAJIT_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_HIMALAYA_SHILAJIT_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_HIMALAYA_SHILAJIT_ALL_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_CHOLEST_FIT_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_CHOLEST_FIT_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_CHOLEST_FIT_ALL_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_BPCARE_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_BPCARE_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='BP_Care' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='BP_Care' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_BPCARE_ALL_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_LIVERCARE_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_LIVERCARE_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_LIVERCARE_ALL_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_SHATAVARI_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_SHATAVARI_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Shatavari' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Shatavari' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_SHATAVARI_ALL_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_OTHERS_NEW_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0)*100 AS "GRP44_D2C_NMD_OTHERS_REPEAT_LD_SPLIT_PCT",
        COALESCE(SUM(CASE WHEN product_bucket='Others' THEN ld_split ELSE 0 END)/NULLIF(SUM(CASE WHEN product_bucket='Others' THEN mrp ELSE 0 END),0),0)*100 AS "GRP45_D2C_NMD_OTHERS_ALL_LD_SPLIT_PCT",

        
        /* ========================= CD SPLIT % ========================= */
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_DIAFREE_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_DIAFREE_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_DIAFREE_ALL_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_SHILAJIT_GOLD_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_SHILAJIT_GOLD_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_SHILAJIT_GOLD_ALL_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_HIMALAYA_SHILAJIT_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_HIMALAYA_SHILAJIT_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_HIMALAYA_SHILAJIT_ALL_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_CHOLEST_FIT_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_CHOLEST_FIT_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_CHOLEST_FIT_ALL_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_BPCARE_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_BPCARE_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_BPCARE_ALL_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_LIVERCARE_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_LIVERCARE_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_LIVERCARE_ALL_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_SHATAVARI_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_SHATAVARI_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_SHATAVARI_ALL_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_OTHERS_NEW_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP46_D2C_NMD_OTHERS_REPEAT_CD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP47_D2C_NMD_OTHERS_ALL_CD_SPLIT_PCT",


		/* ========================= SC SPLIT % ========================= */
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_DIAFREE_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_DIAFREE_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_DIAFREE_ALL_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_SHILAJIT_GOLD_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_SHILAJIT_GOLD_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_SHILAJIT_GOLD_ALL_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_HIMALAYA_SHILAJIT_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_HIMALAYA_SHILAJIT_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_HIMALAYA_SHILAJIT_ALL_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_CHOLEST_FIT_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_CHOLEST_FIT_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_CHOLEST_FIT_ALL_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_BPCARE_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_BPCARE_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_BPCARE_ALL_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_LIVERCARE_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_LIVERCARE_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_LIVERCARE_ALL_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_SHATAVARI_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_SHATAVARI_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_SHATAVARI_ALL_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_OTHERS_NEW_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP48_D2C_NMD_OTHERS_REPEAT_SC_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP49_D2C_NMD_OTHERS_ALL_SC_SPLIT_PCT",
		
		/* ========================= PD SPLIT % ========================= */
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_DIAFREE_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_DIAFREE_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_DIAFREE_ALL_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_SHILAJIT_GOLD_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_SHILAJIT_GOLD_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_SHILAJIT_GOLD_ALL_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_HIMALAYA_SHILAJIT_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_HIMALAYA_SHILAJIT_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_HIMALAYA_SHILAJIT_ALL_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_CHOLEST_FIT_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_CHOLEST_FIT_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_CHOLEST_FIT_ALL_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_BPCARE_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_BPCARE_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_BPCARE_ALL_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_LIVERCARE_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_LIVERCARE_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_LIVERCARE_ALL_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_SHATAVARI_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_SHATAVARI_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_SHATAVARI_ALL_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_OTHERS_NEW_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP50_D2C_NMD_OTHERS_REPEAT_PD_SPLIT_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP51_D2C_NMD_OTHERS_ALL_PD_SPLIT_PCT",
   
		
		/* ========================= TOTAL FREEBIE % ========================= */
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_DIAFREE_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_DIAFREE_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Dia_Free' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Dia_Free' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_DIAFREE_ALL_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_SHILAJIT_GOLD_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_SHILAJIT_GOLD_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_SHILAJIT_GOLD_ALL_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_HIMALAYA_SHILAJIT_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_HIMALAYA_SHILAJIT_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_HIMALAYA_SHILAJIT_ALL_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_CHOLEST_FIT_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_CHOLEST_FIT_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Cholest_Fit' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_CHOLEST_FIT_ALL_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_BPCARE_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_BPCARE_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='BP_Care' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='BP_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_BPCARE_ALL_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_LIVERCARE_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_LIVERCARE_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Liver_Care' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Liver_Care' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_LIVERCARE_ALL_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_SHATAVARI_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_SHATAVARI_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Shatavari' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Shatavari' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_SHATAVARI_ALL_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_OTHERS_NEW_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' AND new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP52_D2C_NMD_OTHERS_REPEAT_DISCOUNT_FREEBIE_PCT",
		COALESCE(SUM(CASE WHEN product_bucket='Others' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN product_bucket='Others' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP53_D2C_NMD_OTHERS_ALL_DISCOUNT_FREEBIE_PCT",		
		
		
		/* ========================= OVERALL VARIABLES ========================= */

        /* ---------- NEW ---------- */
        COALESCE(SUM(CASE WHEN new_repeat='NEW' THEN ld_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_NEW_LD_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='NEW' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_NEW_CD_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='NEW' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_NEW_SC_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='NEW' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_NEW_PD_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='NEW' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='NEW' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP55_D2C_NMD_NEW_DISCOUNT_FREEBIE_SPLIT",

        /* ---------- REPEAT ---------- */
        COALESCE(SUM(CASE WHEN new_repeat='REPEAT' THEN ld_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_REPEAT_LD_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='REPEAT' THEN cd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_REPEAT_CD_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='REPEAT' THEN sc_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_REPEAT_SC_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='REPEAT' THEN pd_split ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP54_D2C_NMD_REPEAT_PD_SPLIT",
        COALESCE(SUM(CASE WHEN new_repeat='REPEAT' THEN (ld_split + cd_split + sc_split + pd_split) ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='REPEAT' THEN mrp ELSE 0 END),0),0) * 100 AS "GRP55_D2C_NMD_REPEAT_DISCOUNT_FREEBIE_SPLIT",

        /* ---------- ALL ---------- */
        COALESCE(SUM(ld_split) / NULLIF(SUM(mrp),0),0) * 100 AS "GRP56_D2C_NMD_ALL_LD_SPLIT",
        COALESCE(SUM(cd_split) / NULLIF(SUM(mrp),0),0) * 100 AS "GRP56_D2C_NMD_ALL_CD_SPLIT",
        COALESCE(SUM(sc_split) / NULLIF(SUM(mrp),0),0) * 100 AS "GRP56_D2C_NMD_ALL_SC_SPLIT",
        COALESCE(SUM(pd_split) / NULLIF(SUM(mrp),0),0) * 100 AS "GRP56_D2C_NMD_ALL_PD_SPLIT",
        COALESCE(SUM(ld_split + cd_split + sc_split + pd_split) / NULLIF(SUM(mrp),0),0) * 100 AS "D2C_NMD_ALL_TOTAL_FREEBIE"
		
	FROM base
    WHERE geo IS NOT NULL
    GROUP BY "date", geo
	)
	
SELECT *
FROM FINAL
ORDER BY "date", geo
);


/*-------------------------------------------------------------------------*/
-- 23. FLIPKART MINUTES NATIONAL ORDERS TABLE (GRP 71)

CREATE TABLE kapiva_mrd.kapiva_flipkart_minutes_nogeo_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        order_date AS "date",
        universal_product_name,
        COALESCE(total_quantity,0) AS quantity
    FROM kapiva_orders_mmm.kapiva_metabase_flipkart_nr_orders
    WHERE portal = 'FK Minutes' AND order_date BETWEEN '2025-01-01' AND '2026-04-30'
),

mapped AS (
    SELECT
        "date",
        quantity,
        CASE
            WHEN LOWER(universal_product_name) LIKE '%dia free%' OR LOWER(universal_product_name) LIKE '%dia juice%' OR LOWER(universal_product_name) LIKE '%dia%' THEN 'Dia_Free'
            WHEN LOWER(universal_product_name) LIKE '%shilajit gold%' THEN 'Shilajit_Gold'
            WHEN LOWER(universal_product_name) LIKE '%himalaya shilajit%' OR LOWER(universal_product_name) LIKE '%shilajit energy%' OR LOWER(universal_product_name)='shilajit' OR LOWER(universal_product_name) LIKE '% shilajit%' THEN 'Himalaya_Shilajit'
            WHEN LOWER(universal_product_name) LIKE '%cholest fit%' THEN 'Cholest_Fit'
            WHEN LOWER(universal_product_name) LIKE '%bpcare%' OR LOWER(universal_product_name) LIKE '%bp care%' THEN 'BP_Care'
            WHEN LOWER(universal_product_name) LIKE '%livercare%' OR LOWER(universal_product_name) LIKE '%liver care%' THEN 'Liver_Care'
            WHEN LOWER(universal_product_name) LIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_bucket
    FROM base
),

final AS (
    SELECT
        "date",
        
        -- PRODUCT CATEGORY ORDERS
        SUM(CASE WHEN product_bucket='Dia_Free' THEN quantity ELSE 0 END) AS "GRP71_FKM_DIAFREE_ORDERS_NOGEO",
        SUM(CASE WHEN product_bucket='Shilajit_Gold' THEN quantity ELSE 0 END) AS "GRP71_FKM_SHILAJITGOLD_ORDERS_NOGEO",
        SUM(CASE WHEN product_bucket='Himalaya_Shilajit' THEN quantity ELSE 0 END) AS "GRP71_FKM_HIMALAYASHILAJIT_ORDERS_NOGEO",
        SUM(CASE WHEN product_bucket='Cholest_Fit' THEN quantity ELSE 0 END) AS "GRP71_FKM_CHOLESTFIT_ORDERS_NOGEO",
        SUM(CASE WHEN product_bucket='BP_Care' THEN quantity ELSE 0 END) AS "GRP71_FKM_BPCARE_ORDERS_NOGEO",
        SUM(CASE WHEN product_bucket='Liver_Care' THEN quantity ELSE 0 END) AS "GRP71_FKM_LIVERCARE_ORDERS_NOGEO",
        SUM(CASE WHEN product_bucket='Shatavari' THEN quantity ELSE 0 END) AS "GRP71_FKM_SHATAVARI_ORDERS_NOGEO",
        SUM(CASE WHEN product_bucket='Others' THEN quantity ELSE 0 END) AS "GRP71_FKM_OTHERS_ORDERS_NOGEO",

        -- TOTAL 
        SUM(quantity) AS "FKM_ALL_ORDERS_NOGEO"

    FROM mapped
    GROUP BY "date"
)
SELECT *
FROM final
ORDER BY "date"
);




/*-------------------------------------------------------------------------*/
-- 24. D2C PROMO ORDERS TABLE (GRP 72,73,74,75)

CREATE TABLE kapiva_mrd.kapiva_d2c_promo_orders_1stjan2025_30thapril2026 AS (

WITH base AS (
    SELECT
        order_date AS "date",
        order_id,
        state_name AS raw_geo,
        new_repeat,
        universal_product_name,
        orders,
        gross_value
    FROM kapiva_orders_mmm.kapiva_d2c_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30' AND order_status = 'DELIVERED' AND gross_value <= 2
),

mapped AS (
    SELECT
        "date",
        CASE
            WHEN raw_geo IS NULL OR TRIM(raw_geo)='' THEN 'IGNORE'
            WHEN raw_geo='Karnataka' THEN 'Karnataka'
            WHEN raw_geo IN ('Delhi','Uttarakhand','Haryana','Uttar Pradesh') THEN 'Delhi_UP_H'
            WHEN raw_geo IN ('Punjab','Himachal Pradesh','Jammu & Kashmir','Chandigarh') THEN 'PB_HP_JK'
            WHEN raw_geo IN ('Tamil Nadu','Pondicherry','Puducherry') THEN 'Tamil_Nadu'
            WHEN raw_geo IN ('Gujarat','Dadra and Nagar Haveli','Dadra And Nagar Haveli','Daman Diu','Daman & Diu') THEN 'Gujarat'
            WHEN raw_geo='West Bengal' THEN 'West_Bengal'
            WHEN raw_geo='Rajasthan' THEN 'Rajasthan'
            WHEN raw_geo='Kerala' THEN 'Kerala'
            WHEN LOWER(raw_geo) IN ('orissa','odisha') THEN 'Odisha'
            WHEN raw_geo IN ('Maharashtra','Goa') THEN 'Maha'
            WHEN raw_geo IN ('TELANGANA','Telangana','Andhra Pradesh','ANDHRA PRADESH') THEN 'APT'
            WHEN raw_geo IN ('Bihar','Jharkhand') THEN 'BiharJ'
            WHEN raw_geo IN ('Madhya Pradesh','Chhattisgarh') THEN 'MP'
            WHEN raw_geo IN ('Assam','Manipur','Arunachal Pradesh','Meghalaya','Nagaland','Tripura','Mizoram','Sikkim') THEN 'NE'
            ELSE 'IGNORE'
        END AS geo,

        new_repeat,

        CASE
            WHEN LOWER(universal_product_name) LIKE '%ghee%' THEN 'Ghee'
            WHEN LOWER(universal_product_name) LIKE '%kesar%' THEN 'Kesar'
            ELSE 'OtherPromo'
        END AS promo_bucket,

        orders
    FROM base
),

final AS (
    SELECT

        "date",
        geo,

        /* ========================= GHEE ========================= */
        SUM(CASE WHEN promo_bucket='Ghee' AND new_repeat='NEW' THEN orders ELSE 0 END) AS "GRP72_D2C_NMD_GHEE_NEW_ORDERS_PROMO",
        SUM(CASE WHEN promo_bucket='Ghee' AND new_repeat='REPEAT' THEN orders ELSE 0 END) AS "GRP73_D2C_NMD_GHEE_REPEAT_ORDERS_PROMO",
        SUM(CASE WHEN promo_bucket='Ghee' THEN orders ELSE 0 END) AS "GRP74_D2C_NMD_GHEE_ALL_ORDERS_PROMO",

        /* ========================= KESAR ========================= */
        SUM(CASE WHEN promo_bucket='Kesar' AND new_repeat='NEW' THEN orders ELSE 0 END) AS "GRP72_D2C_NMD_KESAR_NEW_ORDERS_PROMO",
        SUM(CASE WHEN promo_bucket='Kesar' AND new_repeat='REPEAT' THEN orders ELSE 0 END) AS "GRP73_D2C_NMD_KESAR_REPEAT_ORDERS_PROMO",
        SUM(CASE WHEN promo_bucket='Kesar' THEN orders ELSE 0 END) AS "GRP74_D2C_NMD_KESAR_ALL_ORDERS_PROMO",

        /* ========================= OTHER PROMO ========================= */
        SUM(CASE WHEN promo_bucket='OtherPromo' AND new_repeat='NEW' THEN orders ELSE 0 END) AS "GRP72_D2C_NMD_OTHERPROMO_NEW_ORDERS_PROMO",
        SUM(CASE WHEN promo_bucket='OtherPromo' AND new_repeat='REPEAT' THEN orders ELSE 0 END) AS "GRP73_D2C_NMD_OTHERPROMO_REPEAT_ORDERS_PROMO",
        SUM(CASE WHEN promo_bucket='OtherPromo' THEN orders ELSE 0 END) AS "GRP74_D2C_NMD_OTHERPROMO_ALL_ORDERS_PROMO",
        
        
        -- TOTAL 
        SUM(CASE WHEN promo_bucket IN ('Ghee','Kesar','OtherPromo') AND new_repeat='NEW' THEN orders ELSE 0 END) AS "GRP75_D2C_NMD_PROMO_ORDERS_NEW_ALL",
        SUM(CASE WHEN promo_bucket IN ('Ghee','Kesar','OtherPromo') AND new_repeat='REPEAT' THEN orders ELSE 0 END) AS "GRP75_D2C_NMD_PROMO_ORDERS_REPEAT_ALL",
        SUM(CASE WHEN promo_bucket IN ('Ghee','Kesar','OtherPromo') THEN orders ELSE 0 END) AS "D2C_NMD_PROMO_ORDERS_ALL"        

    FROM mapped
    WHERE geo <> 'IGNORE'
    GROUP BY 1,2
)

SELECT *
FROM final
ORDER BY "date", geo

);











