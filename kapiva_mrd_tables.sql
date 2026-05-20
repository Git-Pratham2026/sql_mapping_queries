/*------------- KAPIVA MRD --------------------*/
 
 
/*------------- CREATING SCHEMA  --------------------*/
 CREATE SCHEMA IF NOT EXISTS kapiva_mrd;
 
 
/*---------------------------------------------------------------------------------------------------------------------------------------------------------------*/
/*-------------------------------------------------------------ADS TABLES----------------------------------------------------------------------------------------*/
/*---------------------------------------------------------------------------------------------------------------------------------------------------------------*/


/*-------------------------------------------------------------------------*/
-- 1. CREATING GOOGLE SPENDS (GRP1, GRP2)
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026

CREATE TABLE kapiva_mrd.kapiva_google_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (
	SELECT campaign_date AS "date",
		   geo_state AS geo,
		   campaign_name,
		   campaign_type,
		   spend
	FROM kapiva_gads.kapiva_gads_cmp_geo
	WHERE geo_country = 'India'
	AND campaign_date BETWEEN '2025-01-01' AND '2026-03-31'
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
-- 2. META SPENDS TABLE  (GRP3, GRP4)
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_meta_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        region AS raw_geo,
        UPPER(TRIM(objective)) AS objective,
        campaign_name,
        spend
    FROM kapiva_fb_ads.kapiva_fb_cmp_geo
    WHERE country = 'IN'
      AND campaign_date BETWEEN '2025-01-01' AND '2026-03-31'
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
            WHEN raw_geo IN (
                'Assam','Meghalaya','Tripura','Arunachal Pradesh',
                'Manipur','Sikkim','Nagaland','Mizoram'
            ) THEN 'NE'
            ELSE 'Others'
        END AS geo,

        objective,
        campaign_name,
        spend,

        -- PRODUCT MAPPING 
        CASE
            WHEN campaign_name ILIKE '%diafree%' THEN 'Dia Free'
            WHEN campaign_name ILIKE '%shilajitgold%' OR campaign_name ILIKE '%sgold%' THEN 'Shilajit Gold'
            WHEN campaign_name ILIKE '%shilajit%' OR campaign_name ILIKE '%energy%' OR campaign_name ILIKE '%shilajitplusgummies%' THEN 'Himalaya Shilajit'
            WHEN campaign_name ILIKE '%cholestfit%' THEN 'Cholest Fit'
            WHEN campaign_name ILIKE '%bpcare%' THEN 'BP Care'
            WHEN campaign_name ILIKE '%livercare%' THEN 'Liver Care Juice'
            WHEN campaign_name ILIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        
		-- PRODUCT MAPPING
        CASE
            WHEN objective = 'OUTCOME_SALES' AND campaign_name ILIKE '%TOF_Diafree%' THEN 'TOF_Diafree'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name ILIKE '%TOF_shilajitgold%' OR campaign_name ILIKE '%TOF_sgold%') THEN 'TOF_ShilajitGold'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name ILIKE '%TOF_shilajit%' OR campaign_name ILIKE '%TOF_energy%' OR campaign_name ILIKE '%TOF_whey%' OR campaign_name ILIKE '%TOF_testofuel%') THEN 'TOF_HimalayaShilajit'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name ILIKE '%TOF%' THEN 'TOF_Others'
            
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name ILIKE '%NoCap_shilajitgold%' OR campaign_name ILIKE '%NoCap_sgold%') THEN 'NOCAP_ShilajitGold'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name ILIKE '%NoCap_shilajit%' OR campaign_name ILIKE '%Nocap_energy%' OR campaign_name ILIKE '%Nocap_whey%' OR campaign_name ILIKE '%Nocap_testofuel%' OR campaign_name ILIKE '%NoCap_shilajitplusgummies%' OR campaign_name ILIKE '%NoCap_energysips%' OR campaign_name ILIKE '%NoCap_energymix%') THEN 'NOCAP_HimalayaShilajit'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name ILIKE '%Nocap%' THEN 'NOCAP_Others'

            WHEN objective = 'OUTCOME_SALES' AND campaign_name ILIKE '%Retention%' THEN 'RETENTION'
            WHEN objective = 'OUTCOME_SALES' AND (campaign_name ILIKE '%DPA%' OR campaign_name ILIKE '%NDPA%' OR campaign_name ILIKE '%cataloguesales%') THEN 'DPA_CATALOGUE'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name ILIKE '%BOF%' THEN 'BOF'
            WHEN objective = 'OUTCOME_SALES' AND campaign_name ILIKE 'cap_%' THEN 'CAP'  
            
            ELSE 'Others'
        END AS campaign_category
    FROM base
),

