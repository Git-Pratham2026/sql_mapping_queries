WITH step1 AS (
  SELECT 
    COALESCE(d1."Date", d2."Date") AS date,
    COALESCE(d1."Geo", d2."Geo") AS region,
    COALESCE(d1.Meta_Calcium_Complex, 0) AS Meta_Calcium_Complex,
    COALESCE(d1.Meta_Multi_Product, 0) AS Meta_Multi_Product,
    COALESCE(d1.Meta_Joint_Support, 0) AS Meta_Joint_Support,
    COALESCE(d1.Meta_Ayurvedic, 0) AS Meta_Ayurvedic,
    COALESCE(d1.Meta_Omega_3_Fish_Oil, 0) AS Meta_Omega_3_Fish_Oil,
    COALESCE(d1.Meta_unmapped, 0) AS Meta_unmapped,
    COALESCE(d2.Google_Joint_Support_regional, 0) AS Google_Joint_Support_regional,
    COALESCE(d2.Google_unmapped_cmp_grp_regional, 0) AS Google_unmapped_cmp_grp_regional
  FROM DS1 d1
  FULL OUTER JOIN DS2 d2 
    ON d1."Date" = d2."Date" AND d1."Geo" = d2."Geo"
),

step2 AS (
  SELECT
    COALESCE(s1.date, d3."Date") AS date,
    COALESCE(s1.region, d3."Geo") AS region,
    s1.Meta_Calcium_Complex,
    s1.Meta_Multi_Product,
    s1.Meta_Joint_Support,
    s1.Meta_Ayurvedic,
    s1.Meta_Omega_3_Fish_Oil,
    s1.Meta_unmapped,
    s1.Google_Joint_Support_regional,
    s1.Google_unmapped_cmp_grp_regional,
    COALESCE(d3.Google_Perf_Max_regional, 0) AS Google_Perf_Max_regional,
    COALESCE(d3.Google_unmapped_cmp_type_regional, 0) AS Google_unmapped_cmp_type_regional
  FROM step1 s1
  FULL OUTER JOIN DS3 d3
    ON s1.date = d3."Date" AND s1.region = d3."Geo"
),

step3 AS (
  SELECT
    COALESCE(s2.date, d4."Date") AS date,
    COALESCE(s2.region, d4."Geo") AS region,
    s2.Meta_Calcium_Complex,
    s2.Meta_Multi_Product,
    s2.Meta_Joint_Support,
    s2.Meta_Ayurvedic,
    s2.Meta_Omega_3_Fish_Oil,
    s2.Meta_unmapped,
    s2.Google_Joint_Support_regional,
    s2.Google_unmapped_cmp_grp_regional,
    s2.Google_Perf_Max_regional,
    s2.Google_unmapped_cmp_type_regional,
    COALESCE(d4.amzn_orders_Calcium_Complex, 0) AS amzn_orders_Calcium_Complex,
    COALESCE(d4.amzn_orders_Multi_Product, 0) AS amzn_orders_Multi_Product,
    COALESCE(d4.amzn_orders_Joint_Support, 0) AS amzn_orders_Joint_Support,
    COALESCE(d4.amzn_orders_Ayurvedic, 0) AS amzn_orders_Ayurvedic,
    COALESCE(d4.amzn_orders_Omega_3_Fish_Oil, 0) AS amzn_orders_Omega_3_Fish_Oil,
    COALESCE(d4.amzn_orders_unmapped, 0) AS amzn_orders_unmapped
  FROM step2 s2
  FULL OUTER JOIN DS4 d4
    ON s2.date = d4."Date" AND s2.region = d4."Geo"
),

