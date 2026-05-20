WITH final_base AS (

    /* ================= D2C ================= */

    SELECT
        CASE
            WHEN universal_product_name ILIKE '%Dia Free%' THEN 'Dia Free'
            WHEN universal_product_name ILIKE '%Shilajit Gold%' THEN 'Shilajit Gold'
            WHEN universal_product_name ILIKE '%himalaya shilajit%'
              OR universal_product_name ILIKE '%energy%'
              OR universal_product_name ILIKE '%shilajit%'
                THEN 'Himalaya Shilajit'
            WHEN universal_product_name ILIKE '%cholest fit%' THEN 'Cholest Fit'
            WHEN universal_product_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN universal_product_name ILIKE '%liver care juice%' THEN 'Liver Care Juice'
            WHEN universal_product_name ILIKE '%shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        COALESCE(new_repeat, 'OVERALL') AS customer_type,

        net_revenue AS revenue,
        orders AS units

    FROM kapiva_orders_mmm.kapiva_d2c_orders_jan2025_mar2026

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
      AND order_status = 'DELIVERED'


    UNION ALL


    /* ================= Blinkit + Zepto + Instamart ================= */

    SELECT
        CASE
            WHEN product_title ILIKE '%Dia Free%' THEN 'Dia Free'
            WHEN product_title ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
            WHEN product_title ILIKE '%himalaya shilajit%'
              OR product_title ILIKE '%energy%'
                THEN 'Himalaya Shilajit'
            WHEN product_title ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN product_title ILIKE '%bp care%' THEN 'BP Care'
            WHEN product_title ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN product_title ILIKE '%Shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        'OVERALL' AS customer_type,

        net_sale_value AS revenue,
        quantity AS units

    FROM kapiva_orders_mmm.kapiva_blinkit_zepto_instamart_orders_jan2025_march2026

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'


    UNION ALL


    /* ================= Amazon Vendor ================= */

    SELECT
        CASE
            WHEN product_title ILIKE '%Dia Free%'
              OR product_title ILIKE '%DiaFree%'
                THEN 'Dia Free'

            WHEN product_title ILIKE '%shilajit gold%'
              OR product_title ILIKE '%Shilajit/Shilajeet Gold%'
              OR product_title ILIKE '%Shilait Gold%'
                THEN 'Shilajit Gold'

            WHEN product_title ILIKE '%Himalayan Shilajit/Shilajeet%'
              OR product_title ILIKE '%Himalayan Shilajit%'
              OR product_title ILIKE '%Energy%'
              OR product_title ILIKE '%shilajit%'
                THEN 'Himalaya Shilajit'

            WHEN product_title ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN product_title ILIKE '%bp care%' THEN 'BP Care'
            WHEN product_title ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN product_title ILIKE '%Shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        'OVERALL' AS customer_type,

        ordered_revenue AS revenue,
        ordered_units AS units

    FROM kapiva_orders_mmm.kapiva_amazon_vendor_jan2025_march2026

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'


    UNION ALL


    /* ================= Flipkart Alpha ================= */

    SELECT
        CASE
            WHEN product_name ILIKE '%Dia Free%' THEN 'Dia Free'
            WHEN product_name ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
            WHEN product_name ILIKE '%himalaya shilajit%'
              OR product_name ILIKE '%himalayan shilajit%'
              OR product_name ILIKE '%energy%'
                THEN 'Himalaya Shilajit'
            WHEN product_name ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN product_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN product_name ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN product_name ILIKE '%Shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        'OVERALL' AS customer_type,

        net_revenue AS revenue,
        net_quantity AS units

    FROM kapiva_orders_mmm.kapiva_flipkart_alpha_orders

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'


    UNION ALL


    /* ================= Flipkart ================= */

    SELECT
        CASE
            WHEN universal_product_name ILIKE '%Dia Free%' THEN 'Dia Free'
            WHEN universal_product_name ILIKE '%shilajit gold%' THEN 'Shilajit Gold'
            WHEN universal_product_name ILIKE '%himalaya shilajit%'
              OR universal_product_name ILIKE '%himalayan shilajit%'
              OR universal_product_name ILIKE '%energy%'
                THEN 'Himalaya Shilajit'
            WHEN universal_product_name ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN universal_product_name ILIKE '%bp care%' THEN 'BP Care'
            WHEN universal_product_name ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN universal_product_name ILIKE '%Shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        'OVERALL' AS customer_type,

        final_invoice_amount AS revenue,
        item_quantity AS units

    FROM kapiva_orders_mmm.kapiva_flipkart_orders_jan2025_mar2026

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'


    UNION ALL


    /* ================= Offline ================= */

    SELECT
        CASE
            WHEN products ILIKE '%Dia Free%' THEN 'Dia Free'
            WHEN products ILIKE '%Shilajit Gold%' THEN 'Shilajit Gold'
            WHEN products ILIKE '%Himalaya Shilajit%'
              OR products ILIKE '%Energy%'
                THEN 'Himalaya Shilajit'
            WHEN products ILIKE '%Cholest Fit%' THEN 'Cholest Fit'
            WHEN products ILIKE '%BP Care%' THEN 'BP Care'
            WHEN products ILIKE '%Liver Care Juice%' THEN 'Liver Care Juice'
            WHEN products ILIKE '%Shatavari%' THEN 'Shatavari'
            ELSE 'Others'
        END AS product_category,

        'OVERALL' AS customer_type,

        sale_value AS revenue,
        qty_unit AS units

    FROM kapiva_orders_mmm.kapiva_offline_orders_2025_mar2026

    WHERE order_date BETWEEN '2025-01-01' AND '2026-03-31'
)

SELECT
    product_category,
    customer_type,
    ROUND(SUM(revenue::numeric) / NULLIF(SUM(units::numeric), 0), 0) AS asp

FROM final_base

GROUP BY product_category, customer_type

ORDER BY product_category, customer_type;