aggregated AS (
    SELECT
        "date",
        geo,

        -- TOF VARIABLES
        SUM(CASE WHEN campaign_category = 'TOF_Diafree' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_DIAFREE",
        SUM(CASE WHEN campaign_category = 'TOF_ShilajitGold' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_SHILAJITGOLD",
        SUM(CASE WHEN campaign_category = 'TOF_HimalayaShilajit' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_HIMALAYASHILAJIT",
        SUM(CASE WHEN campaign_category = 'TOF_Others' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_TOF_OTHERS",

        SUM(CASE WHEN campaign_name ILIKE '%TOF%' THEN spend ELSE 0 END) AS "META_MD_CMP_OUTCOMESALES_TOF_ALL",

        -- NOCAP VARIABLES
        SUM(CASE WHEN campaign_category = 'NOCAP_HimalayaShilajit' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_NOCAP_HIMALAYASHILAJIT",
        SUM(CASE WHEN campaign_category = 'NOCAP_ShilajitGold' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_NOCAP_SHILAJITGOLD",
        SUM(CASE WHEN campaign_category = 'NOCAP_Others' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_NOCAP_OTHERS",

        SUM(CASE WHEN campaign_name ILIKE '%Nocap%' THEN spend ELSE 0 END) AS "META_MD_CMP_OUTCOMESALES_NOCAP_ALL",

        
        SUM(CASE WHEN campaign_category = 'RETENTION' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_RETENTION",
        SUM(CASE WHEN campaign_category = 'DPA_CATALOGUE' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_DPA_CATALOGUE",
        SUM(CASE WHEN campaign_category = 'CAP' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_CAP",
        SUM(CASE WHEN campaign_category = 'BOF' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OUTCOMESALES_BOF",
        SUM(CASE WHEN campaign_category = 'Others' THEN spend ELSE 0 END) AS "GRP3_META_MD_CMP_OTHERS",

        /* ================= PRODUCT LEVEL ================= */
        SUM(CASE WHEN product_category = 'Dia Free' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_DIAFREE",
        SUM(CASE WHEN product_category = 'Shilajit Gold' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_SHILAJITGOLD",
        SUM(CASE WHEN product_category = 'Himalaya Shilajit' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_HIMALAYASHILAJIT",
        SUM(CASE WHEN product_category = 'Cholest Fit' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_CHOLESTFIT",
        SUM(CASE WHEN product_category = 'BP Care' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_BPCARE",
        SUM(CASE WHEN product_category = 'Liver Care Juice' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_LIVERCARE",
        SUM(CASE WHEN product_category = 'Shatavari' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_SHATAVARI",
        SUM(CASE WHEN product_category = 'Others' THEN spend ELSE 0 END) AS "GRP4_META_MD_PRODUCT_OTHERS",

        SUM(spend) AS "META_MD_ALL"

    FROM mapped
    GROUP BY 1,2
)

SELECT *
FROM aggregated
ORDER BY "date", geo

);





/*-------------------------------------------------------------------------*/
-- 3. AMAZON SPENDS TABLE (AMAZON ADS TABLE) GRP5
-- DATE:- 20TH JAN 2025 TO 31ST MARCH 2026
 
CREATE TABLE kapiva_mrd.kapiva_amazon_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        total_cost AS spend,
        campaign_name
    FROM kapiva_other_ads.kapiva_amazon_ads_20jan2025_mar2026 kaajm  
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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026

CREATE TABLE kapiva_mrd.kapiva_blinkit_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT 
        campaign_date AS "Date",
        LOWER(campaign_name) AS campaign_name,

CASE 
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%hyderabad%','%andhra%','%telangana%']) THEN 'APT'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%mumbai%','%pune%','%maharashtra%','%goa%']) THEN 'Maha'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%bangalore%','%bengaluru%','%karnataka%']) THEN 'Karnataka'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%delhi%','%gurugram%','%gurgaon%','%noida%','%meerut%','%faridabad%','%lucknow%','%kanpur%','%uttar pradesh%','%uttarakhand%','%haryana%']) THEN 'Delhi_UP_H'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%chennai%','%tamil nadu%','%puducherry%']) THEN 'Tamil_Nadu'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%ahd%','%ahmedabad%','%gujarat%']) THEN 'Gujarat'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%kolkata%','%west bengal%']) THEN 'West_Bengal'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%chandigarh%','%ludhiana%','%punjab%','%himachal%','%jammu%','%kashmir%']) THEN 'PB_HP_JK'
    WHEN LOWER(campaign_name) ILIKE ANY (ARRAY['%rajasthan%','%jaipur%']) THEN 'Rajasthan'
END AS "Geo",

        CASE
            WHEN campaign_name ILIKE '%dia free%' THEN 'Dia Free'
            WHEN campaign_name ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
            WHEN campaign_name ILIKE '%shilajit%' THEN 'Himalaya Shilajit'
            WHEN campaign_name ILIKE '%cholest fit%' THEN 'Cholest Fit'
            WHEN campaign_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN campaign_name ILIKE '%liver care%' THEN 'Liver Care Juice'
            WHEN campaign_name ILIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,
        estimated_budget_consumed AS spend
    FROM kapiva_other_ads.kapiva_blinkit_ads_2025_mar2026
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-03-31'
    AND campaign_name NOT ILIKE ANY (ARRAY['%India%', '%tier1%','%tier 1%','%tier2%','%tier 2%','%pan india%','%pan%','%roc%','%rest of the cities%','%brand booster%','%Shilajit - Category - All%'])
 
),

aggregated AS (
    SELECT
        "Date",
        "Geo",

        SUM(CASE WHEN product_category = 'Others' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_OTHERS"

    FROM base
    WHERE "Geo" IS NOT NULL
    GROUP BY "Date", "Geo"
)

SELECT *
FROM aggregated
ORDER BY "Date", "Geo"

);




SELECT "Geo", ROUND(SUM("BLINKIT_MD_ALL")) FROM kapiva_mrd.kapiva_blinkit_spends_1stjan2025_31stmarch2026 kbsss
GROUP BY 1 ORDER BY 2 DESC;

SELECT ROUND(SUM("BLINKIT_MD_ALL")) FROM kapiva_mrd.kapiva_blinkit_spends_1stjan2025_31stmarch2026 kbsss
GROUP BY 1 ORDER BY 2 DESC;


/*-------------------------------------------------------------------------*/
-- 5. CRM-AFFILIATE-DOCT-HCT SPENDS TABLE (GRP7,GRP8,GRP9,GRP10)
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026

CREATE TABLE kapiva_mrd.kapiva_crm_aff_doc_hct_spends_1stjan2025_31stmarch2026 AS (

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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026
 
 
CREATE TABLE kapiva_mrd.kapiva_flipkart_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        spend,
        campaign_name
    FROM kapiva_other_ads.kapiva_flipkart_ads_jan2025_mar2026 kfajm 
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
-- DATE:- 2ND JAN 2025 TO 31ST MARCH 2026
 
CREATE TABLE kapiva_mrd.kapiva_influencer_spends_2ndjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT
        campaign_date::date AS "date",
        cost AS spend,
        product
    FROM kapiva_other_ads.kapiva_influencer_spends_2025_mar2026 kism 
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
-- 8. INSTAMART SPENDS TABLE  GRP 13
-- DATE:- 2ND JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_instamart_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (

    SELECT
        campaign_date AS "date",
        total_budget_burnt AS spend,
        product_name
    FROM kapiva_other_ads.kapiva_instamart_spends_2025_mar2026

),

mapped AS (
    SELECT
        "date",
        spend,

        CASE
            WHEN COALESCE(product_name,'') ILIKE '%DIA FREE%' THEN 'DIAFREE'
            WHEN COALESCE(product_name,'') ILIKE '%SHILAJIT GOLD%' THEN 'SHILAJITGOLD'
            WHEN COALESCE(product_name,'') ILIKE '%ENERGY%' OR COALESCE(product_name,'') ILIKE '%HIMALAYAN SHILAJIT%' OR COALESCE(product_name,'') ILIKE '%HIMALAYA SHILAJIT%' OR COALESCE(product_name,'') ILIKE '%SHILAJIT%' THEN 'HIMALAYASHILAJIT'
            WHEN COALESCE(product_name,'') ILIKE '%BP CARE%' THEN 'BPCARE'
            ELSE 'OTHERS'
        END AS product_mapping

    FROM base

),

aggregated AS (

    SELECT
        "date",

        SUM(CASE WHEN product_mapping = 'DIAFREE' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_DIAFREE_NATIONAL",
        SUM(CASE WHEN product_mapping = 'SHILAJITGOLD' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_SHILAJITGOLD_NATIONAL",
        SUM(CASE WHEN product_mapping = 'HIMALAYASHILAJIT' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_HIMALAYASHILAJIT_NATIONAL",
        SUM(CASE WHEN product_mapping = 'BPCARE' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_BPCARE_NATIONAL",
        SUM(CASE WHEN product_mapping = 'OTHERS' THEN spend ELSE 0 END) AS "GRP13_INSTAMART_MD_OTHERS_NATIONAL",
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
-- DATE:- 2ND JAN 2025 TO 31ST MARCH 2026 
 
CREATE TABLE kapiva_mrd.kapiva_zepto_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT
        campaign_date AS "date",
        spends AS spend,
        universal_product_name
    FROM kapiva_other_ads.kapiva_zepto_spends_2025_mar2026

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
-- DATE:- 1ST FEB 2025 TO 31ST AUG 2025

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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_amazon_orders_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT 
        order_date::date AS "date",
        ship_state AS geo,
        product_name AS product,
        quantity AS orders
    FROM kapiva_orders_mmm.kapiva_amazon_orders
    WHERE ship_country = 'IN' AND order_date BETWEEN '2025-01-01' AND '2026-03-31'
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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_amazon_vendors_orders_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT 
        order_date::date AS "date",
        product_title AS product,
        ordered_units AS orders
    FROM kapiva_orders_mmm.kapiva_amazon_vendor_jan2025_march2026 kavjm 
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31' AND ordered_revenue > 0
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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026

CREATE TABLE kapiva_mrd.kapiva_blinkit_zepto_instamart_orders_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        shipping_city AS city_name,
        channel_name,
        product_title AS product,
        quantity
    FROM kapiva_orders_mmm.kapiva_blinkit_zepto_instamart_orders_jan2025_march2026
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31' AND gross_sale_value > 0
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
ORDER BY "date", "geo"
);



/*-------------------------------------------------------------------------*/
-- 14. FLIPKART MARKETPLACE ORDERS TABLE  GRP 22
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_flipkart_orders_1stjan2025_31stmar2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        TRIM(delivery_state) AS geo,
        universal_product_name AS product,
        item_quantity AS orders
    FROM kapiva_orders_mmm.kapiva_flipkart_orders_jan2025_mar2026
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_flipkart_alpha_orders_1stjan2025_31stmar2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        product_name AS product,
        net_quantity AS orders
    FROM kapiva_orders_mmm.kapiva_flipkart_alpha_orders kfao 
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_d2c_orders_1stjan2025_31stmar2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        state_name AS geo,
        universal_product_name AS product,
        new_repeat,
        gross_value,
        orders
    FROM kapiva_orders_mmm.kapiva_d2c_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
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
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_offline_orders_1stjan2025_31stmar2026 AS (

WITH base AS (
    SELECT 
        order_date AS "date",
        state AS "geo",
        products,
        qty_unit AS orders
    FROM kapiva_orders_mmm.kapiva_offline_orders_2025_mar2026
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
    AND price!=0
),

mapped AS (
	SELECT 
		"date",
		
		/* -------- GEO MAPPING -------- */
		CASE
			WHEN geo IN ('Karnataka','KARNATAKA','Karnataka-Bangalore','Rest of Karnataka') THEN 'Karnataka'
            WHEN geo IN ('Delhi','DELHI','Delhi Ncr','UTTARAKHAND','Uttarakhand','Uttrakhand','Haryana','HARYANA','हरियाणा','Uttar Pradesh','UTTAR PRADESH','UttarPradesh','Lucknow-UP') THEN 'Delhi_UP_H' 
            WHEN geo IN ('Punjab','PUNJAB','Himachal Pradesh','HIMACHAL PRADESH','Jammu & Kashmir','Jammu and Kashmir','jammu & Kashmir','JAMMU AND KASHMIR','Chandigarh','Chandhigrah','CHANDIGARH') THEN 'PB_HP_JK'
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
ORDER BY "date", "geo"
);



/*-------------------------------------------------------------------------*/
-- 18. BLINKIT NATIONAL TABLE GRP 33
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_blinkit_national_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (
    SELECT
        campaign_date AS "Date",

        CASE
            WHEN campaign_name ILIKE '%dia free%' OR campaign_name ILIKE '%dia%' THEN 'Dia Free'
            WHEN campaign_name ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
            WHEN campaign_name ILIKE '%shilajit%' OR campaign_name ILIKE '%himalayan%' OR campaign_name ILIKE '%energy%' THEN 'Himalaya Shilajit'
            WHEN campaign_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN campaign_name ILIKE '%cholest fit%' THEN 'Cholest Fit'
            WHEN campaign_name ILIKE '%shatavari%' THEN 'Shatavari'
            WHEN campaign_name ILIKE '%liver care%' OR campaign_name ILIKE '%liver detox%' THEN 'Liver Care Juice'
            ELSE 'Others'
        END AS product_category,
        
case
	when campaign_name ilike '%faridabad%' and campaign_name ilike '%meerut%' then 'haryana'
	when campaign_name ilike '%bangalore%' or campaign_name ilike '%bengaluru%' then 'karnataka'
	when campaign_name ilike '%delhi%' then 'delhi'
	when campaign_name ilike '%faridabad%' then 'haryana'
	when campaign_name ilike '%gurugram%' then 'delhi'
	when campaign_name ilike '%hyderabad%' then 'andhra pradesh'
	when campaign_name ilike '%jaipur%' then 'rajasthan'
	when campaign_name ilike '%kolkata%' then 'west bengal'
	when campaign_name ilike '%lucknow%' or campaign_name ilike '%kanpur%' or campaign_name ilike '%meerut%' then 'uttar pradesh'
	when campaign_name ilike '%mumbai%' then 'maharashtra'
	when campaign_name ilike '%pune%' then 'maharashtra'
	when campaign_name ilike '%noida%' then 'delhi'
	when campaign_name ilike '%chandigarh%' or campaign_name ilike '%ludhiana%' then 'punjab'
	when campaign_name ilike '%chennai%' then 'tamil nadu'
	else 'India'
END AS "geo",
        estimated_budget_consumed AS spend
    FROM kapiva_other_ads.kapiva_blinkit_ads_2025_mar2026
    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-03-31'
),

final AS (
    SELECT
        "Date",

        SUM(CASE WHEN product_category = 'Dia Free' AND "geo"= 'India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_DIAFREE_NATIONAL",
        SUM(CASE WHEN product_category = 'Shilajit Gold' AND "geo"= 'India'  THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_SHILAJITGOLD_NATIONAL",
        SUM(CASE WHEN product_category = 'Himalaya Shilajit' AND "geo"= 'India' THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_HIMALAYASHILAJIT_NATIONAL",
        SUM(CASE WHEN product_category = 'BP Care' AND "geo"= 'India'  THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_BPCARE_NATIONAL",
        SUM(CASE WHEN product_category = 'Cholest Fit' AND "geo"= 'India'  THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_CHOLESTFIT_NATIONAL",
        SUM(CASE WHEN product_category = 'Shatavari' AND "geo"= 'India'  THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_SHATAVARI_NATIONAL",
        SUM(CASE WHEN product_category = 'Liver Care Juice' AND "geo"= 'India'  THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_LIVERCARE_NATIONAL",
        SUM(CASE WHEN product_category = 'Others' AND "geo"= 'India'  THEN spend ELSE 0 END) AS "GRP6_BLINKIT_MD_OTHERS_NATIONAL",

        SUM(CASE WHEN "geo"= 'India' THEN spend ELSE 0 END) AS "BLINKIT_MD_ALL_NATIONAL"

    FROM base
    GROUP BY "Date"
)

SELECT *
FROM final
ORDER BY "Date"

);


CREATE TABLE kapiva_mrd.kapiva_blinkit_national_spends_1stjan2025_31stmarch2026 AS (

WITH base AS (

    SELECT
        campaign_date AS "Date",

        /* ---------------- PRODUCT MAPPING ---------------- */
CASE

    /* ---------- DIA FREE ---------- */
    WHEN LOWER(campaign_name) LIKE '%dia free%'
        THEN 'Dia Free'

    /* ---------- SHILAJIT GOLD ---------- */
    WHEN LOWER(campaign_name) LIKE '%shilajit gold %'
      OR LOWER(campaign_name) LIKE '%shilajitgold%'
        THEN 'Shilajit Gold'

    /* ---------- BP CARE ---------- */
    WHEN LOWER(campaign_name) LIKE '%bp care-%'
      OR LOWER(campaign_name) LIKE '%bpcare%'
      OR LOWER(campaign_name) LIKE '%bp-care%'
        THEN 'BP Care'

    /* ---------- CHOLEST FIT ---------- */
    WHEN LOWER(campaign_name) LIKE '%cholest fit %'
      OR LOWER(campaign_name) LIKE '%cholestfit%'
      OR LOWER(campaign_name) LIKE '%cholest-fit%'
        THEN 'Cholest Fit'

    /* ---------- SHATAVARI ---------- */
    WHEN LOWER(campaign_name) LIKE '%shatavari%'
        THEN 'Shatavari'

    /* ---------- LIVER CARE ---------- */
    WHEN LOWER(campaign_name) LIKE '%liver care-%'
      OR LOWER(campaign_name) LIKE '%livercare%'
      OR LOWER(campaign_name) LIKE '%liver-care%'
      OR LOWER(campaign_name) LIKE '%liver detox%'
        THEN 'Liver Care Juice'

    /* ---------- HIMALAYA SHILAJIT ---------- */
    WHEN LOWER(campaign_name) LIKE '%shilajit%'
      OR LOWER(campaign_name) LIKE '%himalayan%'
      OR LOWER(campaign_name) LIKE '%energy%'
        THEN 'Himalaya Shilajit'

    ELSE 'Others'

END AS product_category,

        /* ---------------- GEO MAPPING ---------------- */
        /* PAN INDIA SHOULD ALWAYS TAKE PRIORITY */

CASE

    WHEN LOWER(campaign_name) LIKE '%pan india%'
      OR LOWER(campaign_name) LIKE '%pan-india%'
      OR LOWER(campaign_name) LIKE '%all india%'
        THEN 'India'

    WHEN LOWER(campaign_name) LIKE '%bangalore%'
      OR LOWER(campaign_name) LIKE '%bengaluru%'
        THEN 'karnataka'

    WHEN LOWER(campaign_name) LIKE '%delhi%'
      OR LOWER(campaign_name) LIKE '%gurugram%'
      OR LOWER(campaign_name) LIKE '%gurgaon%'
      OR LOWER(campaign_name) LIKE '%noida%'
        THEN 'delhi'

    WHEN LOWER(campaign_name) LIKE '%faridabad%'
        THEN 'haryana'

    WHEN LOWER(campaign_name) LIKE '%hyderabad%'
        THEN 'andhra pradesh'

    WHEN LOWER(campaign_name) LIKE '%jaipur%'
        THEN 'rajasthan'

    WHEN LOWER(campaign_name) LIKE '%kolkata%'
        THEN 'west bengal'

    WHEN LOWER(campaign_name) LIKE '%lucknow%'
      OR LOWER(campaign_name) LIKE '%kanpur%'
      OR LOWER(campaign_name) LIKE '%meerut%'
        THEN 'uttar pradesh'

    WHEN LOWER(campaign_name) LIKE '%mumbai%'
      OR LOWER(campaign_name) LIKE '%pune%'
        THEN 'maharashtra'

    WHEN LOWER(campaign_name) LIKE '%chandigarh%'
      OR LOWER(campaign_name) LIKE '%ludhiana%'
        THEN 'punjab'

    WHEN LOWER(campaign_name) LIKE '%chennai%'
        THEN 'tamil nadu'

    ELSE 'India'

END AS "geo",

        estimated_budget_consumed AS spend

    FROM kapiva_other_ads.kapiva_blinkit_ads_2025_mar2026

    WHERE campaign_date BETWEEN '2025-01-01' AND '2026-03-31'
),

final AS (

    SELECT

        "Date",

        /* ---------------- NATIONAL VARIABLES ---------------- */

        SUM(
            CASE
                WHEN product_category = 'Dia Free'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_DIAFREE_NATIONAL",

        SUM(
            CASE
                WHEN product_category = 'Shilajit Gold'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_SHILAJITGOLD_NATIONAL",

        SUM(
            CASE
                WHEN product_category = 'Himalaya Shilajit'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_HIMALAYASHILAJIT_NATIONAL",

        SUM(
            CASE
                WHEN product_category = 'BP Care'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_BPCARE_NATIONAL",

        SUM(
            CASE
                WHEN product_category = 'Cholest Fit'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_CHOLESTFIT_NATIONAL",

        SUM(
            CASE
                WHEN product_category = 'Shatavari'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_SHATAVARI_NATIONAL",

        SUM(
            CASE
                WHEN product_category = 'Liver Care Juice'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_LIVERCARE_NATIONAL",

        SUM(
            CASE
                WHEN product_category = 'Others'
                 AND "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "GRP6_BLINKIT_MD_OTHERS_NATIONAL",

        /* ---------------- TOTAL NATIONAL ---------------- */

        SUM(
            CASE
                WHEN "geo" = 'India'
                THEN spend
                ELSE 0
            END
        ) AS "BLINKIT_MD_ALL_NATIONAL"

    FROM base

    GROUP BY "Date"
)

SELECT *
FROM final
ORDER BY "Date"

);
/*-------------------------------------------------------------------------*/
-- 19. D2C DISCOUNT % TABLE (GRP 33,34,35,36)
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026

CREATE TABLE kapiva_mrd.kapiva_d2c_discount_orders_1stjan2025_31stmar2026 AS (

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
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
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



/*-------------------------------------------------------------------------*/
-- 20. D2C PROMOTIONAL DISCOUNT % ORDER LEVEL TABLE (GRP 37,38,39,40)
-- DATE:- 1ST JAN 2025 TO 31ST MARCH 2026


CREATE TABLE kapiva_mrd.kapiva_d2c_promo_pct_orders_1stjan2025_31stmar2026 AS (

WITH base AS (

    SELECT
        order_id,
        order_date AS "date",
        state_name AS raw_geo,
        universal_product_name,
        new_repeat,
        COALESCE(discount,0) AS discount,
        COALESCE(net_revenue,0) AS net_revenue,
        COALESCE(gross_value,0) AS gross_value

    FROM kapiva_orders_mmm.kapiva_d2c_orders

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
      AND order_status = 'DELIVERED'

),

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
            WHEN raw_geo IN ('Assam','Manipur','Arunachal Pradesh','Meghalaya','Nagaland','Tripura','Mizoram','Sikkim') THEN 'NE'
            ELSE 'IGNORE'
        END AS geo,

        new_repeat,
        universal_product_name,
        discount,
        gross_value,

        /* ---------------- MRP ---------------- */
        (COALESCE(gross_value,0) + COALESCE(discount,0)) AS mrp,

        /* ---------------- PROMO TYPE ---------------- */

        CASE
            WHEN LOWER(universal_product_name) LIKE '%ghee%' AND COALESCE(gross_value,0) <= 2 THEN 'FREEGHEE'
            WHEN LOWER(universal_product_name) LIKE '%kesar%' AND COALESCE(gross_value,0) <= 2 THEN 'FREEKESAR'
            WHEN COALESCE(gross_value,0) <= 2
                 AND (LOWER(universal_product_name) NOT LIKE '%ghee%'
                 OR LOWER(universal_product_name) NOT LIKE '%kesar%') THEN 'OTHERPROMO'
            ELSE NULL
        END AS promo_type

    FROM base

),

cleaned AS (

    SELECT *
    FROM mapped
    WHERE geo <> 'IGNORE'

),

order_level AS (

    SELECT

        order_id,
        "date",
        geo,
        new_repeat,

        MAX(CASE WHEN promo_type = 'FREEGHEE' THEN 1 ELSE 0 END) AS freeghee_flag,
        MAX(CASE WHEN promo_type = 'FREEKESAR' THEN 1 ELSE 0 END) AS freekesar_flag,
        MAX(CASE WHEN promo_type = 'OTHERPROMO' THEN 1 ELSE 0 END) AS otherpromo_flag,

        SUM(discount) AS order_discount,
        SUM(mrp) AS order_mrp

    FROM cleaned

    GROUP BY 1,2,3,4

),

final AS (

    SELECT

        "date",
        geo,

        /* ---------------- FREEGHEE ---------------- */
        COALESCE(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP37_D2C_FREEGHEE_NEW_PROMO_PCT",
        COALESCE(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freeghee_flag=1 AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP38_D2C_FREEGHEE_REPEAT_PROMO_PCT",
        COALESCE(SUM(CASE WHEN freeghee_flag=1 THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freeghee_flag=1 THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP39_D2C_FREEGHEE_PROMO_PCT",

        /* ---------------- FREEKESAR ---------------- */
        COALESCE(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP37_D2C_FREEKESAR_NEW_PROMO_PCT",
        COALESCE(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freekesar_flag=1 AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP38_D2C_FREEKESAR_REPEAT_PROMO_PCT",
        COALESCE(SUM(CASE WHEN freekesar_flag=1 THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN freekesar_flag=1 THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP39_D2C_FREEKESAR_PROMO_PCT",

        /* ---------------- OTHERPROMO ---------------- */
        COALESCE(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP37_D2C_OTHERPROMO_NEW_PROMO_PCT",
        COALESCE(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN otherpromo_flag=1 AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP38_D2C_OTHERPROMO_REPEAT_PROMO_PCT",
        COALESCE(SUM(CASE WHEN otherpromo_flag=1 THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN otherpromo_flag=1 THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP39_D2C_OTHERPROMO_PROMO_PCT",

        /* ---------------- TOTAL PROMO ---------------- */
        COALESCE(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='NEW' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='NEW' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP40_D2C_NEW_ALL_PROMO_PCT",
        COALESCE(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='REPEAT' THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) AND new_repeat='REPEAT' THEN order_mrp ELSE 0 END),0),0)*100 AS "GRP40_D2C_REPEAT_ALL_PROMO_PCT",
        COALESCE(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) THEN order_discount ELSE 0 END)/NULLIF(SUM(CASE WHEN (freeghee_flag=1 OR freekesar_flag=1 OR otherpromo_flag=1) THEN order_mrp ELSE 0 END),0),0)*100 AS "D2C_ALL_PROMO_PCT"

    FROM order_level
    GROUP BY 1,2

)

SELECT *
FROM final
ORDER BY "date", geo

);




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

CREATE TABLE kapiva_mrd.kapiva_d2c_savings_pct_orders_1stjan2025_31stmar2026 AS (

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

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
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
        COALESCE(SUM(CASE WHEN new_repeat='NEW' THEN order_discount ELSE 0 END) / NULLIF( SUM(CASE WHEN new_repeat='NEW' THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP43_D2C_NEW_ALL_SAVINGS_PCT",
        COALESCE(SUM(CASE WHEN new_repeat='REPEAT' THEN order_discount ELSE 0 END) / NULLIF(SUM(CASE WHEN new_repeat='REPEAT' THEN order_gross_value ELSE 0 END),0),0) * 100 AS "GRP43_D2C_REPEAT_ALL_SAVINGS_PCT",
        COALESCE(SUM(order_discount) /NULLIF(SUM(order_gross_value),0),0) * 100 AS "D2C_ALL_SAVINGS_PCT"
    FROM order_level
    GROUP BY 1,2

)

SELECT *
FROM final
ORDER BY "date", geo

);