step4 AS (
  SELECT
    COALESCE(s3.date, d5."Date") AS date,
    COALESCE(s3.region, d5."Geo") AS region,
    s3.Meta_Calcium_Complex,
    s3.Meta_Multi_Product,
    s3.Meta_Joint_Support,
    s3.Meta_Ayurvedic,
    s3.Meta_Omega_3_Fish_Oil,
    s3.Meta_unmapped,
    s3.Google_Joint_Support_regional,
    s3.Google_unmapped_cmp_grp_regional,
    s3.Google_Perf_Max_regional,
    s3.Google_unmapped_cmp_type_regional,
    s3.amzn_orders_Calcium_Complex,
    s3.amzn_orders_Multi_Product,
    s3.amzn_orders_Joint_Support,
    s3.amzn_orders_Ayurvedic,
    s3.amzn_orders_Omega_3_Fish_Oil,
    s3.amzn_orders_unmapped,
    COALESCE(d5.d2c_orders_Calcium_Complex, 0) AS d2c_orders_count_Calcium_Complex,
    COALESCE(d5.d2c_orders_Multi_Product, 0) AS d2c_orders_count_Multi_Product,
    COALESCE(d5.d2c_orders_Joint_Support, 0) AS d2c_orders_count_Joint_Support,
    COALESCE(d5.d2c_orders_Ayurvedic, 0) AS d2c_orders_count_Ayurvedic,
    COALESCE(d5.d2c_orders_Omega_3_Fish_Oil, 0) AS d2c_orders_count_Omega_3_Fish_Oil,
    COALESCE(d5.d2c_orders_unmapped, 0) AS d2c_orders_count_unmapped
  FROM step3 s3
  FULL OUTER JOIN DS5 d5
    ON s3.date = d5."Date" AND s3.region = d5."Geo"
),

step5 AS (
  SELECT
    COALESCE(s4.date, d6."Date") AS date,
    COALESCE(s4.region, d6."Geo") AS region,
    s4.Meta_Calcium_Complex,
    s4.Meta_Multi_Product,
    s4.Meta_Joint_Support,
    s4.Meta_Ayurvedic,
    s4.Meta_Omega_3_Fish_Oil,
    s4.Meta_unmapped,
    s4.Google_Joint_Support_regional,
    s4.Google_unmapped_cmp_grp_regional,
    s4.Google_Perf_Max_regional,
    s4.Google_unmapped_cmp_type_regional,
    s4.amzn_orders_Calcium_Complex,
    s4.amzn_orders_Multi_Product,
    s4.amzn_orders_Joint_Support,
    s4.amzn_orders_Ayurvedic,
    s4.amzn_orders_Omega_3_Fish_Oil,
    s4.amzn_orders_unmapped,
    s4.d2c_orders_count_Calcium_Complex,
    s4.d2c_orders_count_Multi_Product,
    s4.d2c_orders_count_Joint_Support,
    s4.d2c_orders_count_Ayurvedic,
    s4.d2c_orders_count_Omega_3_Fish_Oil,
    s4.d2c_orders_count_unmapped,
    COALESCE(d6.d2c_orders_Calcium_Complex, 0) AS d2c_gross_sales_Calcium_Complex,
    COALESCE(d6.d2c_orders_Multi_Product, 0) AS d2c_gross_sales_Multi_Product,
    COALESCE(d6.d2c_orders_Joint_Support, 0) AS d2c_gross_sales_Joint_Support,
    COALESCE(d6.d2c_orders_Ayurvedic, 0) AS d2c_gross_sales_Ayurvedic,
    COALESCE(d6.d2c_orders_Omega_3_Fish_Oil, 0) AS d2c_gross_sales_Omega_3_Fish_Oil,
    COALESCE(d6.d2c_orders_unmapped, 0) AS d2c_gross_sales_unmapped
  FROM step4 s4
  FULL OUTER JOIN DS6 d6
    ON s4.date = d6."Date" AND s4.region = d6."Geo"
),

step6 AS (
  SELECT
    COALESCE(s5.date, d7."Date") AS date,
    COALESCE(s5.region, d7."Geo") AS region,
    s5.Meta_Calcium_Complex,
    s5.Meta_Multi_Product,
    s5.Meta_Joint_Support,
    s5.Meta_Ayurvedic,
    s5.Meta_Omega_3_Fish_Oil,
    s5.Meta_unmapped,
    s5.Google_Joint_Support_regional,
    s5.Google_unmapped_cmp_grp_regional,
    s5.Google_Perf_Max_regional,
    s5.Google_unmapped_cmp_type_regional,
    s5.amzn_orders_Calcium_Complex,
    s5.amzn_orders_Multi_Product,
    s5.amzn_orders_Joint_Support,
    s5.amzn_orders_Ayurvedic,
    s5.amzn_orders_Omega_3_Fish_Oil,
    s5.amzn_orders_unmapped,
    s5.d2c_orders_count_Calcium_Complex,
    s5.d2c_orders_count_Multi_Product,
    s5.d2c_orders_count_Joint_Support,
    s5.d2c_orders_count_Ayurvedic,
    s5.d2c_orders_count_Omega_3_Fish_Oil,
    s5.d2c_orders_count_unmapped,
    s5.d2c_gross_sales_Calcium_Complex,
    s5.d2c_gross_sales_Multi_Product,
    s5.d2c_gross_sales_Joint_Support,
    s5.d2c_gross_sales_Ayurvedic,
    s5.d2c_gross_sales_Omega_3_Fish_Oil,
    s5.d2c_gross_sales_unmapped,
    COALESCE(d7.d2c_orders_Calcium_Complex, 0) AS d2c_net_sales_Calcium_Complex,
    COALESCE(d7.d2c_orders_Multi_Product, 0) AS d2c_net_sales_Multi_Product,
    COALESCE(d7.d2c_orders_Joint_Support, 0) AS d2c_net_sales_Joint_Support,
    COALESCE(d7.d2c_orders_Ayurvedic, 0) AS d2c_net_sales_Ayurvedic,
    COALESCE(d7.d2c_orders_Omega_3_Fish_Oil, 0) AS d2c_net_sales_Omega_3_Fish_Oil,
    COALESCE(d7.d2c_orders_unmapped, 0) AS d2c_net_sales_unmapped
  FROM step5 s5
  FULL OUTER JOIN DS7 d7
    ON s5.date = d7."Date" AND s5.region = d7."Geo"
),

