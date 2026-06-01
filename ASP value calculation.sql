SELECT SUM(nr) FROM kapiva_orders_mmm.kapiva_metabase_amazon_nr_orders kmano
WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30';

SELECT SUM(nr) FROM kapiva_orders_mmm.kapiva_metabase_flipkart_nr_orders kmfno 
WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30';

SELECT SUM(net_revenue) FROM kapiva_orders_mmm.kapiva_d2c_orders kdco 
WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30';

SELECT SUM(net_sale_value) FROM kapiva_orders_mmm.kapiva_blinkit_zepto_instamart_orders kbzio 
WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30';

SELECT SUM(sale_value) FROM kapiva_orders_mmm.kapiva_offline_orders koo 
WHERE order_date BETWEEN '2025-01-01' AND '2026-04-30';


WITH final_base AS (

    /* ================= D2C ================= */

    SELECT
        CASE
            WHEN universal_product_name ILIKE '%Dia Free%' THEN 'Dia Free'

            WHEN universal_product_name ILIKE '%Shilajit Gold%'
              OR universal_product_name ILIKE '%Shilajit/Shilajeet Gold%'
              OR universal_product_name ILIKE '%Shilait Gold%'
                THEN 'Shilajit Gold'

            WHEN universal_product_name ILIKE '%himalaya shilajit%'
              OR universal_product_name ILIKE '%himalayan shilajit%'
              OR universal_product_name ILIKE '%energy%'
              OR universal_product_name ILIKE '%shilajit%'
                THEN 'Himalaya Shilajit'

            WHEN universal_product_name ILIKE '%cholest fit%' THEN 'Cholest Fit'
            WHEN universal_product_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN universal_product_name ILIKE '%liver care juice%' THEN 'Liver Care Juice'
            WHEN universal_product_name ILIKE '%shatavari%' THEN 'Shatavari'

            ELSE 'Others'
        END AS product_category,

        COALESCE(new_repeat, 'ALL') AS customer_type,

        net_revenue AS revenue,
        orders AS units

    FROM kapiva_orders_mmm.kapiva_d2c_orders

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
      AND order_status = 'DELIVERED'


    UNION ALL


    /* ================= AMAZON ================= */

    SELECT
        CASE
            WHEN universal_product_name ILIKE '%Dia Free%'
              OR universal_product_name ILIKE '%DiaFree%'
                THEN 'Dia Free'

            WHEN universal_product_name ILIKE '%shilajit gold%'
              OR universal_product_name ILIKE '%Shilajit/Shilajeet Gold%'
              OR universal_product_name ILIKE '%Shilait Gold%'
                THEN 'Shilajit Gold'

            WHEN universal_product_name ILIKE '%Himalayan Shilajit/Shilajeet%'
              OR universal_product_name ILIKE '%Himalayan Shilajit%'
              OR universal_product_name ILIKE '%himalaya shilajit%'
              OR universal_product_name ILIKE '%energy%'
              OR universal_product_name ILIKE '%shilajit%'
                THEN 'Himalaya Shilajit'

            WHEN universal_product_name ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN universal_product_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN universal_product_name ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN universal_product_name ILIKE '%Shatavari%' THEN 'Shatavari'

            ELSE 'Others'
        END AS product_category,

        'ALL' AS customer_type,

        nr AS revenue,
        net_sales AS units
    FROM kapiva_orders_mmm.kapiva_metabase_amazon_nr_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'

    UNION ALL

    /* ================= FLIPKART ================= */
    SELECT
        CASE
            WHEN universal_product_name ILIKE '%Dia Free%' THEN 'Dia Free'

            WHEN universal_product_name ILIKE '%shilajit gold%'
              OR universal_product_name ILIKE '%Shilajit/Shilajeet Gold%'
              OR universal_product_name ILIKE '%Shilait Gold%'
                THEN 'Shilajit Gold'

            WHEN universal_product_name ILIKE '%himalaya shilajit%'
              OR universal_product_name ILIKE '%himalayan shilajit%'
              OR universal_product_name ILIKE '%energy%'
              OR universal_product_name ILIKE '%shilajit%'
                THEN 'Himalaya Shilajit'

            WHEN universal_product_name ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN universal_product_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN universal_product_name ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN universal_product_name ILIKE '%Shatavari%' THEN 'Shatavari'

            ELSE 'Others'
        END AS product_category,

        'ALL' AS customer_type,

        nr AS revenue,
        net_sales AS units

    FROM kapiva_orders_mmm.kapiva_metabase_flipkart_nr_orders

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'


    UNION ALL


    /* ================= Blinkit + Zepto + Instamart ================= */

    SELECT
        CASE
            WHEN product_title ILIKE '%Dia Free%' THEN 'Dia Free'

            WHEN product_title ILIKE '%shilajit gold%'
              OR product_title ILIKE '%Shilajit/Shilajeet Gold%'
              OR product_title ILIKE '%Shilait Gold%'
                THEN 'Shilajit Gold'

            WHEN product_title ILIKE '%himalaya shilajit%'
              OR product_title ILIKE '%himalayan shilajit%'
              OR product_title ILIKE '%energy%'
              OR product_title ILIKE '%shilajit%'
                THEN 'Himalaya Shilajit'

            WHEN product_title ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN product_title ILIKE '%bp care%' THEN 'BP Care'
            WHEN product_title ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN product_title ILIKE '%Shatavari%' THEN 'Shatavari'

            ELSE 'Others'
        END AS product_category,
        'ALL' AS customer_type,
        net_sale_value AS revenue,
        quantity AS units

    FROM kapiva_orders_mmm.kapiva_blinkit_zepto_instamart_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'

    UNION ALL

    /* ================= OFFLINE ================= */
    SELECT
        CASE
            WHEN products ILIKE '%Dia Free%' THEN 'Dia Free'

            WHEN products ILIKE '%Shilajit Gold%'
              OR products ILIKE '%Shilajit/Shilajeet Gold%'
              OR products ILIKE '%Shilait Gold%'
                THEN 'Shilajit Gold'

            WHEN products ILIKE '%Himalaya Shilajit%'
              OR products ILIKE '%Himalayan Shilajit%'
              OR products ILIKE '%Energy%'
              OR products ILIKE '%shilajit%'
                THEN 'Himalaya Shilajit'

            WHEN products ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN products ILIKE '%BP Care%' THEN 'BP Care'
            WHEN products ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN products ILIKE '%Shatavari%' THEN 'Shatavari'

            ELSE 'Others'
        END AS product_category,
        'ALL' AS customer_type,
        sale_value AS revenue,
        qty_unit AS units

    FROM kapiva_orders_mmm.kapiva_offline_orders
    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
),


/* ================= CREATE ALL CUSTOMER TYPE ================= */

final_union AS (
    SELECT
        product_category,
        customer_type,
        revenue,
        units
    FROM final_base

    UNION ALL

    SELECT
        product_category,
        'ALL' AS customer_type,
        revenue,
        units
    FROM final_base
    WHERE customer_type <> 'ALL'
)


SELECT
    product_category,
    customer_type,
    ROUND(SUM(revenue::numeric)/ NULLIF(SUM(units::numeric), 0),0) AS asp
FROM final_union
GROUP BY 1,2
ORDER BY 1,2;



