step7 AS (
  SELECT
    COALESCE(s6.date, d8."Date") AS date,
    s6.region,
    s6.Meta_Calcium_Complex,
    s6.Meta_Multi_Product,
    s6.Meta_Joint_Support,
    s6.Meta_Ayurvedic,
    s6.Meta_Omega_3_Fish_Oil,
    s6.Meta_unmapped,
    s6.Google_Joint_Support_regional,
    s6.Google_unmapped_cmp_grp_regional,
    s6.Google_Perf_Max_regional,
    s6.Google_unmapped_cmp_type_regional,
    s6.amzn_orders_Calcium_Complex,
    s6.amzn_orders_Multi_Product,
    s6.amzn_orders_Joint_Support,
    s6.amzn_orders_Ayurvedic,
    s6.amzn_orders_Omega_3_Fish_Oil,
    s6.amzn_orders_unmapped,
    s6.d2c_orders_count_Calcium_Complex,
    s6.d2c_orders_count_Multi_Product,
    s6.d2c_orders_count_Joint_Support,
    s6.d2c_orders_count_Ayurvedic,
    s6.d2c_orders_count_Omega_3_Fish_Oil,
    s6.d2c_orders_count_unmapped,
    s6.d2c_gross_sales_Calcium_Complex,
    s6.d2c_gross_sales_Multi_Product,
    s6.d2c_gross_sales_Joint_Support,
    s6.d2c_gross_sales_Ayurvedic,
    s6.d2c_gross_sales_Omega_3_Fish_Oil,
    s6.d2c_gross_sales_unmapped,
    s6.d2c_net_sales_Calcium_Complex,
    s6.d2c_net_sales_Multi_Product,
    s6.d2c_net_sales_Joint_Support,
    s6.d2c_net_sales_Ayurvedic,
    s6.d2c_net_sales_Omega_3_Fish_Oil,
    s6.d2c_net_sales_unmapped,
    COALESCE(d8.Google_Joint_Support_national, 0) AS Google_Joint_Support_national,
    COALESCE(d8.Google_unmapped_cmp_grp_national, 0) AS Google_unmapped_cmp_grp_national
  FROM step6 s6
  FULL OUTER JOIN DS8 d8
    ON s6.date = d8."Date"
),

step8 AS (
  SELECT
    COALESCE(s7.date, d9."Date") AS date,
    s7.region,
    s7.Meta_Calcium_Complex,
    s7.Meta_Multi_Product,
    s7.Meta_Joint_Support,
    s7.Meta_Ayurvedic,
    s7.Meta_Omega_3_Fish_Oil,
    s7.Meta_unmapped,
    s7.Google_Joint_Support_regional,
    s7.Google_unmapped_cmp_grp_regional,
    s7.Google_Perf_Max_regional,
    s7.Google_unmapped_cmp_type_regional,
    s7.amzn_orders_Calcium_Complex,
    s7.amzn_orders_Multi_Product,
    s7.amzn_orders_Joint_Support,
    s7.amzn_orders_Ayurvedic,
    s7.amzn_orders_Omega_3_Fish_Oil,
    s7.amzn_orders_unmapped,
    s7.d2c_orders_count_Calcium_Complex,
    s7.d2c_orders_count_Multi_Product,
    s7.d2c_orders_count_Joint_Support,
    s7.d2c_orders_count_Ayurvedic,
    s7.d2c_orders_count_Omega_3_Fish_Oil,
    s7.d2c_orders_count_unmapped,
    s7.d2c_gross_sales_Calcium_Complex,
    s7.d2c_gross_sales_Multi_Product,
    s7.d2c_gross_sales_Joint_Support,
    s7.d2c_gross_sales_Ayurvedic,
    s7.d2c_gross_sales_Omega_3_Fish_Oil,
    s7.d2c_gross_sales_unmapped,
    s7.d2c_net_sales_Calcium_Complex,
    s7.d2c_net_sales_Multi_Product,
    s7.d2c_net_sales_Joint_Support,
    s7.d2c_net_sales_Ayurvedic,
    s7.d2c_net_sales_Omega_3_Fish_Oil,
    s7.d2c_net_sales_unmapped,
    s7.Google_Joint_Support_national,
    s7.Google_unmapped_cmp_grp_national,
    COALESCE(d9.Google_Perf_Max_national, 0) AS Google_Perf_Max_national,
    COALESCE(d9.Google_Shopping_national, 0) AS Google_Shopping_national,
    COALESCE(d9.Google_Dem_Gen_national, 0) AS Google_Dem_Gen_national,
    COALESCE(d9.Google_unmapped_cmp_grp_national, 0) AS Google_unmapped_cmp_type_national
  FROM step7 s7
  FULL OUTER JOIN DS9 d9
    ON s7.date = d9."Date"
),

final AS (
  SELECT
    COALESCE(s8.date, d10."Date") AS date,
    s8.region,
    s8.Meta_Calcium_Complex,
    s8.Meta_Multi_Product,
    s8.Meta_Joint_Support,
    s8.Meta_Ayurvedic,
    s8.Meta_Omega_3_Fish_Oil,
    s8.Meta_unmapped,
    s8.Google_Joint_Support_regional,
    s8.Google_unmapped_cmp_grp_regional,
    s8.Google_Perf_Max_regional,
    s8.Google_unmapped_cmp_type_regional,
    s8.amzn_orders_Calcium_Complex,
    s8.amzn_orders_Multi_Product,
    s8.amzn_orders_Joint_Support,
    s8.amzn_orders_Ayurvedic,
    s8.amzn_orders_Omega_3_Fish_Oil,
    s8.amzn_orders_unmapped,
    s8.d2c_orders_count_Calcium_Complex,
    s8.d2c_orders_count_Multi_Product,
    s8.d2c_orders_count_Joint_Support,
    s8.d2c_orders_count_Ayurvedic,
    s8.d2c_orders_count_Omega_3_Fish_Oil,
    s8.d2c_orders_count_unmapped,
    s8.d2c_gross_sales_Calcium_Complex,
    s8.d2c_gross_sales_Multi_Product,
    s8.d2c_gross_sales_Joint_Support,
    s8.d2c_gross_sales_Ayurvedic,
    s8.d2c_gross_sales_Omega_3_Fish_Oil,
    s8.d2c_gross_sales_unmapped,
    s8.d2c_net_sales_Calcium_Complex,
    s8.d2c_net_sales_Multi_Product,
    s8.d2c_net_sales_Joint_Support,
    s8.d2c_net_sales_Ayurvedic,
    s8.d2c_net_sales_Omega_3_Fish_Oil,
    s8.d2c_net_sales_unmapped,
    s8.Google_Joint_Support_national,
    s8.Google_unmapped_cmp_grp_national,
    s8.Google_Perf_Max_national,
    s8.Google_Shopping_national,
    s8.Google_Dem_Gen_national,
    s8.Google_unmapped_cmp_type_national,
    COALESCE(d10.amzn_ads_Calcium_Complex, 0) AS amzn_ads_Calcium_Complex,
    COALESCE(d10.amzn_ads_Joint_Support, 0) AS amzn_ads_Joint_Support,
    COALESCE(d10.amzn_ads_Ayurvedic, 0) AS amzn_ads_Ayurvedic,
    COALESCE(d10.amzn_ads_Omega_3_Fish_Oil, 0) AS amzn_ads_Omega_3_Fish_Oil,
    COALESCE(d10.amzn_ads_unmapped, 0) AS amzn_ads_unmapped
  FROM step8 s8
  FULL OUTER JOIN DS10 d10
    ON s8.date = d10."Date"
)

SELECT * FROM final
ORDER BY region, date;