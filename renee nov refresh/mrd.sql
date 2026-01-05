
create table DS_swiggy_orders as (
WITH regional_spend_summary AS (
  SELECT 
    order_date,
    product_name,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'KARNATAKA'), 0) AS Karnataka,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('UTTARAKHAND', 'UTTAR PRADESH', 'DELHI', 'HARYANA')), 0) AS Delhi_UP_H,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('CHANDIGARH', 'PUNJAB', 'JAMMU AND KASHMIR', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'GUJARAT'), 0) AS Gujarat,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'WEST BENGAL'), 0) AS West_Bengal,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'RAJASTHAN'), 0) AS Rajasthan,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'KERALA'), 0) AS Kerala,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'ODISHA'), 0) AS Odisha,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('TELANGANA', 'ANDHRA PRADESH')), 0) AS APT,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('CHHATTISGARH', 'MADHYA PRADESH')), 0) AS MP,
    COALESCE(SUM(units_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM')), 0) AS NE
	FROM renee_orders.renee_swiggy_orders_may2025_nov2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30'
  GROUP BY order_date, product_name
),
unpivoted AS (
  SELECT order_date AS "Date", 'Karnataka' AS "Geo", product_name, Karnataka AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Delhi_UP_H' AS "Geo", product_name, Delhi_UP_H AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'PB_HP_JK' AS "Geo", product_name, PB_HP_JK AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Tamil_Nadu' AS "Geo", product_name, Tamil_Nadu AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Gujarat' AS "Geo", product_name, Gujarat AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'West_Bengal' AS "Geo", product_name, West_Bengal AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Rajasthan' AS "Geo", product_name, Rajasthan AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Kerala' AS "Geo", product_name, Kerala AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Odisha' AS "Geo", product_name, Odisha AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Maha' AS "Geo", product_name, Maha AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'APT' AS "Geo", product_name, APT AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'BiharJ' AS "Geo", product_name, BiharJ AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'MP' AS "Geo", product_name, MP AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'NE' AS "Geo", product_name, NE AS metric FROM regional_spend_summary
)
,categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN product_name ILIKE '%princess%' THEN 'princess'
      WHEN product_name ILIKE '%midnight%' AND product_name NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN product_name ILIKE '%blush%' THEN 'blush'
      WHEN product_name ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN product_name ILIKE '%Bollywood%' AND product_name NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN product_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN product_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN product_name ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN product_name ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN product_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN product_name ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN product_name ILIKE '%free pouch%' AND product_name NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN product_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN product_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN product_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN product_name ILIKE '%Everyday%' AND product_name NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN product_name ILIKE '%Everyday%' AND product_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN product_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN product_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN product_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN product_name ILIKE '%eyeliner%' AND product_name NOT ILIKE '%glitterish%' AND product_name NOT ILIKE '%everyday%' AND product_name NOT ILIKE '%midnight%' AND product_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN product_name ILIKE '%Eyeshadow%' AND product_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN product_name ILIKE '%fab 5%' AND product_name ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN product_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN product_name ILIKE '%face base%' THEN 'Face_base'
      WHEN product_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN product_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN product_name ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN product_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN product_name ILIKE '%parfum%' OR product_name ILIKE '%perfume%' OR product_name ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN product_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN product_name ILIKE '%glam%' THEN 'Glam'
      WHEN product_name ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN product_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN product_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN product_name ILIKE '%kajal%' THEN 'Kajal'
      WHEN product_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN product_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN product_name ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN product_name ILIKE '%Marble Lipstick%' OR product_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN product_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN product_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN product_name ILIKE '%Lumi glow%' OR product_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN product_name ILIKE '%madness%' AND product_name NOT ILIKE '%makeup%' AND product_name NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN product_name ILIKE '%makeup%' OR product_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN product_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN product_name ILIKE '%Mascara%' AND product_name NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN product_name ILIKE '%mask%' THEN 'Mask'
      WHEN product_name ILIKE '%Matcha%' THEN 'Matcha'
      WHEN product_name ILIKE '%Matte Lipstick%' OR product_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN product_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN product_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN product_name ILIKE '%nail%' AND product_name NOT ILIKE '%coat%' AND product_name NOT ILIKE '%Stick On Nails%' AND product_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN product_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN product_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN product_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN product_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN product_name ILIKE '%pro%' AND product_name NOT ILIKE '%hd%' AND product_name NOT ILIKE '%everyday%' AND product_name NOT ILIKE '%makeup%' AND product_name NOT ILIKE '%eyeshadow%' AND product_name NOT ILIKE '%lipstick%' AND product_name NOT ILIKE '%banana powder%' AND product_name NOT ILIKE '%proof%' THEN 'Pro'
      WHEN product_name ILIKE '%pro%' AND (product_name ILIKE '%hd%' OR product_name ILIKE '%makeup%' OR product_name ILIKE '%eyeshadow%' OR product_name ILIKE '%lipstick%' OR product_name ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN product_name ILIKE '%See Me Shine%' AND product_name NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN product_name ILIKE '%serum%' AND product_name NOT ILIKE '%everyday face bright%' AND product_name NOT ILIKE '%matcha%' AND product_name NOT ILIKE '%pink theraphy%' AND product_name NOT ILIKE '%face%' AND product_name NOT ILIKE '%snail%' AND product_name NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN product_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN product_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN product_name ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN product_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN product_name ILIKE '%Stay With Me%' AND product_name NOT ILIKE '%duo%' AND product_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN product_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN product_name ILIKE '%Sunscreen%' AND product_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN product_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN product_name ILIKE '%Toner%' THEN 'Toner'
      WHEN (product_name ILIKE '%pouch%' OR product_name ILIKE '%superblender%' OR product_name ILIKE '%brush%') AND product_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN product_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN product_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
-- select sum(metric) from  categorized
-- where campaign_group = 'others_unmapped'
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN  campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS SWIGGY_princess,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS SWIGGY_Midnight,
  COALESCE(SUM(CASE WHEN  campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS SWIGGY_blush,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS SWIGGY_Body_mist,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS SWIGGY_Bollywood,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS SWIGGY_Bollywood_filter,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS SWIGGY_Brushes,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS SWIGGY_Color_fix,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS SWIGGY_Combo,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS SWIGGY_Combos,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS SWIGGY_Cover_up,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS SWIGGY_Creme,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS SWIGGY_Everstay,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS SWIGGY_Everyday,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS SWIGGY_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS SWIGGY_Eye_stick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyebrow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyelashes,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyeliner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyeshadow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS SWIGGY_Fab_5,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS SWIGGY_Fab_bullet,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_base,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_cream,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_gloss,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_mist,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS SWIGGY_Fearless,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS SWIGGY_Fragrances,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS SWIGGY_Frizz_free,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS SWIGGY_Glam,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS SWIGGY_Glitterish,
  COALESCE(SUM(CASE WHEN  campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS SWIGGY_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS SWIGGY_Highlighter_cream,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS SWIGGY_Kajal,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS SWIGGY_Lip_Drip,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS SWIGGY_Lip_Gloss,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS SWIGGY_Lip_liner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS SWIGGY_Lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS SWIGGY_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS SWIGGY_Look_Makeup,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS SWIGGY_Lumi_glow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS SWIGGY_Madness,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS SWIGGY_Makeup,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS SWIGGY_Mascara,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS SWIGGY_Mask,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS SWIGGY_Matcha,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS SWIGGY_Matte_lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS SWIGGY_Matte_liquid,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS SWIGGY_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS SWIGGY_Nail_paint,
  COALESCE(SUM(CASE WHEN  campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS SWIGGY_PALMONAS,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS SWIGGY_Pink_therapy,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS SWIGGY_Prime_matte,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS SWIGGY_Primer,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS SWIGGY_Pro,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS SWIGGY_Pro_hd,
  COALESCE(SUM(CASE WHEN  campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS SWIGGY_See_me_shine,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS SWIGGY_Serum,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS SWIGGY_Shine_forever,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS SWIGGY_Shiner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS SWIGGY_Sindoor,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS SWIGGY_Stay_forever,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS SWIGGY_Stay_with_me,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS SWIGGY_Sucker,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS SWIGGY_Sunscreen,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS SWIGGY_Tip_tip,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS SWIGGY_Toner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS SWIGGY_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS SWIGGY_You_are_blushing,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS SWIGGY_You_are_glowing,
  COALESCE(SUM(CASE WHEN  campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS SWIGGY_others_unmapped
  FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);
-- Query returned successfully in 23 min 2 secs.


CREATE table DS_blinkit_orders AS (
WITH regional_spend_summary AS (
  SELECT 
    order_date,
    item_name,
   COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'KARNATAKA'), 0) AS Karnataka,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('UTTARAKHAND', 'UTTAR PRADESH', 'DELHI', 'HARYANA')), 0) AS Delhi_UP_H,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('CHANDIGARH', 'PUNJAB', 'JAMMU AND KASHMIR', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('TAMIL NADU', 'PONDICHERRY','PUDUCHERRY')), 0) AS Tamil_Nadu,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'GUJARAT'), 0) AS Gujarat,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'WEST BENGAL'), 0) AS West_Bengal,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'RAJASTHAN'), 0) AS Rajasthan,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'KERALA'), 0) AS Kerala,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) = 'ODISHA'), 0) AS Odisha,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('TELANGANA', 'ANDHRA PRADESH')), 0) AS APT,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('CHHATTISGARH', 'MADHYA PRADESH')), 0) AS MP,
    COALESCE(SUM(qty_sold) FILTER (WHERE UPPER(TRIM(STATE)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM')), 0) AS NE
  FROM renee_orders.renee_blinkit_orders_may2025_nov2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30'
  GROUP BY order_date, item_name
),
unpivoted AS (
  SELECT order_date AS "Date", 'Karnataka' AS "Geo", item_name, Karnataka AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Delhi_UP_H' AS "Geo", item_name, Delhi_UP_H AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'PB_HP_JK' AS "Geo", item_name, PB_HP_JK AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Tamil_Nadu' AS "Geo", item_name, Tamil_Nadu AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Gujarat' AS "Geo", item_name, Gujarat AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'West_Bengal' AS "Geo", item_name, West_Bengal AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Rajasthan' AS "Geo", item_name, Rajasthan AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Kerala' AS "Geo", item_name, Kerala AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Odisha' AS "Geo", item_name, Odisha AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Maha' AS "Geo", item_name, Maha AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'APT' AS "Geo", item_name, APT AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'BiharJ' AS "Geo", item_name, BiharJ AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'MP' AS "Geo", item_name, MP AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'NE' AS "Geo", item_name, NE AS metric FROM regional_spend_summary
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
 WHEN item_name ILIKE '%princess%' THEN 'princess'
      WHEN item_name ILIKE '%midnight%' AND item_name NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN item_name ILIKE '%blush%' THEN 'blush'
      WHEN item_name ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN item_name ILIKE '%Bollywood%' AND item_name NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN item_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN item_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN item_name ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN item_name ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN item_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN item_name ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN item_name ILIKE '%free pouch%' AND item_name NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN item_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN item_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN item_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN item_name ILIKE '%Everyday%' AND item_name NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN item_name ILIKE '%Everyday%' AND item_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN item_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN item_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN item_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN item_name ILIKE '%eyeliner%' AND item_name NOT ILIKE '%glitterish%' AND item_name NOT ILIKE '%everyday%' AND item_name NOT ILIKE '%midnight%' AND item_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN item_name ILIKE '%Eyeshadow%' AND item_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN item_name ILIKE '%fab 5%' AND item_name ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN item_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN item_name ILIKE '%face base%' THEN 'Face_base'
      WHEN item_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN item_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN item_name ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN item_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN item_name ILIKE '%parfum%' OR item_name ILIKE '%perfume%' OR item_name ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN item_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN item_name ILIKE '%glam%' THEN 'Glam'
      WHEN item_name ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN item_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN item_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN item_name ILIKE '%kajal%' THEN 'Kajal'
      WHEN item_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN item_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN item_name ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN item_name ILIKE '%Marble Lipstick%' OR item_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN item_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN item_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN item_name ILIKE '%Lumi glow%' OR item_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN item_name ILIKE '%madness%' AND item_name NOT ILIKE '%makeup%' AND item_name NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN item_name ILIKE '%makeup%' OR item_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN item_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN item_name ILIKE '%Mascara%' AND item_name NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN item_name ILIKE '%mask%' THEN 'Mask'
      WHEN item_name ILIKE '%Matcha%' THEN 'Matcha'
      WHEN item_name ILIKE '%Matte Lipstick%' OR item_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN item_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN item_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN item_name ILIKE '%nail%' AND item_name NOT ILIKE '%coat%' AND item_name NOT ILIKE '%Stick On Nails%' AND item_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN item_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN item_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN item_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN item_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN item_name ILIKE '%pro%' AND item_name NOT ILIKE '%hd%' AND item_name NOT ILIKE '%everyday%' AND item_name NOT ILIKE '%makeup%' AND item_name NOT ILIKE '%eyeshadow%' AND item_name NOT ILIKE '%lipstick%' AND item_name NOT ILIKE '%banana powder%' AND item_name NOT ILIKE '%proof%' THEN 'Pro'
      WHEN item_name ILIKE '%pro%' AND (item_name ILIKE '%hd%' OR item_name ILIKE '%makeup%' OR item_name ILIKE '%eyeshadow%' OR item_name ILIKE '%lipstick%' OR item_name ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN item_name ILIKE '%See Me Shine%' AND item_name NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN item_name ILIKE '%serum%' AND item_name NOT ILIKE '%everyday face bright%' AND item_name NOT ILIKE '%matcha%' AND item_name NOT ILIKE '%pink theraphy%' AND item_name NOT ILIKE '%face%' AND item_name NOT ILIKE '%snail%' AND item_name NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN item_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN item_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN item_name ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN item_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN item_name ILIKE '%Stay With Me%' AND item_name NOT ILIKE '%duo%' AND item_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN item_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN item_name ILIKE '%Sunscreen%' AND item_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN item_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN item_name ILIKE '%Toner%' THEN 'Toner'
      WHEN (item_name ILIKE '%pouch%' OR item_name ILIKE '%superblender%' OR item_name ILIKE '%brush%') AND item_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN item_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN item_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
-- select sum(metric) from  categorized
-- where campaign_group = 'others_unmapped'
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN  campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS BLINKIT_princess,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS BLINKIT_Midnight,
  COALESCE(SUM(CASE WHEN  campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS BLINKIT_blush,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS BLINKIT_Body_mist,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS BLINKIT_Bollywood,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS BLINKIT_Bollywood_filter,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS BLINKIT_Brushes,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS BLINKIT_Color_fix,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS BLINKIT_Combo,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS BLINKIT_Combos,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS BLINKIT_Cover_up,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS BLINKIT_Creme,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS BLINKIT_Everstay,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS BLINKIT_Everyday,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS BLINKIT_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS BLINKIT_Eye_stick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyebrow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyelashes,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyeliner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyeshadow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS BLINKIT_Fab_5,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS BLINKIT_Fab_bullet,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_base,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_cream,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_gloss,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_mist,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS BLINKIT_Fearless,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS BLINKIT_Fragrances,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS BLINKIT_Frizz_free,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS BLINKIT_Glam,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS BLINKIT_Glitterish,
  COALESCE(SUM(CASE WHEN  campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS BLINKIT_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS BLINKIT_Highlighter_cream,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS BLINKIT_Kajal,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS BLINKIT_Lip_Drip,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS BLINKIT_Lip_Gloss,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS BLINKIT_Lip_liner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS BLINKIT_Lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS BLINKIT_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS BLINKIT_Look_Makeup,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS BLINKIT_Lumi_glow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS BLINKIT_Madness,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS BLINKIT_Makeup,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS BLINKIT_Mascara,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS BLINKIT_Mask,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS BLINKIT_Matcha,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS BLINKIT_Matte_lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS BLINKIT_Matte_liquid,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS BLINKIT_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS BLINKIT_Nail_paint,
  COALESCE(SUM(CASE WHEN  campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS BLINKIT_PALMONAS,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS BLINKIT_Pink_therapy,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS BLINKIT_Prime_matte,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS BLINKIT_Primer,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS BLINKIT_Pro,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS BLINKIT_Pro_hd,
  COALESCE(SUM(CASE WHEN  campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS BLINKIT_See_me_shine,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS BLINKIT_Serum,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS BLINKIT_Shine_forever,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS BLINKIT_Shiner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS BLINKIT_Sindoor,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS BLINKIT_Stay_forever,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS BLINKIT_Stay_with_me,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS BLINKIT_Sucker,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS BLINKIT_Sunscreen,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS BLINKIT_Tip_tip,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS BLINKIT_Toner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS BLINKIT_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS BLINKIT_You_are_blushing,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS BLINKIT_You_are_glowing,
  COALESCE(SUM(CASE WHEN  campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS BLINKIT_others_unmapped
  FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);
-- Query returned successfully in 22 min 2 secs.



CREATE TABLE ds3_zepto_orders AS (
WITH regional_spend_summary AS (
  SELECT 
    order_date,
    campaignname,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) = 'KARNATAKA'), 0) AS Karnataka,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('UTTARAKHAND', 'UTTAR PRADESH', 'DELHI', 'HARYANA')), 0) AS Delhi_UP_H,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('CHANDIGARH', 'PUNJAB', 'JAMMU AND KASHMIR', 'HIMACHAL PRADESH')), 0) AS PB_HP_JK,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('TAMIL NADU', 'PONDICHERRY')), 0) AS Tamil_Nadu,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) = 'GUJARAT'), 0) AS Gujarat,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) = 'WEST BENGAL'), 0) AS West_Bengal,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) = 'RAJASTHAN'), 0) AS Rajasthan,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) = 'KERALA'), 0) AS Kerala,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) = 'ODISHA'), 0) AS Odisha,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('TELANGANA', 'ANDHRA PRADESH')), 0) AS APT,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('CHHATTISGARH', 'MADHYA PRADESH')), 0) AS MP,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(TRIM(state)) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM')), 0) AS NE
  FROM renee_orders.renee_zepto_orders_may25_nov25
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30'
  GROUP BY order_date, campaignname
),
unpivoted AS (
  SELECT order_date AS "Date", 'Karnataka' AS "Geo", campaignname, Karnataka AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Delhi_UP_H' AS "Geo", campaignname, Delhi_UP_H AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'PB_HP_JK' AS "Geo", campaignname, PB_HP_JK AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Tamil_Nadu' AS "Geo", campaignname, Tamil_Nadu AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Gujarat' AS "Geo", campaignname, Gujarat AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'West_Bengal' AS "Geo", campaignname, West_Bengal AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Rajasthan' AS "Geo", campaignname, Rajasthan AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Kerala' AS "Geo", campaignname, Kerala AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Odisha' AS "Geo", campaignname, Odisha AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'Maha' AS "Geo", campaignname, Maha AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'APT' AS "Geo", campaignname, APT AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'BiharJ' AS "Geo", campaignname, BiharJ AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'MP' AS "Geo", campaignname, MP AS metric FROM regional_spend_summary
  UNION ALL SELECT order_date AS "Date", 'NE' AS "Geo", campaignname, NE AS metric FROM regional_spend_summary
), categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
      WHEN campaignname ILIKE '%princess%' THEN 'princess'
      WHEN campaignname ILIKE '%midnight%' AND campaignname NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN campaignname ILIKE '%blush%' THEN 'blush'
      WHEN campaignname ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN campaignname ILIKE '%Bollywood%' AND campaignname NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN campaignname ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN campaignname ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN campaignname ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN campaignname ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN campaignname ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN campaignname ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN campaignname ILIKE '%free pouch%' AND campaignname NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN campaignname ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN campaignname ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN campaignname ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN campaignname ILIKE '%Everyday%' AND campaignname NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN campaignname ILIKE '%Everyday%' AND campaignname ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN campaignname ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN campaignname ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN campaignname ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN campaignname ILIKE '%eyeliner%' AND campaignname NOT ILIKE '%glitterish%' AND campaignname NOT ILIKE '%everyday%' AND campaignname NOT ILIKE '%midnight%' AND campaignname NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN campaignname ILIKE '%Eyeshadow%' AND campaignname NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN campaignname ILIKE '%fab 5%' AND campaignname ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN campaignname ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN campaignname ILIKE '%face base%' THEN 'Face_base'
      WHEN campaignname ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN campaignname ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN campaignname ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN campaignname ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN campaignname ILIKE '%parfum%' OR campaignname ILIKE '%perfume%' OR campaignname ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN campaignname ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN campaignname ILIKE '%glam%' THEN 'Glam'
      WHEN campaignname ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN campaignname ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN campaignname ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN campaignname ILIKE '%kajal%' THEN 'Kajal'
      WHEN campaignname ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN campaignname ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN campaignname ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN campaignname ILIKE '%Marble Lipstick%' OR campaignname ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN campaignname ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN campaignname ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN campaignname ILIKE '%Lumi glow%' OR campaignname ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN campaignname ILIKE '%madness%' AND campaignname NOT ILIKE '%makeup%' AND campaignname NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN campaignname ILIKE '%makeup%' OR campaignname ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN campaignname ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN campaignname ILIKE '%Mascara%' AND campaignname NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN campaignname ILIKE '%mask%' THEN 'Mask'
      WHEN campaignname ILIKE '%Matcha%' THEN 'Matcha'
      WHEN campaignname ILIKE '%Matte Lipstick%' OR campaignname ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN campaignname ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN campaignname ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN campaignname ILIKE '%nail%' AND campaignname NOT ILIKE '%coat%' AND campaignname NOT ILIKE '%Stick On Nails%' AND campaignname NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN campaignname ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN campaignname ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN campaignname ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN campaignname ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN campaignname ILIKE '%pro%' AND campaignname NOT ILIKE '%hd%' AND campaignname NOT ILIKE '%everyday%' AND campaignname NOT ILIKE '%makeup%' AND campaignname NOT ILIKE '%eyeshadow%' AND campaignname NOT ILIKE '%lipstick%' AND campaignname NOT ILIKE '%banana powder%' AND campaignname NOT ILIKE '%proof%' THEN 'Pro'
      WHEN campaignname ILIKE '%pro%' AND (campaignname ILIKE '%hd%' OR campaignname ILIKE '%makeup%' OR campaignname ILIKE '%eyeshadow%' OR campaignname ILIKE '%lipstick%' OR campaignname ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN campaignname ILIKE '%See Me Shine%' AND campaignname NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN campaignname ILIKE '%serum%' AND campaignname NOT ILIKE '%everyday face bright%' AND campaignname NOT ILIKE '%matcha%' AND campaignname NOT ILIKE '%pink theraphy%' AND campaignname NOT ILIKE '%face%' AND campaignname NOT ILIKE '%snail%' AND campaignname NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN campaignname ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN campaignname ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN campaignname ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN campaignname ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN campaignname ILIKE '%Stay With Me%' AND campaignname NOT ILIKE '%duo%' AND campaignname NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN campaignname ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN campaignname ILIKE '%Sunscreen%' AND campaignname NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN campaignname ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN campaignname ILIKE '%Toner%' THEN 'Toner'
      WHEN (campaignname ILIKE '%pouch%' OR campaignname ILIKE '%superblender%' OR campaignname ILIKE '%brush%') AND campaignname NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN campaignname ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN campaignname ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
-- select sum(metric) from  categorized
-- where campaign_group = 'others_unmapped'
SELECT 
   "Date",
  "Geo",
COALESCE(SUM(CASE WHEN  campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS ZEPTO_princess,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS ZEPTO_Midnight,
  COALESCE(SUM(CASE WHEN  campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS ZEPTO_blush,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS ZEPTO_Body_mist,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS ZEPTO_Bollywood,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS ZEPTO_Bollywood_filter,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS ZEPTO_Brushes,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS ZEPTO_Color_fix,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS ZEPTO_Combo,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS ZEPTO_Combos,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS ZEPTO_Cover_up,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS ZEPTO_Creme,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS ZEPTO_Everstay,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS ZEPTO_Everyday,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS ZEPTO_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS ZEPTO_Eye_stick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyebrow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyelashes,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyeliner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyeshadow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS ZEPTO_Fab_5,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS ZEPTO_Fab_bullet,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_base,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_cream,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_gloss,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_mist,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS ZEPTO_Fearless,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS ZEPTO_Fragrances,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS ZEPTO_Frizz_free,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS ZEPTO_Glam,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS ZEPTO_Glitterish,
  COALESCE(SUM(CASE WHEN  campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS ZEPTO_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS ZEPTO_Highlighter_cream,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS ZEPTO_Kajal,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_Drip,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_Gloss,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_liner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS ZEPTO_Look_Makeup,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS ZEPTO_Lumi_glow,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS ZEPTO_Madness,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS ZEPTO_Makeup,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS ZEPTO_Mascara,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS ZEPTO_Mask,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS ZEPTO_Matcha,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Matte_lipstick,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS ZEPTO_Matte_liquid,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS ZEPTO_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS ZEPTO_Nail_paint,
  COALESCE(SUM(CASE WHEN  campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS ZEPTO_PALMONAS,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS ZEPTO_Pink_therapy,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS ZEPTO_Prime_matte,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS ZEPTO_Primer,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS ZEPTO_Pro,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS ZEPTO_Pro_hd,
  COALESCE(SUM(CASE WHEN  campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS ZEPTO_See_me_shine,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS ZEPTO_Serum,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS ZEPTO_Shine_forever,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS ZEPTO_Shiner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS ZEPTO_Sindoor,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS ZEPTO_Stay_forever,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS ZEPTO_Stay_with_me,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS ZEPTO_Sucker,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS ZEPTO_Sunscreen,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS ZEPTO_Tip_tip,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS ZEPTO_Toner,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS ZEPTO_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS ZEPTO_You_are_blushing,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS ZEPTO_You_are_glowing,
  COALESCE(SUM(CASE WHEN  campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS ZEPTO_others_unmappedFROM categorized
FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);














CREATE TABLE DS_FB_ADS AS (
WITH regional_spend_summary AS (
  SELECT 
    campaign_date,
    ad_name,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Uttarakhand', 'Uttar Pradesh', 'Delhi', 'Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chandigarh', 'Punjab','Punjab region', 'Jammu and Kashmir', 'Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Gujarat','Dadra and Nagar Haveli')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE region = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE region IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM renee_fb_ads.renee_fb_ad_dims_measures_jan2024_nov2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30'
  GROUP BY campaign_date, ad_name
),
unpivoted AS (
  SELECT campaign_date AS "Date", 'Karnataka' AS "Geo", ad_name, Karnataka AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'Delhi_UP_H' AS "Geo", ad_name, Delhi_UP_H AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'PB_HP_JK' AS "Geo", ad_name, PB_HP_JK AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'Tamil_Nadu' AS "Geo", ad_name, Tamil_Nadu AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'Gujarat' AS "Geo", ad_name, Gujarat AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'West_Bengal' AS "Geo", ad_name, West_Bengal AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'Rajasthan' AS "Geo", ad_name, Rajasthan AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'Kerala' AS "Geo", ad_name, Kerala AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'Odisha' AS "Geo", ad_name, Odisha AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'Maha' AS "Geo", ad_name, Maha AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'APT' AS "Geo", ad_name, APT AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'BiharJ' AS "Geo", ad_name, BiharJ AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'MP' AS "Geo", ad_name, MP AS metric FROM regional_spend_summary
  UNION ALL SELECT campaign_date AS "Date", 'NE' AS "Geo", ad_name, NE AS metric FROM regional_spend_summary
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
		WHEN ad_name ILIKE '%princess%' THEN 'princess'
        WHEN ad_name ILIKE '%frozen%' THEN 'princess'
        WHEN ad_name ILIKE '%unicorn%' THEN 'princess'
        WHEN ad_name ILIKE '%body mist%' THEN 'Body_mist'
        WHEN ad_name ILIKE '%bollywood filter%' THEN 'Bollywood_filter'
        WHEN ad_name ILIKE '%bollywood%' THEN 'Bollywood'
        WHEN ad_name ILIKE '%brush%' THEN 'Brush'
        WHEN ad_name ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN ad_name ILIKE '%Dream kit%' THEN 'Combo'
        WHEN ad_name ILIKE '%combos%' THEN 'Combos'
        WHEN ad_name ILIKE '%Cover up%' THEN 'Cover_up'
        WHEN ad_name ILIKE '%creme mini 1%' THEN 'Creme'
        WHEN ad_name ILIKE '%Everstay%' THEN 'Everstay'
        WHEN ad_name ILIKE '%Everyday%' and ad_name not ILIKE '%face bright%' THEN 'Everyday'
        WHEN ad_name ILIKE '%face bright%' THEN 'Everyday_face_bright'
        WHEN ad_name ILIKE '%Eyeliner%' THEN 'Eyeliner'
        WHEN ad_name ILIKE '%Fab 5%' or ad_name ILIKE '%Fab 10%' THEN 'Fab 5'
        WHEN ad_name ILIKE '%Face gloss%' THEN 'Face_gloss'
        WHEN ad_name ILIKE '%Fearless%' THEN 'Fearless'
        WHEN ad_name ILIKE '%fragrance%' or ad_name ILIKE '%villain%' or ad_name ILIKE '%perfume%'  THEN 'fragrances'
        WHEN ad_name ILIKE '%Frizz free%' THEN 'Frizz_free'
        WHEN ad_name ILIKE '%Glam%' THEN 'Glam'
        WHEN ad_name ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN ad_name ILIKE '%H2O%' THEN 'H2O'
        WHEN ad_name ILIKE '%bold 4%' THEN 'Kajal'
        WHEN ad_name ILIKE '%Lip drip%' THEN 'Lip_drip'
        WHEN ad_name ILIKE '%define matte%' THEN 'Lip_liner'
        WHEN ad_name ILIKE '%lumi glow%' THEN 'Lumi_glow'
        WHEN ad_name ILIKE '%madness%' THEN 'Madness'
        WHEN ad_name ILIKE '%Makeup%' THEN 'Makeup'
        WHEN ad_name ILIKE '%Volumax Mascara%' or ad_name ILIKE '%Volumax%' THEN 'Mascara'
        WHEN ad_name ILIKE '%Matte Lipstick%' or ad_name ILIKE '%Very Matte%' THEN 'Matte_lipstick'
        WHEN ad_name ILIKE '%Midnight%' THEN 'Midnight'
        WHEN ad_name ILIKE '%Palmonas%' THEN 'Palmonas'
        WHEN ad_name ILIKE '%Pink therapy%' THEN 'Pink_therapy'
        WHEN ad_name ILIKE '%pri Matte%' THEN 'Prime_matte'
        WHEN ad_name ILIKE '%Pro hd%' THEN 'Pro_hd'
        WHEN ad_name ILIKE '%See me shine%' THEN 'See_me_shine'
        WHEN ad_name ILIKE '%korean%' or ad_name ilike '%Skincare__24K Gold %' THEN 'Serum'
        WHEN ad_name ILIKE '%shine forever%' THEN 'Shine_forever'
        WHEN ad_name ILIKE '%Liquid Sindoor%' THEN 'Liquid_sindoor'
        WHEN ad_name ILIKE '%Stay forever%' THEN 'Stay_forever'
        WHEN ad_name ILIKE '%Stay with me%' THEN 'Stay_with_me'
        WHEN ad_name ILIKE '%sucker%' THEN 'Sucker'
        WHEN ad_name ILIKE '%spf%' and ad_name ILIKE '%sunscreen%' THEN 'Sunscreen'
        WHEN ad_name ILIKE '%tip tip%' THEN 'Tip_tip'
        WHEN ad_name ILIKE '%toner%' THEN 'Toner'
        WHEN ad_name ILIKE '%You are blushing%' THEN 'You_are_blushing'
        WHEN ad_name ILIKE '%Glowing Liquid Highlighter%' THEN 'You_are_glowing'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS grp1_Meta_princess,
  COALESCE(SUM(CASE WHEN campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS grp1_Meta_Body_mist,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS grp1_Meta_Bollywood_filter,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS grp1_Meta_Bollywood,
  COALESCE(SUM(CASE WHEN campaign_group = 'Brush' THEN metric ELSE 0 END), 0) AS grp1_Meta_Brush,
  COALESCE(SUM(CASE WHEN campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS grp1_Meta_Color_fix,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS grp1_Meta_Combo,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS grp1_Meta_Combos,
  COALESCE(SUM(CASE WHEN campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS grp1_Meta_Cover_up,
  COALESCE(SUM(CASE WHEN campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS grp1_Meta_Creme,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS grp1_Meta_Everstay,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS grp1_Meta_Everyday,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS grp1_Meta_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS grp1_Meta_Eyeliner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fab 5' THEN metric ELSE 0 END), 0) AS grp1_Meta_Fab5,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS grp1_Meta_Face_gloss,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS grp1_Meta_Fearless,
  COALESCE(SUM(CASE WHEN campaign_group = 'fragrances' THEN metric ELSE 0 END), 0) AS grp1_Meta_fragrances,
  COALESCE(SUM(CASE WHEN campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS grp1_Meta_Frizz_free,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS grp1_Meta_Glam,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS grp1_Meta_Glitterish,
  COALESCE(SUM(CASE WHEN campaign_group = 'H2O' THEN metric ELSE 0 END), 0) AS grp1_Meta_H2O,
  COALESCE(SUM(CASE WHEN campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS grp1_Meta_Kajal,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_drip' THEN metric ELSE 0 END), 0) AS grp1_Meta_Lip_drip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS grp1_Meta_Lip_liner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS grp1_Meta_Lumi_glow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS grp1_Meta_Madness,
  COALESCE(SUM(CASE WHEN campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS grp1_Meta_Makeup,
  COALESCE(SUM(CASE WHEN campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS grp1_Meta_Mascara,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS grp1_Meta_Matte_lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS grp1_Meta_Midnight,
  COALESCE(SUM(CASE WHEN campaign_group = 'Palmonas' THEN metric ELSE 0 END), 0) AS grp1_Meta_Palmonas,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS grp1_Meta_Pink_therapy,
  COALESCE(SUM(CASE WHEN campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS grp1_Meta_Prime_matte,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS grp1_Meta_Pro_hd,
  COALESCE(SUM(CASE WHEN campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS grp1_Meta_See_me_shine,
  COALESCE(SUM(CASE WHEN campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS grp1_Meta_Serum,
  COALESCE(SUM(CASE WHEN campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS grp1_Meta_Shine_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Liquid_sindoor' THEN metric ELSE 0 END), 0) AS grp1_Meta_Liquid_sindoor,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS grp1_Meta_Stay_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS grp1_Meta_Stay_with_me,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS grp1_Meta_Sucker,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS grp1_Meta_Sunscreen,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS grp1_Meta_Tip_tip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS grp1_Meta_Toner,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS grp1_Meta_You_are_blushing,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS grp1_Meta_You_are_glowing,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS grp1_Meta_others_unmapped,
  sum(metric) as Meta_all 
  FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);
-- Query returned successfully in 26 min 28 secs.


create table DS_GOOGLE_ADS as (
WITH base AS (
  SELECT 
    campaign_date,
    campaign_type,
    campaign_name,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) = 'Karnataka'), 0) AS Karnataka,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Tamil Nadu', 'Puducherry')), 0) AS Tamil_Nadu,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Gujarat', 'Dadra and Nagar Haveli and Daman and Diu', 'Daman and Diu')), 0) AS Gujarat,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) = 'Kerala'), 0) AS Kerala,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) = 'Odisha'), 0) AS Odisha,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Goa', 'Maharashtra')), 0) AS Maha,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(SUM(spend) FILTER (WHERE COALESCE(geo_state, geo_region) IN ('Assam', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Nagaland', 'Sikkim', 'Mizoram')), 0) AS NE
  FROM renee_gads.renee_gads_cmp_geo_2022_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30'
  GROUP BY campaign_date, campaign_type, campaign_name
)
,unpivoted AS (
  SELECT campaign_date AS "Date", 'APT' AS "Geo", campaign_type, campaign_name, APT AS metric FROM base
  UNION ALL SELECT campaign_date, 'Maha', campaign_type, campaign_name, Maha FROM base
  UNION ALL SELECT campaign_date, 'Karnataka', campaign_type, campaign_name, Karnataka FROM base
  UNION ALL SELECT campaign_date, 'Delhi_UP_H', campaign_type, campaign_name, Delhi_UP_H FROM base
  UNION ALL SELECT campaign_date, 'Tamil_Nadu', campaign_type, campaign_name, Tamil_Nadu FROM base
  UNION ALL SELECT campaign_date, 'Gujarat', campaign_type, campaign_name, Gujarat FROM base
  UNION ALL SELECT campaign_date, 'West_Bengal', campaign_type, campaign_name, West_Bengal FROM base
  UNION ALL SELECT campaign_date, 'PB_HP_JK', campaign_type, campaign_name, PB_HP_JK FROM base
  UNION ALL SELECT campaign_date, 'Rajasthan', campaign_type, campaign_name, Rajasthan FROM base
  UNION ALL SELECT campaign_date, 'Kerala', campaign_type, campaign_name, Kerala FROM base
  UNION ALL SELECT campaign_date, 'MP', campaign_type, campaign_name, MP FROM base
  UNION ALL SELECT campaign_date, 'Odisha', campaign_type, campaign_name, Odisha FROM base
  UNION ALL SELECT campaign_date, 'NE', campaign_type, campaign_name, NE FROM base
  UNION ALL SELECT campaign_date, 'BiharJ', campaign_type, campaign_name, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE
      WHEN campaign_type = 'SEARCH' and campaign_name ILIKE '%brand%' THEN 'google_search_brand'
      WHEN campaign_type = 'SEARCH' and campaign_name not ILIKE '%brand%' THEN 'google_search_non_brand'
      else 'NA'
    END AS google_search,
    CASE 
      WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
      WHEN campaign_type = 'VIDEO' then 'VIDEO'
      WHEN campaign_type = 'SEARCH' then 'SEARCH'
      WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
      WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
      WHEN campaign_type = 'MULTI_CHANNEL' then 'MULTI_CHANNEL'
      WHEN campaign_type = 'DISPLAY' then 'DISPLAY'
      ELSE 'others'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS Google_Demand_gen,
  COALESCE(SUM(CASE WHEN campaign_group = 'DISPLAY' THEN metric ELSE 0 END), 0) AS Google_DISPLAY,
  COALESCE(SUM(CASE WHEN campaign_group = 'MULTI_CHANNEL' THEN metric ELSE 0 END), 0) AS Google_UAC,
  COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS Google_Perf_Max,
  COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS Google_Search,
  COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS SHOPPING,
  COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS Google_others,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_brand' THEN metric ELSE 0 END), 0) AS Google_search_brand,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_non_brand' THEN metric ELSE 0 END), 0) AS Google_search_non_brand,
  sum(metric) as Google_all
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

--Query returned successfully in 8 secs 259 msec.


CREATE table DS_ALL_MP_ORDERS AS (
WITH 
-- Pre-categorize products once to avoid repeated ILIKE operations
product_categories AS (
  SELECT DISTINCT
    sku_name,
    CASE 
      WHEN sku_name ILIKE '%princess%' THEN 'princess'
      WHEN sku_name ILIKE '%midnight%' AND sku_name NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN sku_name ILIKE '%blush%' THEN 'blush'
      WHEN sku_name ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN sku_name ILIKE '%Bollywood%' AND sku_name NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN sku_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN sku_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN sku_name ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN sku_name ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN sku_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN sku_name ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN sku_name ILIKE '%free pouch%' AND sku_name NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN sku_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN sku_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN sku_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN sku_name ILIKE '%Everyday%' AND sku_name NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN sku_name ILIKE '%Everyday%' AND sku_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN sku_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN sku_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN sku_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN sku_name ILIKE '%eyeliner%' AND sku_name NOT ILIKE '%glitterish%' AND sku_name NOT ILIKE '%everyday%' AND sku_name NOT ILIKE '%midnight%' AND sku_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN sku_name ILIKE '%Eyeshadow%' AND sku_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN sku_name ILIKE '%fab 5%' AND sku_name ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN sku_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN sku_name ILIKE '%face base%' THEN 'Face_base'
      WHEN sku_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN sku_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN sku_name ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN sku_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN sku_name ILIKE '%parfum%' OR sku_name ILIKE '%perfume%' OR sku_name ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN sku_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN sku_name ILIKE '%glam%' THEN 'Glam'
      WHEN sku_name ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN sku_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN sku_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN sku_name ILIKE '%kajal%' THEN 'Kajal'
      WHEN sku_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN sku_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN sku_name ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN sku_name ILIKE '%Marble Lipstick%' OR sku_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN sku_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN sku_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN sku_name ILIKE '%Lumi glow%' OR sku_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN sku_name ILIKE '%madness%' AND sku_name NOT ILIKE '%makeup%' AND sku_name NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN sku_name ILIKE '%makeup%' OR sku_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN sku_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN sku_name ILIKE '%Mascara%' AND sku_name NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN sku_name ILIKE '%mask%' THEN 'Mask'
      WHEN sku_name ILIKE '%Matcha%' THEN 'Matcha'
      WHEN sku_name ILIKE '%Matte Lipstick%' OR sku_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN sku_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN sku_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN sku_name ILIKE '%nail%' AND sku_name NOT ILIKE '%coat%' AND sku_name NOT ILIKE '%Stick On Nails%' AND sku_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN sku_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN sku_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN sku_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN sku_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN sku_name ILIKE '%pro%' AND sku_name NOT ILIKE '%hd%' AND sku_name NOT ILIKE '%everyday%' AND sku_name NOT ILIKE '%makeup%' AND sku_name NOT ILIKE '%eyeshadow%' AND sku_name NOT ILIKE '%lipstick%' AND sku_name NOT ILIKE '%banana powder%' AND sku_name NOT ILIKE '%proof%' THEN 'Pro'
      WHEN sku_name ILIKE '%pro%' AND (sku_name ILIKE '%hd%' OR sku_name ILIKE '%makeup%' OR sku_name ILIKE '%eyeshadow%' OR sku_name ILIKE '%lipstick%' OR sku_name ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN sku_name ILIKE '%See Me Shine%' AND sku_name NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN sku_name ILIKE '%serum%' AND sku_name NOT ILIKE '%everyday face bright%' AND sku_name NOT ILIKE '%matcha%' AND sku_name NOT ILIKE '%pink theraphy%' AND sku_name NOT ILIKE '%face%' AND sku_name NOT ILIKE '%snail%' AND sku_name NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN sku_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN sku_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN sku_name ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN sku_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN sku_name ILIKE '%Stay With Me%' AND sku_name NOT ILIKE '%duo%' AND sku_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN sku_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN sku_name ILIKE '%Sunscreen%' AND sku_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN sku_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN sku_name ILIKE '%Toner%' THEN 'Toner'
      WHEN (sku_name ILIKE '%pouch%' OR sku_name ILIKE '%superblender%' OR sku_name ILIKE '%brush%') AND sku_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN sku_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN sku_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group
  FROM renee_orders.renee_all_market_orders_may2025_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30'
),
-- Aggregate with geo mapping - single pass through data
categorized AS (
  SELECT 
    o.order_date AS "Date",
    o.marketplace,
    p.campaign_group,
    CASE 
      WHEN TRIM(o.state) = 'KARNATAKA' THEN 'Karnataka'
      WHEN TRIM(o.state) IN ('UTTARAKHAND', 'UTTAR PRADESH', 'DELHI', 'HARYANA') THEN 'Delhi_UP_H'
      WHEN TRIM(o.state) IN ('TAMIL NADU', 'PONDICHERRY') THEN 'Tamil_Nadu'
      WHEN TRIM(o.state) IN ('GUJARAT', 'DAMAN AND DIU') THEN 'Gujarat'
      WHEN TRIM(o.state) = 'WEST BENGAL' THEN 'West_Bengal'
      WHEN TRIM(o.state) = 'RAJASTHAN' THEN 'Rajasthan'
      WHEN TRIM(o.state) = 'KERALA' THEN 'Kerala'
      WHEN TRIM(o.state) = 'ODISHA' THEN 'Odisha'
      WHEN TRIM(o.state) IN ('GOA', 'MAHARASHTRA') THEN 'Maha'
      WHEN TRIM(o.state) IN ('TELANGANA', 'ANDRA PRADESH', 'ANDHRA PRADESH') THEN 'APT'
      WHEN TRIM(o.state) IN ('BIHAR', 'JHARKHAND') THEN 'BiharJ'
      WHEN TRIM(o.state) IN ('CHATTISGARH', 'MADHYA PRADESH') THEN 'MP'
      WHEN TRIM(o.state) IN ('CHANDIGARH', 'PUNJAB', 'JAMMU & KASHMIR', 'HIMACHAL PRADESH') THEN 'PB_HP_JK'
      WHEN TRIM(o.state) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 'MANIPUR', 'MIZORAM', 'SIKKIM', 'NAGALAND') THEN 'NE'
    END AS "Geo",
    SUM(o.total_qty) AS metric
  FROM renee_orders.renee_all_market_orders_may2025_aug2025 o
  INNER JOIN product_categories p ON o.sku_name = p.sku_name
  WHERE o.order_date BETWEEN '2024-01-01' AND '2025-11-30'
  GROUP BY o.order_date, o.marketplace, p.campaign_group, "Geo"
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS AMAZON_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS AMAZON_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS AMAZON_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS AMAZON_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS AMAZON_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS AMAZON_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS AMAZON_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS AMAZON_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS AMAZON_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS AMAZON_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS AMAZON_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS AMAZON_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS AMAZON_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS AMAZON_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS AMAZON_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS AMAZON_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS AMAZON_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS AMAZON_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS AMAZON_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS AMAZON_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS AMAZON_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS AMAZON_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS AMAZON_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS AMAZON_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS AMAZON_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS AMAZON_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS AMAZON_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS AMAZON_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS AMAZON_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS AMAZON_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS AMAZON_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS AMAZON_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS AMAZON_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS AMAZON_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS AMAZON_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS AMAZON_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS AMAZON_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS AMAZON_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS AMAZON_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS AMAZON_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS AMAZON_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS AMAZON_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS AMAZON_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS AMAZON_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS AMAZON_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS AMAZON_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS AMAZON_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS AMAZON_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS AMAZON_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS AMAZON_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS AMAZON_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS AMAZON_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS AMAZON_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS AMAZON_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS AMAZON_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS AMAZON_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS AMAZON_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS AMAZON_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS AMAZON_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS AMAZON_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS AMAZON_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS AMAZON_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS AMAZON_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS AMAZON_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS AMAZON_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS AMAZON_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS AMAZON_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS AMAZON_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS AMAZON_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS AMAZON_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS AMAZON_others_unmapped,
  
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS BIGBASKET_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS BIGBASKET_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS BIGBASKET_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS BIGBASKET_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS BIGBASKET_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS BIGBASKET_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS BIGBASKET_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS BIGBASKET_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS BIGBASKET_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS BIGBASKET_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS BIGBASKET_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS BIGBASKET_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS BIGBASKET_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS BIGBASKET_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS BIGBASKET_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS BIGBASKET_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS BIGBASKET_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS BIGBASKET_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS BIGBASKET_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS BIGBASKET_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS BIGBASKET_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS BIGBASKET_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS BIGBASKET_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS BIGBASKET_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS BIGBASKET_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS BIGBASKET_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS BIGBASKET_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS BIGBASKET_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS BIGBASKET_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS BIGBASKET_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS BIGBASKET_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS BIGBASKET_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS BIGBASKET_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS BIGBASKET_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS BIGBASKET_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS BIGBASKET_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS BIGBASKET_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS BIGBASKET_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS BIGBASKET_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS BIGBASKET_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS BIGBASKET_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS BIGBASKET_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS BIGBASKET_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS BIGBASKET_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS BIGBASKET_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS BIGBASKET_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS BIGBASKET_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS BIGBASKET_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS BIGBASKET_others_unmapped,
    
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS FLIPKART_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS FLIPKART_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS FLIPKART_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS FLIPKART_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS FLIPKART_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS FLIPKART_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS FLIPKART_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS FLIPKART_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS FLIPKART_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS FLIPKART_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS FLIPKART_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS FLIPKART_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS FLIPKART_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS FLIPKART_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS FLIPKART_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS FLIPKART_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS FLIPKART_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS FLIPKART_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS FLIPKART_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS FLIPKART_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS FLIPKART_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS FLIPKART_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS FLIPKART_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS FLIPKART_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS FLIPKART_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS FLIPKART_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS FLIPKART_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS FLIPKART_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS FLIPKART_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS FLIPKART_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS FLIPKART_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS FLIPKART_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS FLIPKART_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS FLIPKART_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS FLIPKART_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS FLIPKART_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS FLIPKART_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS FLIPKART_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS FLIPKART_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS FLIPKART_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS FLIPKART_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS FLIPKART_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS FLIPKART_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS FLIPKART_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS FLIPKART_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS FLIPKART_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS FLIPKART_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS FLIPKART_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS FLIPKART_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS FLIPKART_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS FLIPKART_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS FLIPKART_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS FLIPKART_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS FLIPKART_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS FLIPKART_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS FLIPKART_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS FLIPKART_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS FLIPKART_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS FLIPKART_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS FLIPKART_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS FLIPKART_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS FLIPKART_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS FLIPKART_others_unmapped,
  
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS MEESHO_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS MEESHO_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS MEESHO_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS MEESHO_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS MEESHO_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS MEESHO_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS MEESHO_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS MEESHO_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS MEESHO_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS MEESHO_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS MEESHO_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS MEESHO_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS MEESHO_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS MEESHO_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS MEESHO_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS MEESHO_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS MEESHO_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS MEESHO_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS MEESHO_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS MEESHO_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS MEESHO_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS MEESHO_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS MEESHO_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS MEESHO_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS MEESHO_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS MEESHO_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS MEESHO_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS MEESHO_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS MEESHO_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS MEESHO_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS MEESHO_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS MEESHO_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS MEESHO_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS MEESHO_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS MEESHO_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS MEESHO_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS MEESHO_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS MEESHO_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS MEESHO_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS MEESHO_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS MEESHO_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS MEESHO_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS MEESHO_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS MEESHO_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS MEESHO_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS MEESHO_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS MEESHO_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS MEESHO_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS MEESHO_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS MEESHO_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS MEESHO_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS MEESHO_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS MEESHO_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS MEESHO_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS MEESHO_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS MEESHO_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS MEESHO_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS MEESHO_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS MEESHO_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS MEESHO_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS MEESHO_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS MEESHO_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS MEESHO_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS MEESHO_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS MEESHO_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS MEESHO_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS MEESHO_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS MEESHO_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS MEESHO_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS MEESHO_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS MEESHO_others_unmapped,
  
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS MYNTRA_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS MYNTRA_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS MYNTRA_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS MYNTRA_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS MYNTRA_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS MYNTRA_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS MYNTRA_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS MYNTRA_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS MYNTRA_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS MYNTRA_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS MYNTRA_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS MYNTRA_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS MYNTRA_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS MYNTRA_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS MYNTRA_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS MYNTRA_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS MYNTRA_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS MYNTRA_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS MYNTRA_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS MYNTRA_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS MYNTRA_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS MYNTRA_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS MYNTRA_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS MYNTRA_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS MYNTRA_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS MYNTRA_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS MYNTRA_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS MYNTRA_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS MYNTRA_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS MYNTRA_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS MYNTRA_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS MYNTRA_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS MYNTRA_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS MYNTRA_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS MYNTRA_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS MYNTRA_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS MYNTRA_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS MYNTRA_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS MYNTRA_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS MYNTRA_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS MYNTRA_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS MYNTRA_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS MYNTRA_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS MYNTRA_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS MYNTRA_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS MYNTRA_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS MYNTRA_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS MYNTRA_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS MYNTRA_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS MYNTRA_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS MYNTRA_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS MYNTRA_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS MYNTRA_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS MYNTRA_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS MYNTRA_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS MYNTRA_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS MYNTRA_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS MYNTRA_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS MYNTRA_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS MYNTRA_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS MYNTRA_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS MYNTRA_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS MYNTRA_others_unmapped,
  
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS NYKAA_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS NYKAA_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS NYKAA_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS NYKAA_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS NYKAA_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS NYKAA_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS NYKAA_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS NYKAA_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS NYKAA_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS NYKAA_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS NYKAA_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS NYKAA_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS NYKAA_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS NYKAA_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS NYKAA_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS NYKAA_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS NYKAA_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS NYKAA_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS NYKAA_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS NYKAA_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS NYKAA_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS NYKAA_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS NYKAA_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS NYKAA_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS NYKAA_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS NYKAA_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS NYKAA_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS NYKAA_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS NYKAA_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS NYKAA_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS NYKAA_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS NYKAA_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS NYKAA_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS NYKAA_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS NYKAA_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS NYKAA_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS NYKAA_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS NYKAA_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS NYKAA_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS NYKAA_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS NYKAA_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS NYKAA_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS NYKAA_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS NYKAA_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS NYKAA_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS NYKAA_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS NYKAA_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS NYKAA_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS NYKAA_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS NYKAA_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS NYKAA_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS NYKAA_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS NYKAA_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS NYKAA_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS NYKAA_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS NYKAA_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS NYKAA_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS NYKAA_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS NYKAA_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS NYKAA_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS NYKAA_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS NYKAA_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS NYKAA_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS NYKAA_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS NYKAA_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS NYKAA_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS NYKAA_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS NYKAA_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS NYKAA_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS NYKAA_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS NYKAA_others_unmapped,
  
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS OTHER_B2C_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS OTHER_B2C_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS OTHER_B2C_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS OTHER_B2C_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS OTHER_B2C_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS OTHER_B2C_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS OTHER_B2C_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS OTHER_B2C_others_unmapped,
  
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS PURPLLE_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS PURPLLE_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS PURPLLE_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS PURPLLE_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS PURPLLE_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS PURPLLE_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS PURPLLE_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS PURPLLE_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS PURPLLE_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS PURPLLE_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS PURPLLE_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS PURPLLE_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS PURPLLE_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS PURPLLE_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS PURPLLE_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS PURPLLE_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS PURPLLE_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS PURPLLE_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS PURPLLE_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS PURPLLE_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS PURPLLE_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS PURPLLE_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS PURPLLE_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS PURPLLE_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS PURPLLE_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS PURPLLE_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS PURPLLE_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS PURPLLE_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS PURPLLE_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS PURPLLE_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS PURPLLE_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS PURPLLE_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS PURPLLE_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS PURPLLE_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS PURPLLE_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS PURPLLE_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS PURPLLE_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS PURPLLE_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS PURPLLE_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS PURPLLE_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS PURPLLE_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS PURPLLE_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS PURPLLE_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS PURPLLE_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS PURPLLE_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS PURPLLE_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS PURPLLE_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS PURPLLE_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS PURPLLE_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS PURPLLE_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS PURPLLE_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS PURPLLE_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS PURPLLE_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS PURPLLE_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS PURPLLE_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS PURPLLE_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS PURPLLE_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS PURPLLE_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS PURPLLE_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS PURPLLE_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS PURPLLE_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS PURPLLE_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS PURPLLE_others_unmapped,
  
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS RELIANCE_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS RELIANCE_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS RELIANCE_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS RELIANCE_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS RELIANCE_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS RELIANCE_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS RELIANCE_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS RELIANCE_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS RELIANCE_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS RELIANCE_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS RELIANCE_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS RELIANCE_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS RELIANCE_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS RELIANCE_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS RELIANCE_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS RELIANCE_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS RELIANCE_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS RELIANCE_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS RELIANCE_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS RELIANCE_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS RELIANCE_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS RELIANCE_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS RELIANCE_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS RELIANCE_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS RELIANCE_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS RELIANCE_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS RELIANCE_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS RELIANCE_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS RELIANCE_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS RELIANCE_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS RELIANCE_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS RELIANCE_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS RELIANCE_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS RELIANCE_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS RELIANCE_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS RELIANCE_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS RELIANCE_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS RELIANCE_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS RELIANCE_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS RELIANCE_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS RELIANCE_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS RELIANCE_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS RELIANCE_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS RELIANCE_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS RELIANCE_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS RELIANCE_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS RELIANCE_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS RELIANCE_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS RELIANCE_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS RELIANCE_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS RELIANCE_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS RELIANCE_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS RELIANCE_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS RELIANCE_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS RELIANCE_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS RELIANCE_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS RELIANCE_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS RELIANCE_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS RELIANCE_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS RELIANCE_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS RELIANCE_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS RELIANCE_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS RELIANCE_others_unmapped,
    
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS WEBSITE_princess,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS WEBSITE_Midnight,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS WEBSITE_blush,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS WEBSITE_Body_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS WEBSITE_Bollywood,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS WEBSITE_Bollywood_filter,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS WEBSITE_Brushes,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS WEBSITE_Color_fix,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS WEBSITE_Combo,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS WEBSITE_Combos,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS WEBSITE_Cover_up,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS WEBSITE_Creme,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS WEBSITE_Everstay,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS WEBSITE_Everyday,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS WEBSITE_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS WEBSITE_Eye_stick,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyebrow,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyelashes,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyeliner,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyeshadow,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS WEBSITE_Fab_5,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS WEBSITE_Fab_bullet,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_base,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_mist,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS WEBSITE_Fearless,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS WEBSITE_Fragrances,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS WEBSITE_Frizz_free,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS WEBSITE_Glam,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS WEBSITE_Glitterish,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS WEBSITE_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS WEBSITE_Highlighter_cream,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS WEBSITE_Kajal,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS WEBSITE_Lip_Drip,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS WEBSITE_Lip_Gloss,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS WEBSITE_Lip_liner,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS WEBSITE_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS WEBSITE_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS WEBSITE_Look_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS WEBSITE_Lumi_glow,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS WEBSITE_Madness,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS WEBSITE_Makeup,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS WEBSITE_Mascara,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS WEBSITE_Mask,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS WEBSITE_Matcha,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS WEBSITE_Matte_lipstick,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS WEBSITE_Matte_liquid,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS WEBSITE_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS WEBSITE_Nail_paint,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS WEBSITE_PALMONAS,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS WEBSITE_Pink_therapy,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS WEBSITE_Prime_matte,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS WEBSITE_Primer,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS WEBSITE_Pro,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS WEBSITE_Pro_hd,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS WEBSITE_See_me_shine,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS WEBSITE_Serum,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS WEBSITE_Shine_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS WEBSITE_Shiner,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS WEBSITE_Sindoor,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS WEBSITE_Stay_forever,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS WEBSITE_Stay_with_me,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS WEBSITE_Sucker,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS WEBSITE_Sunscreen,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS WEBSITE_Tip_tip,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS WEBSITE_Toner,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS WEBSITE_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS WEBSITE_You_are_blushing,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS WEBSITE_You_are_glowing,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS WEBSITE_others_unmapped
  
FROM categorized
WHERE "Geo" IS NOT NULL
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);



create table DS_D2C_COSMETICS_ORDERS2 as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry','Pondicherry', 'Tamilnadu')), 0) AS Tamil_Nadu,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli', 'Dadra & Nagar Haveli', 'Daman and Diu', 'Daman & Diu')), 0) AS Gujarat,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Kerala'), 0) AS Kerala,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra', 'orlem market')), 0) AS Maha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Assam', 'Megalaya', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM renee_orders.renee_d2c_cosmetics_orders_jan2023_nov2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30' and order_or_return = 'order' and orders != '0' and product_title is not null
  GROUP BY order_date, product_title
)
,
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi_UP_H', product_title, Delhi_UP_H FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PB_HP_JK', product_title, PB_HP_JK FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
        WHEN product_title ILIKE '%princess%' THEN 'princess'

        WHEN product_title ILIKE '%blush%' THEN 'blush'
        WHEN product_title ILIKE '%Body Mist%' THEN 'Body_mist'
        WHEN product_title ILIKE '%Bollywood%' and product_title not ILIKE '%filter%' THEN 'Bollywood'
        WHEN product_title ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
        WHEN product_title ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
        WHEN product_title ILIKE '%makeup brush%' THEN 'Brushes'
        WHEN product_title ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN product_title ILIKE '%Dream Kit Mini%' THEN 'Combo'
        WHEN product_title ILIKE '%Power Play Kit%' THEN 'Combos'
        WHEN product_title ILIKE '%free pouch%' and product_title not ilike '%makeup%' THEN 'Combos'
        WHEN product_title ILIKE '%Cover Up hair%' THEN 'Cover_up'
        WHEN product_title ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
        WHEN product_title ILIKE '%Everstay Long Stay%' THEN 'Everstay'
        WHEN product_title ILIKE '%Everyday%' and product_title not ILIKE '%Face birght%' THEN 'Everyday'
        WHEN product_title ILIKE '%Everyday%' and product_title ILIKE '%Face birght%' THEN 'Everyday_face_bright'
        WHEN product_title ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
        WHEN product_title ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
        WHEN product_title ILIKE '%False Eyelashes%' THEN 'Eyelashes'
        WHEN product_title ILIKE '%eyeliner%' and product_title not ILIKE '%glitterish%' and product_title not ILIKE '%everyday%' and product_title not ILIKE '%midnight%' and product_title not ILIKE '%pro hd%' THEN 'Eyeliner'
        WHEN product_title ILIKE '%Eyeshadow%' and product_title not ILIKE '%fearless%' THEN 'Eyeshadow'
        WHEN product_title ILIKE '%fab 5%' and product_title ILIKE '%fab 10%' THEN 'Fab_5'
        WHEN product_title ILIKE '%fab bullet%' THEN 'Fab_bullet'
        WHEN product_title ILIKE '%face base%' THEN 'Face_base'
        WHEN product_title ILIKE '%Day & Night Cream%' THEN 'Face_cream'
        WHEN product_title ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
        WHEN product_title ILIKE '%Face Mist%' THEN 'Face_mist'
        WHEN product_title ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
        WHEN product_title ILIKE '%parfum%' or product_title ILIKE '%perfume%' or product_title ILIKE '%fragrances%' THEN 'Fragrances'
        WHEN product_title ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
        WHEN product_title ILIKE '%glam%' THEN 'Glam'
        WHEN product_title ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN product_title ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
        WHEN product_title ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
        WHEN product_title ILIKE '%kajal%' THEN 'Kajal'
        WHEN product_title ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
        WHEN product_title ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
        WHEN product_title ILIKE '%lip liner%' THEN 'Lip_liner'
        WHEN product_title ILIKE '%Marble Lipstick%' or product_title ilike '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
        WHEN product_title ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
        WHEN product_title ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
        WHEN product_title ILIKE '%Lumi glow%' or product_title ilike '%lumi-glow%' THEN 'Lumi_glow'
        WHEN product_title ILIKE '%madness%' and product_title not ILIKE '%makeup%' and product_title not ILIKE '%midnight%' THEN 'Madness'
        WHEN product_title ILIKE '%makeup%' or product_title ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
        WHEN product_title ILIKE '%Marble Liquid Lipstick%'  THEN 'Lipstick'
        WHEN product_title ILIKE '%Mascara%' and product_title not ILIKE '%midnight%' THEN 'Mascara'
        WHEN product_title ILIKE '%mask%' THEN 'Mask'
        WHEN product_title ILIKE '%Matcha%' THEN 'Matcha'
        WHEN product_title ILIKE '%Matte Lipstick%' or product_title ilike '%Holographic Pouch%' THEN 'Matte_lipstick'
        WHEN product_title ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
        WHEN product_title ILIKE '%midnight%' THEN 'Midnight'
        WHEN product_title ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
        WHEN product_title ILIKE '%nail%' and product_title not ILIKE '%coat%' and product_title not ILIKE '%Stick On Nails%' and product_title not ILIKE '%Twist & Erase%' THEN 'Nail_paint'
        WHEN product_title ILIKE '%PALMONAS%' THEN 'PALMONAS'
        WHEN product_title ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
        WHEN product_title ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
        WHEN product_title ILIKE '%Centre Stage Primer%' THEN 'Primer'
        WHEN product_title ILIKE '%pro%' and product_title not ILIKE '%hd%' and product_title not ILIKE '%everyday%' and product_title not ILIKE '%makeup%' and product_title not ILIKE '%eyeshadow%' 
        and product_title not ILIKE '%lipstick%' and product_title not ILIKE '%banana powder%' and product_title not ILIKE '%proof%'  THEN 'Pro'
        WHEN product_title ILIKE '%pro%' and (product_title ILIKE '%hd%' or product_title ILIKE '%makeup%' or product_title ILIKE '%eyeshadow%' 
        or product_title ILIKE '%lipstick%' or product_title ILIKE '%banana powder%') THEN 'Pro_hd'
        WHEN product_title ILIKE '%See Me Shine%' and product_title not ILIKE '%lip%' THEN 'See_me_shine'
        WHEN product_title ILIKE '%serum%' and product_title not ILIKE '%everyday face bright%' and product_title not ILIKE '%matcha%' and product_title not ILIKE '%pink theraphy%' 
        and product_title not ILIKE '%face%' and product_title not ILIKE '%snail%' and product_title not ILIKE '%eyebrow%' THEN 'Serum'
        WHEN product_title ILIKE '%Shine Forever%' THEN 'Shine_forever'
        WHEN product_title ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
        WHEN product_title ILIKE '%sindoor%' THEN 'Sindoor'
        WHEN product_title ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN ' Stay_forever'
        WHEN product_title ILIKE '%Stay With Me%' and product_title not ILIKE '%duo%' and product_title not ILIKE '%mini%' THEN 'Stay_with_me'
        WHEN product_title ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
        WHEN product_title ILIKE '%Sunscreen%' and product_title not ILIKE '%invicible%' THEN 'Sunscreen'
        WHEN product_title ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
        WHEN product_title ILIKE '%Toner%' THEN 'Toner'
        WHEN (product_title ILIKE '%pouch%' or product_title ILIKE '%superblender%' or product_title ILIKE '%brush%') and product_title not ILIKE '%lit%' THEN 'Tools_and_accessories'
        WHEN product_title ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
        WHEN product_title ILIKE '%You Are glowing%' THEN 'You_are_glowing'
	else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_princess,
  COALESCE(SUM(CASE WHEN campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Midnight,
  COALESCE(SUM(CASE WHEN campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_blush,
  COALESCE(SUM(CASE WHEN campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Body_mist,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Bollywood,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Bollywood_filter,
  COALESCE(SUM(CASE WHEN campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Brushes,
  COALESCE(SUM(CASE WHEN campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Color_fix,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Combo,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Combos,
  COALESCE(SUM(CASE WHEN campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Cover_up,
  COALESCE(SUM(CASE WHEN campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Creme,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Everstay,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Everyday,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Eye_stick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Eyebrow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Eyelashes,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Eyeliner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Eyeshadow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Fab_5,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Fab_bullet,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Face_base,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Face_cream,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Face_gloss,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Face_mist,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Fearless,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Fragrances,
  COALESCE(SUM(CASE WHEN campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Frizz_free,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Glam,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Glitterish,
  COALESCE(SUM(CASE WHEN campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Highlighter_cream,
  COALESCE(SUM(CASE WHEN campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Kajal,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Lip_Drip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Lip_Gloss,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Lip_liner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Look_Makeup,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Lumi_glow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Madness,
  COALESCE(SUM(CASE WHEN campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Makeup,
  COALESCE(SUM(CASE WHEN campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Mascara,
  COALESCE(SUM(CASE WHEN campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Mask,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Matcha,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Matte_lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Matte_liquid,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Nail_paint,
  COALESCE(SUM(CASE WHEN campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_PALMONAS,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Pink_therapy,
  COALESCE(SUM(CASE WHEN campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Prime_matte,
  COALESCE(SUM(CASE WHEN campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Primer,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Pro,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Pro_hd,
  COALESCE(SUM(CASE WHEN campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_See_me_shine,
  COALESCE(SUM(CASE WHEN campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Serum,
  COALESCE(SUM(CASE WHEN campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Shine_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Shiner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Sindoor,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Stay_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Stay_with_me,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Sucker,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Sunscreen,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Tip_tip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Toner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_You_are_blushing,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_You_are_glowing,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS d2c_cosmetics_others_unmapped,
	sum(metric) as d2c_cosmetics_ALL
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);

-- Query returned successfully in 1 hr 52 min.










create table DS_D2C_PRINCESS_ORDERS as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
     COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Karnataka'), 0) AS Karnataka,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Uttarakhand', 'Uttar Pradesh','Delhi','Haryana')), 0) AS Delhi_UP_H,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Tamil Nadu', 'Puducherry','Pondicherry', 'Tamilnadu')), 0) AS Tamil_Nadu,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Gujarat', 'Dadra and Nagar Haveli', 'Dadra & Nagar Haveli', 'Daman and Diu', 'Daman & Diu')), 0) AS Gujarat,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'West Bengal'), 0) AS West_Bengal,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Rajasthan'), 0) AS Rajasthan,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Kerala'), 0) AS Kerala,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region = 'Odisha'), 0) AS Odisha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Goa', 'Maharashtra', 'orlem market')), 0) AS Maha,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Telangana', 'Andhra Pradesh')), 0) AS APT,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Bihar', 'Jharkhand')), 0) AS BiharJ,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chhattisgarh', 'Madhya Pradesh')), 0) AS MP,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Chandigarh', 'Punjab','Jammu and Kashmir','Himachal Pradesh')), 0) AS PB_HP_JK,
    COALESCE(count(distinct order_id) FILTER (WHERE shipping_region IN ('Assam', 'Megalaya', 'Meghalaya', 'Tripura', 'Arunachal Pradesh', 'Manipur', 'Sikkim', 'Nagaland', 'Mizoram')), 0) AS NE
  FROM renee_orders.renee_d2c_princess_orders_jan2023_nov2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30' and order_or_return = 'order' and orders != '0'
  GROUP BY order_date, product_title
),
unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi_UP_H', product_title, Delhi_UP_H FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PB_HP_JK', product_title, PB_HP_JK FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
)
select sum(metric) from unpivoted

,
categorized AS (
  SELECT 
    "Date",
    "Geo",
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  sum(metric) as D2C_Y_princess_Princess
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);



create TABLE DS_DISCOUNT_ORDERS as (
WITH base AS (
  SELECT 
    order_date,
    product_title,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'KARNATAKA'), 0) AS Karnataka,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('UTTARAKHAND', 'UTTAR PRADESH','DELHI','HARYANA')), 0) AS Delhi_UP_H,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('TAMIL NADU', 'PUDUCHERRY')), 0) AS Tamil_Nadu,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('GUJARAT', 'THE DADRA AND NAGAR HAVELI AND DAMAN AND DIU')), 0) AS Gujarat,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'WEST BENGAL'), 0) AS West_Bengal,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'RAJASTHAN'), 0) AS Rajasthan,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'KERALA'), 0) AS Kerala,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) = 'ODISHA'), 0) AS Odisha,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('GOA', 'MAHARASHTRA')), 0) AS Maha,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('TELANGANA', 'ANDHRA PRADESH')), 0) AS APT,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('BIHAR', 'JHARKHAND')), 0) AS BiharJ,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('CHHATTISGARH', 'MADHYA PRADESH')), 0) AS MP,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('CHANDIGARH', 'PUNJAB','JAMMU AND KASHMIR','HIMACHAL PRADESH')), 0) AS PB_HP_JK,
    COALESCE(SUM(orders) FILTER (WHERE UPPER(region) IN ('ASSAM', 'MEGHALAYA', 'TRIPURA', 'ARUNACHAL PRADESH', 
    'MANIPUR', 'SIKKIM', 'NAGALAND', 'MIZORAM', 'ANDAMAN AND NICOBAR ISLANDS')), 0) AS NE
  FROM renee_orders.renee_sales_discount_marketing
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30'
  GROUP BY order_date, product_title
)
,unpivoted AS (
  SELECT order_date AS "Date", 'APT' AS "Geo", product_title, APT AS metric FROM base
  UNION ALL SELECT order_date, 'Maha', product_title, Maha FROM base
  UNION ALL SELECT order_date, 'Karnataka', product_title, Karnataka FROM base
  UNION ALL SELECT order_date, 'Delhi_UP_H', product_title, Delhi_UP_H FROM base
  UNION ALL SELECT order_date, 'Tamil_Nadu', product_title, Tamil_Nadu FROM base
  UNION ALL SELECT order_date, 'Gujarat', product_title, Gujarat FROM base
  UNION ALL SELECT order_date, 'West_Bengal', product_title, West_Bengal FROM base
  UNION ALL SELECT order_date, 'PB_HP_JK', product_title, PB_HP_JK FROM base
  UNION ALL SELECT order_date, 'Rajasthan', product_title, Rajasthan FROM base
  UNION ALL SELECT order_date, 'Kerala', product_title, Kerala FROM base
  UNION ALL SELECT order_date, 'MP', product_title, MP FROM base
  UNION ALL SELECT order_date, 'Odisha', product_title, Odisha FROM base
  UNION ALL SELECT order_date, 'NE', product_title, NE FROM base
  UNION ALL SELECT order_date, 'BiharJ', product_title, BiharJ FROM base
),
categorized AS (
  SELECT 
    "Date",
    "Geo",
    CASE 
        WHEN product_title ILIKE '%princess%' THEN 'princess'

        WHEN product_title ILIKE '%blush%' THEN 'blush'
        WHEN product_title ILIKE '%Body Mist%' THEN 'Body_mist'
        WHEN product_title ILIKE '%Bollywood%' and product_title not ILIKE '%filter%' THEN 'Bollywood'
        WHEN product_title ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
        WHEN product_title ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
        WHEN product_title ILIKE '%makeup brush%' THEN 'Brushes'
        WHEN product_title ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN product_title ILIKE '%Dream Kit Mini%' THEN 'Combo'
        WHEN product_title ILIKE '%Power Play Kit%' THEN 'Combos'
        WHEN product_title ILIKE '%free pouch%' and product_title not ilike '%makeup%' THEN 'Combos'
        WHEN product_title ILIKE '%Cover Up hair%' THEN 'Cover_up'
        WHEN product_title ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
        WHEN product_title ILIKE '%Everstay Long Stay%' THEN 'Everstay'
        WHEN product_title ILIKE '%Everyday%' and product_title not ILIKE '%Face birght%' THEN 'Everyday'
        WHEN product_title ILIKE '%Everyday%' and product_title ILIKE '%Face birght%' THEN 'Everyday_face_bright'
        WHEN product_title ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
        WHEN product_title ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
        WHEN product_title ILIKE '%False Eyelashes%' THEN 'Eyelashes'
        WHEN product_title ILIKE '%eyeliner%' and product_title not ILIKE '%glitterish%' and product_title not ILIKE '%everyday%' and product_title not ILIKE '%midnight%' and product_title not ILIKE '%pro hd%' THEN 'Eyeliner'
        WHEN product_title ILIKE '%Eyeshadow%' and product_title not ILIKE '%fearless%' THEN 'Eyeshadow'
        WHEN product_title ILIKE '%fab 5%' and product_title ILIKE '%fab 10%' THEN 'Fab_5'
        WHEN product_title ILIKE '%fab bullet%' THEN 'Fab_bullet'
        WHEN product_title ILIKE '%face base%' THEN 'Face_base'
        WHEN product_title ILIKE '%Day & Night Cream%' THEN 'Face_cream'
        WHEN product_title ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
        WHEN product_title ILIKE '%Face Mist%' THEN 'Face_mist'
        WHEN product_title ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
        WHEN product_title ILIKE '%parfum%' or product_title ILIKE '%perfume%' or product_title ILIKE '%fragrances%' THEN 'Fragrances'
        WHEN product_title ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
        WHEN product_title ILIKE '%glam%' THEN 'Glam'
        WHEN product_title ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN product_title ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
        WHEN product_title ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
        WHEN product_title ILIKE '%kajal%' THEN 'Kajal'
        WHEN product_title ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
        WHEN product_title ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
        WHEN product_title ILIKE '%lip liner%' THEN 'Lip_liner'
        WHEN product_title ILIKE '%Marble Lipstick%' or product_title ilike '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
        WHEN product_title ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
        WHEN product_title ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
        WHEN product_title ILIKE '%Lumi glow%' or product_title ilike '%lumi-glow%' THEN 'Lumi_glow'
        WHEN product_title ILIKE '%madness%' and product_title not ILIKE '%makeup%' and product_title not ILIKE '%midnight%' THEN 'Madness'
        WHEN product_title ILIKE '%makeup%' or product_title ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
        WHEN product_title ILIKE '%Marble Liquid Lipstick%'  THEN 'Lipstick'
        WHEN product_title ILIKE '%Mascara%' and product_title not ILIKE '%midnight%' THEN 'Mascara'
        WHEN product_title ILIKE '%mask%' THEN 'Mask'
        WHEN product_title ILIKE '%Matcha%' THEN 'Matcha'
        WHEN product_title ILIKE '%Matte Lipstick%' or product_title ilike '%Holographic Pouch%' THEN 'Matte_lipstick'
        WHEN product_title ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
        WHEN product_title ILIKE '%midnight%' THEN 'Midnight'
        WHEN product_title ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
        WHEN product_title ILIKE '%nail%' and product_title not ILIKE '%coat%' and product_title not ILIKE '%Stick On Nails%' and product_title not ILIKE '%Twist & Erase%' THEN 'Nail_paint'
        WHEN product_title ILIKE '%PALMONAS%' THEN 'PALMONAS'
        WHEN product_title ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
        WHEN product_title ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
        WHEN product_title ILIKE '%Centre Stage Primer%' THEN 'Primer'
        WHEN product_title ILIKE '%pro%' and product_title not ILIKE '%hd%' and product_title not ILIKE '%everyday%' and product_title not ILIKE '%makeup%' and product_title not ILIKE '%eyeshadow%' 
        and product_title not ILIKE '%lipstick%' and product_title not ILIKE '%banana powder%' and product_title not ILIKE '%proof%'  THEN 'Pro'
        WHEN product_title ILIKE '%pro%' and (product_title ILIKE '%hd%' or product_title ILIKE '%makeup%' or product_title ILIKE '%eyeshadow%' 
        or product_title ILIKE '%lipstick%' or product_title ILIKE '%banana powder%') THEN 'Pro_hd'
        WHEN product_title ILIKE '%See Me Shine%' and product_title not ILIKE '%lip%' THEN 'See_me_shine'
        WHEN product_title ILIKE '%serum%' and product_title not ILIKE '%everyday face bright%' and product_title not ILIKE '%matcha%' and product_title not ILIKE '%pink theraphy%' 
        and product_title not ILIKE '%face%' and product_title not ILIKE '%snail%' and product_title not ILIKE '%eyebrow%' THEN 'Serum'
        WHEN product_title ILIKE '%Shine Forever%' THEN 'Shine_forever'
        WHEN product_title ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
        WHEN product_title ILIKE '%sindoor%' THEN 'Sindoor'
        WHEN product_title ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN ' Stay_forever'
        WHEN product_title ILIKE '%Stay With Me%' and product_title not ILIKE '%duo%' and product_title not ILIKE '%mini%' THEN 'Stay_with_me'
        WHEN product_title ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
        WHEN product_title ILIKE '%Sunscreen%' and product_title not ILIKE '%invicible%' THEN 'Sunscreen'
        WHEN product_title ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
        WHEN product_title ILIKE '%Toner%' THEN 'Toner'
        WHEN (product_title ILIKE '%pouch%' or product_title ILIKE '%superblender%' or product_title ILIKE '%brush%') and product_title not ILIKE '%lit%' THEN 'Tools_and_accessories'
        WHEN product_title ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
        WHEN product_title ILIKE '%You Are glowing%' THEN 'You_are_glowing'
	      else 'others_unmapped'
    END AS campaign_group,
    metric
  FROM unpivoted
)
SELECT 
  "Date",
  "Geo",
  COALESCE(SUM(CASE WHEN campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS discount_princess,
  COALESCE(SUM(CASE WHEN campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS discount_Midnight,
  COALESCE(SUM(CASE WHEN campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS discount_blush,
  COALESCE(SUM(CASE WHEN campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS discount_Body_mist,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS discount_Bollywood,
  COALESCE(SUM(CASE WHEN campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS discount_Bollywood_filter,
  COALESCE(SUM(CASE WHEN campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS discount_Brushes,
  COALESCE(SUM(CASE WHEN campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS discount_Color_fix,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS discount_Combo,
  COALESCE(SUM(CASE WHEN campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS discount_Combos,
  COALESCE(SUM(CASE WHEN campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS discount_Cover_up,
  COALESCE(SUM(CASE WHEN campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS discount_Creme,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS discount_Everstay,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS discount_Everyday,
  COALESCE(SUM(CASE WHEN campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS discount_Everyday_face_bright,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS discount_Eye_stick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS discount_Eyebrow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS discount_Eyelashes,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS discount_Eyeliner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS discount_Eyeshadow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS discount_Fab_5,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS discount_Fab_bullet,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS discount_Face_base,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS discount_Face_cream,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS discount_Face_gloss,
  COALESCE(SUM(CASE WHEN campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS discount_Face_mist,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS discount_Fearless,
  COALESCE(SUM(CASE WHEN campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS discount_Fragrances,
  COALESCE(SUM(CASE WHEN campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS discount_Frizz_free,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS discount_Glam,
  COALESCE(SUM(CASE WHEN campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS discount_Glitterish,
  COALESCE(SUM(CASE WHEN campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS discount_H2O_Hydrating,
  COALESCE(SUM(CASE WHEN campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS discount_Highlighter_cream,
  COALESCE(SUM(CASE WHEN campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS discount_Kajal,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS discount_Lip_Drip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS discount_Lip_Gloss,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS discount_Lip_liner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS discount_Lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS discount_Liquid_Lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS discount_Look_Makeup,
  COALESCE(SUM(CASE WHEN campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS discount_Lumi_glow,
  COALESCE(SUM(CASE WHEN campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS discount_Madness,
  COALESCE(SUM(CASE WHEN campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS discount_Makeup,
  COALESCE(SUM(CASE WHEN campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS discount_Mascara,
  COALESCE(SUM(CASE WHEN campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS discount_Mask,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS discount_Matcha,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS discount_Matte_lipstick,
  COALESCE(SUM(CASE WHEN campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS discount_Matte_liquid,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS discount_Tinted_moisturiser,
  COALESCE(SUM(CASE WHEN campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS discount_Nail_paint,
  COALESCE(SUM(CASE WHEN campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS discount_PALMONAS,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS discount_Pink_therapy,
  COALESCE(SUM(CASE WHEN campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS discount_Prime_matte,
  COALESCE(SUM(CASE WHEN campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS discount_Primer,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS discount_Pro,
  COALESCE(SUM(CASE WHEN campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS discount_Pro_hd,
  COALESCE(SUM(CASE WHEN campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS discount_See_me_shine,
  COALESCE(SUM(CASE WHEN campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS discount_Serum,
  COALESCE(SUM(CASE WHEN campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS discount_Shine_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS discount_Shiner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS discount_Sindoor,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS discount_Stay_forever,
  COALESCE(SUM(CASE WHEN campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS discount_Stay_with_me,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS discount_Sucker,
  COALESCE(SUM(CASE WHEN campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS discount_Sunscreen,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS discount_Tip_tip,
  COALESCE(SUM(CASE WHEN campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS discount_Toner,
  COALESCE(SUM(CASE WHEN campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS discount_Tools_and_accessories,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_blushing' THEN metric ELSE 0 END), 0) AS discount_You_are_blushing,
  COALESCE(SUM(CASE WHEN campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS discount_You_are_glowing,
  COALESCE(SUM(CASE WHEN campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS discount_others_unmapped
FROM categorized
GROUP BY "Date", "Geo"
ORDER BY "Date", "Geo"
);
-- Query returned successfully in 5 min 8 secs.



create table DS_google_nogeo_orders as (
with categorized as(
SELECT 
	campaign_date as "Date",
    CASE
      WHEN campaign_type = 'SEARCH' and campaign_name ILIKE '%brand%' THEN 'google_search_brand'
      WHEN campaign_type = 'SEARCH' and campaign_name not ILIKE '%brand%' THEN 'google_search_non_brand'
      else 'NA'
    END AS google_search,
    CASE 
      WHEN campaign_type = 'PERFORMANCE_MAX' then 'PERFORMANCE_MAX'
      WHEN campaign_type = 'VIDEO' then 'VIDEO'
      WHEN campaign_type = 'SEARCH' then 'SEARCH'
      WHEN campaign_type = 'DEMAND_GEN' then 'DEMAND_GEN'
      WHEN campaign_type = 'SHOPPING' then 'SHOPPING'
      WHEN campaign_type = 'MULTI_CHANNEL' then 'MULTI_CHANNEL'
      WHEN campaign_type = 'DISPLAY' then 'DISPLAY'
      ELSE 'others'
    END AS campaign_group,
    spend as metric
  FROM renee_gads.renee_gads_cmp_geo_2022_2025
  WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30' and (geo_state is null and geo_region = 'India Urban')
  )
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN campaign_group = 'DEMAND_GEN' THEN metric ELSE 0 END), 0) AS Google_Demand_gen_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'DISPLAY' THEN metric ELSE 0 END), 0) AS Google_DISPLAY_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'MULTI_CHANNEL' THEN metric ELSE 0 END), 0) AS Google_UAC_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'PERFORMANCE_MAX' THEN metric ELSE 0 END), 0) AS Google_Perf_Max_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'SEARCH' THEN metric ELSE 0 END), 0) AS Google_Search_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'SHOPPING' THEN metric ELSE 0 END), 0) AS SHOPPING_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'VIDEO' THEN metric ELSE 0 END), 0) AS Google_Video_national,
  COALESCE(SUM(CASE WHEN campaign_group = 'others' THEN metric ELSE 0 END), 0) AS Google_others_national,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_brand' THEN metric ELSE 0 END), 0) AS Google_search_brand_national,
  COALESCE(SUM(CASE WHEN google_search = 'google_search_non_brand' THEN metric ELSE 0 END), 0) AS Google_search_non_brand_national,
  sum(metric) as Google_all_national
FROM categorized
GROUP BY "Date"
ORDER BY "Date");


CREATE table DS_all_mp_nogeo_orders AS (
WITH 
-- Pre-categorize products once to avoid repeated ILIKE operations
product_categories AS (
  SELECT DISTINCT
    sku_name,
    CASE 
      WHEN sku_name ILIKE '%princess%' THEN 'princess'
      WHEN sku_name ILIKE '%midnight%' AND sku_name NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN sku_name ILIKE '%blush%' THEN 'blush'
      WHEN sku_name ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN sku_name ILIKE '%Bollywood%' AND sku_name NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN sku_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN sku_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN sku_name ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN sku_name ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN sku_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN sku_name ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN sku_name ILIKE '%free pouch%' AND sku_name NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN sku_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN sku_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN sku_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN sku_name ILIKE '%Everyday%' AND sku_name NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN sku_name ILIKE '%Everyday%' AND sku_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN sku_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN sku_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN sku_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN sku_name ILIKE '%eyeliner%' AND sku_name NOT ILIKE '%glitterish%' AND sku_name NOT ILIKE '%everyday%' AND sku_name NOT ILIKE '%midnight%' AND sku_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN sku_name ILIKE '%Eyeshadow%' AND sku_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN sku_name ILIKE '%fab 5%' AND sku_name ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN sku_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN sku_name ILIKE '%face base%' THEN 'Face_base'
      WHEN sku_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN sku_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN sku_name ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN sku_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN sku_name ILIKE '%parfum%' OR sku_name ILIKE '%perfume%' OR sku_name ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN sku_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN sku_name ILIKE '%glam%' THEN 'Glam'
      WHEN sku_name ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN sku_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN sku_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN sku_name ILIKE '%kajal%' THEN 'Kajal'
      WHEN sku_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN sku_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN sku_name ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN sku_name ILIKE '%Marble Lipstick%' OR sku_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN sku_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN sku_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN sku_name ILIKE '%Lumi glow%' OR sku_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN sku_name ILIKE '%madness%' AND sku_name NOT ILIKE '%makeup%' AND sku_name NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN sku_name ILIKE '%makeup%' OR sku_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN sku_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN sku_name ILIKE '%Mascara%' AND sku_name NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN sku_name ILIKE '%mask%' THEN 'Mask'
      WHEN sku_name ILIKE '%Matcha%' THEN 'Matcha'
      WHEN sku_name ILIKE '%Matte Lipstick%' OR sku_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN sku_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN sku_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN sku_name ILIKE '%nail%' AND sku_name NOT ILIKE '%coat%' AND sku_name NOT ILIKE '%Stick On Nails%' AND sku_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN sku_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN sku_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN sku_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN sku_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN sku_name ILIKE '%pro%' AND sku_name NOT ILIKE '%hd%' AND sku_name NOT ILIKE '%everyday%' AND sku_name NOT ILIKE '%makeup%' AND sku_name NOT ILIKE '%eyeshadow%' AND sku_name NOT ILIKE '%lipstick%' AND sku_name NOT ILIKE '%banana powder%' AND sku_name NOT ILIKE '%proof%' THEN 'Pro'
      WHEN sku_name ILIKE '%pro%' AND (sku_name ILIKE '%hd%' OR sku_name ILIKE '%makeup%' OR sku_name ILIKE '%eyeshadow%' OR sku_name ILIKE '%lipstick%' OR sku_name ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN sku_name ILIKE '%See Me Shine%' AND sku_name NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN sku_name ILIKE '%serum%' AND sku_name NOT ILIKE '%everyday face bright%' AND sku_name NOT ILIKE '%matcha%' AND sku_name NOT ILIKE '%pink theraphy%' AND sku_name NOT ILIKE '%face%' AND sku_name NOT ILIKE '%snail%' AND sku_name NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN sku_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN sku_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN sku_name ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN sku_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN sku_name ILIKE '%Stay With Me%' AND sku_name NOT ILIKE '%duo%' AND sku_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN sku_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN sku_name ILIKE '%Sunscreen%' AND sku_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN sku_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN sku_name ILIKE '%Toner%' THEN 'Toner'
      WHEN (sku_name ILIKE '%pouch%' OR sku_name ILIKE '%superblender%' OR sku_name ILIKE '%brush%') AND sku_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN sku_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN sku_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group
  FROM renee_orders.renee_all_market_orders_may2025_aug2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30'
    AND (state IS NULL OR state = '0')
),
-- Aggregate with categorization
categorized AS (
  SELECT 
    o.order_date AS "Date",
    o.marketplace,
    p.campaign_group,
    SUM(o.total_qty) AS metric
  FROM renee_orders.renee_all_market_orders_may2025_aug2025 o
  INNER JOIN product_categories p ON o.sku_name = p.sku_name
  WHERE o.order_date BETWEEN '2024-01-01' AND '2025-11-01'
    AND (o.state IS NULL OR o.state = '0')
  GROUP BY o.order_date, o.marketplace, p.campaign_group
)
-- Pivot to final format
SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS AMAZON_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS AMAZON_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS AMAZON_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS AMAZON_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS AMAZON_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS AMAZON_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS AMAZON_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS AMAZON_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS AMAZON_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS AMAZON_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS AMAZON_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS AMAZON_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS AMAZON_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS AMAZON_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS AMAZON_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS AMAZON_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS AMAZON_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS AMAZON_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS AMAZON_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS AMAZON_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS AMAZON_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS AMAZON_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS AMAZON_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS AMAZON_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS AMAZON_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS AMAZON_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS AMAZON_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS AMAZON_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS AMAZON_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS AMAZON_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS AMAZON_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS AMAZON_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS AMAZON_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS AMAZON_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS AMAZON_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS AMAZON_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS AMAZON_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS AMAZON_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS AMAZON_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS AMAZON_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS AMAZON_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS AMAZON_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS AMAZON_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS AMAZON_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS AMAZON_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS AMAZON_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS AMAZON_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS AMAZON_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS AMAZON_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS AMAZON_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS AMAZON_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS AMAZON_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS AMAZON_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS AMAZON_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS AMAZON_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS AMAZON_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS AMAZON_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS AMAZON_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS AMAZON_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS AMAZON_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS AMAZON_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS AMAZON_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS AMAZON_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS AMAZON_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS AMAZON_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS AMAZON_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS AMAZON_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS AMAZON_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS AMAZON_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS AMAZON_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'AMAZON' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS AMAZON_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS BIGBASKET_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS BIGBASKET_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS BIGBASKET_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS BIGBASKET_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS BIGBASKET_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS BIGBASKET_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS BIGBASKET_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS BIGBASKET_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS BIGBASKET_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS BIGBASKET_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS BIGBASKET_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS BIGBASKET_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS BIGBASKET_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS BIGBASKET_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS BIGBASKET_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS BIGBASKET_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS BIGBASKET_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS BIGBASKET_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS BIGBASKET_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS BIGBASKET_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS BIGBASKET_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS BIGBASKET_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS BIGBASKET_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS BIGBASKET_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS BIGBASKET_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS BIGBASKET_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS BIGBASKET_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS BIGBASKET_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS BIGBASKET_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS BIGBASKET_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS BIGBASKET_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS BIGBASKET_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS BIGBASKET_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS BIGBASKET_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS BIGBASKET_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS BIGBASKET_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS BIGBASKET_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS BIGBASKET_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS BIGBASKET_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS BIGBASKET_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS BIGBASKET_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS BIGBASKET_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS BIGBASKET_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS BIGBASKET_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS BIGBASKET_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS BIGBASKET_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS BIGBASKET_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS BIGBASKET_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS BIGBASKET_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS BIGBASKET_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS BIGBASKET_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS BIGBASKET_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS BIGBASKET_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS BIGBASKET_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'BIGBASKET' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS BIGBASKET_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS FLIPKART_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS FLIPKART_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS FLIPKART_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS FLIPKART_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS FLIPKART_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS FLIPKART_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS FLIPKART_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS FLIPKART_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS FLIPKART_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS FLIPKART_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS FLIPKART_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS FLIPKART_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS FLIPKART_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS FLIPKART_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS FLIPKART_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS FLIPKART_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS FLIPKART_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS FLIPKART_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS FLIPKART_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS FLIPKART_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS FLIPKART_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS FLIPKART_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS FLIPKART_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS FLIPKART_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS FLIPKART_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS FLIPKART_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS FLIPKART_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS FLIPKART_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS FLIPKART_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS FLIPKART_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS FLIPKART_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS FLIPKART_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS FLIPKART_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS FLIPKART_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS FLIPKART_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS FLIPKART_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS FLIPKART_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS FLIPKART_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS FLIPKART_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS FLIPKART_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS FLIPKART_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS FLIPKART_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS FLIPKART_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS FLIPKART_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS FLIPKART_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS FLIPKART_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS FLIPKART_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS FLIPKART_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS FLIPKART_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS FLIPKART_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS FLIPKART_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS FLIPKART_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS FLIPKART_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS FLIPKART_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS FLIPKART_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS FLIPKART_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS FLIPKART_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS FLIPKART_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS FLIPKART_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS FLIPKART_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS FLIPKART_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS FLIPKART_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS FLIPKART_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS FLIPKART_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'FLIPKART' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS FLIPKART_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS MEESHO_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS MEESHO_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS MEESHO_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS MEESHO_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS MEESHO_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS MEESHO_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS MEESHO_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS MEESHO_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS MEESHO_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS MEESHO_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS MEESHO_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS MEESHO_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS MEESHO_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS MEESHO_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS MEESHO_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS MEESHO_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS MEESHO_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS MEESHO_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS MEESHO_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS MEESHO_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS MEESHO_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS MEESHO_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS MEESHO_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS MEESHO_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS MEESHO_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS MEESHO_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS MEESHO_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS MEESHO_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS MEESHO_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS MEESHO_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS MEESHO_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS MEESHO_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS MEESHO_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS MEESHO_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS MEESHO_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS MEESHO_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS MEESHO_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS MEESHO_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS MEESHO_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS MEESHO_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS MEESHO_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS MEESHO_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS MEESHO_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS MEESHO_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS MEESHO_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS MEESHO_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS MEESHO_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS MEESHO_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS MEESHO_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS MEESHO_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS MEESHO_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS MEESHO_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS MEESHO_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS MEESHO_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS MEESHO_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS MEESHO_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS MEESHO_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS MEESHO_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS MEESHO_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS MEESHO_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS MEESHO_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS MEESHO_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS MEESHO_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS MEESHO_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS MEESHO_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS MEESHO_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS MEESHO_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS MEESHO_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS MEESHO_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS MEESHO_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MEESHO' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS MEESHO_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS MYNTRA_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS MYNTRA_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS MYNTRA_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS MYNTRA_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS MYNTRA_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS MYNTRA_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS MYNTRA_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS MYNTRA_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS MYNTRA_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS MYNTRA_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS MYNTRA_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS MYNTRA_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS MYNTRA_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS MYNTRA_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS MYNTRA_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS MYNTRA_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS MYNTRA_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS MYNTRA_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS MYNTRA_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS MYNTRA_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS MYNTRA_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS MYNTRA_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS MYNTRA_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS MYNTRA_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS MYNTRA_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS MYNTRA_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS MYNTRA_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS MYNTRA_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS MYNTRA_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS MYNTRA_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS MYNTRA_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS MYNTRA_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS MYNTRA_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS MYNTRA_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS MYNTRA_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS MYNTRA_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS MYNTRA_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS MYNTRA_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS MYNTRA_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS MYNTRA_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS MYNTRA_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS MYNTRA_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS MYNTRA_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS MYNTRA_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS MYNTRA_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS MYNTRA_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS MYNTRA_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS MYNTRA_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS MYNTRA_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS MYNTRA_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS MYNTRA_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS MYNTRA_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS MYNTRA_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS MYNTRA_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS MYNTRA_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS MYNTRA_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS MYNTRA_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS MYNTRA_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS MYNTRA_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS MYNTRA_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS MYNTRA_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS MYNTRA_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS MYNTRA_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS MYNTRA_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'MYNTRA' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS MYNTRA_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS NYKAA_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS NYKAA_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS NYKAA_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS NYKAA_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS NYKAA_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS NYKAA_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS NYKAA_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS NYKAA_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS NYKAA_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS NYKAA_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS NYKAA_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS NYKAA_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS NYKAA_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS NYKAA_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS NYKAA_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS NYKAA_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS NYKAA_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS NYKAA_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS NYKAA_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS NYKAA_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS NYKAA_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS NYKAA_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS NYKAA_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS NYKAA_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS NYKAA_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS NYKAA_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS NYKAA_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS NYKAA_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS NYKAA_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS NYKAA_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS NYKAA_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS NYKAA_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS NYKAA_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS NYKAA_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS NYKAA_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS NYKAA_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS NYKAA_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS NYKAA_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS NYKAA_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS NYKAA_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS NYKAA_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS NYKAA_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS NYKAA_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS NYKAA_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS NYKAA_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS NYKAA_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS NYKAA_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS NYKAA_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS NYKAA_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS NYKAA_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS NYKAA_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS NYKAA_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS NYKAA_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS NYKAA_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS NYKAA_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS NYKAA_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS NYKAA_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS NYKAA_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS NYKAA_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS NYKAA_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS NYKAA_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS NYKAA_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS NYKAA_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS NYKAA_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS NYKAA_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS NYKAA_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS NYKAA_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS NYKAA_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS NYKAA_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS NYKAA_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'NYKAA' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS NYKAA_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS OTHER_B2C_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS OTHER_B2C_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS OTHER_B2C_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS OTHER_B2C_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS OTHER_B2C_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS OTHER_B2C_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS OTHER_B2C_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS OTHER_B2C_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'OTHER B2C' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS OTHER_B2C_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS PURPLLE_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS PURPLLE_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS PURPLLE_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS PURPLLE_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS PURPLLE_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS PURPLLE_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS PURPLLE_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS PURPLLE_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS PURPLLE_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS PURPLLE_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS PURPLLE_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS PURPLLE_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS PURPLLE_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS PURPLLE_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS PURPLLE_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS PURPLLE_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS PURPLLE_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS PURPLLE_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS PURPLLE_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS PURPLLE_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS PURPLLE_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS PURPLLE_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS PURPLLE_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS PURPLLE_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS PURPLLE_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS PURPLLE_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS PURPLLE_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS PURPLLE_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS PURPLLE_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS PURPLLE_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS PURPLLE_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS PURPLLE_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS PURPLLE_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS PURPLLE_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS PURPLLE_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS PURPLLE_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS PURPLLE_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS PURPLLE_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS PURPLLE_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS PURPLLE_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS PURPLLE_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS PURPLLE_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS PURPLLE_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS PURPLLE_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS PURPLLE_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS PURPLLE_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS PURPLLE_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS PURPLLE_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS PURPLLE_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS PURPLLE_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS PURPLLE_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS PURPLLE_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS PURPLLE_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS PURPLLE_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS PURPLLE_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS PURPLLE_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS PURPLLE_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS PURPLLE_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS PURPLLE_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS PURPLLE_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS PURPLLE_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS PURPLLE_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS PURPLLE_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS PURPLLE_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'PURPLLE' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS PURPLLE_others_unmapped_national,
  
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS RELIANCE_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS RELIANCE_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS RELIANCE_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS RELIANCE_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS RELIANCE_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS RELIANCE_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS RELIANCE_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS RELIANCE_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS RELIANCE_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS RELIANCE_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS RELIANCE_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS RELIANCE_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS RELIANCE_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS RELIANCE_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS RELIANCE_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS RELIANCE_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS RELIANCE_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS RELIANCE_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS RELIANCE_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS RELIANCE_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS RELIANCE_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS RELIANCE_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS RELIANCE_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS RELIANCE_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS RELIANCE_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS RELIANCE_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS RELIANCE_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS RELIANCE_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS RELIANCE_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS RELIANCE_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS RELIANCE_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS RELIANCE_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS RELIANCE_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS RELIANCE_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS RELIANCE_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS RELIANCE_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS RELIANCE_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS RELIANCE_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS RELIANCE_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS RELIANCE_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS RELIANCE_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS RELIANCE_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS RELIANCE_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS RELIANCE_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS RELIANCE_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS RELIANCE_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS RELIANCE_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS RELIANCE_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS RELIANCE_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS RELIANCE_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS RELIANCE_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS RELIANCE_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS RELIANCE_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS RELIANCE_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS RELIANCE_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS RELIANCE_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS RELIANCE_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS RELIANCE_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS RELIANCE_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS RELIANCE_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS RELIANCE_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS RELIANCE_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS RELIANCE_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS RELIANCE_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'RELIANCE' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS RELIANCE_others_unmapped_national,

  
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS WEBSITE_princess_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS WEBSITE_Midnight_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS WEBSITE_blush_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS WEBSITE_Body_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS WEBSITE_Bollywood_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS WEBSITE_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS WEBSITE_Brushes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS WEBSITE_Color_fix_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS WEBSITE_Combo_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS WEBSITE_Combos_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS WEBSITE_Cover_up_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS WEBSITE_Creme_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS WEBSITE_Everstay_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS WEBSITE_Everyday_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS WEBSITE_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS WEBSITE_Eye_stick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyebrow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyelashes_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyeliner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS WEBSITE_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS WEBSITE_Fab_5_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS WEBSITE_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_base_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS WEBSITE_Face_mist_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS WEBSITE_Fearless_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS WEBSITE_Fragrances_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS WEBSITE_Frizz_free_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS WEBSITE_Glam_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS WEBSITE_Glitterish_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS WEBSITE_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS WEBSITE_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS WEBSITE_Kajal_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS WEBSITE_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS WEBSITE_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS WEBSITE_Lip_liner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS WEBSITE_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS WEBSITE_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS WEBSITE_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS WEBSITE_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS WEBSITE_Madness_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS WEBSITE_Makeup_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS WEBSITE_Mascara_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS WEBSITE_Mask_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS WEBSITE_Matcha_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS WEBSITE_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS WEBSITE_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS WEBSITE_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS WEBSITE_Nail_paint_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS WEBSITE_PALMONAS_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS WEBSITE_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS WEBSITE_Prime_matte_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS WEBSITE_Primer_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS WEBSITE_Pro_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS WEBSITE_Pro_hd_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS WEBSITE_See_me_shine_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS WEBSITE_Serum_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS WEBSITE_Shine_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS WEBSITE_Shiner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS WEBSITE_Sindoor_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS WEBSITE_Stay_forever_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS WEBSITE_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS WEBSITE_Sucker_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS WEBSITE_Sunscreen_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS WEBSITE_Tip_tip_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS WEBSITE_Toner_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS WEBSITE_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS WEBSITE_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS WEBSITE_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN marketplace = 'WEBSITE' and campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS WEBSITE_others_unmapped_national

FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);


CREATE TABLE ds3_zepto_orders_nogeo AS (
WITH categorized AS (
  SELECT 
    order_date AS "Date",
	CASE 
      WHEN campaignname ILIKE '%princess%' THEN 'princess'
      WHEN campaignname ILIKE '%midnight%' AND campaignname NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN campaignname ILIKE '%blush%' THEN 'blush'
      WHEN campaignname ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN campaignname ILIKE '%Bollywood%' AND campaignname NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN campaignname ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN campaignname ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN campaignname ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN campaignname ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN campaignname ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN campaignname ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN campaignname ILIKE '%free pouch%' AND campaignname NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN campaignname ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN campaignname ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN campaignname ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN campaignname ILIKE '%Everyday%' AND campaignname NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN campaignname ILIKE '%Everyday%' AND campaignname ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN campaignname ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN campaignname ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN campaignname ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN campaignname ILIKE '%eyeliner%' AND campaignname NOT ILIKE '%glitterish%' AND campaignname NOT ILIKE '%everyday%' AND campaignname NOT ILIKE '%midnight%' AND campaignname NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN campaignname ILIKE '%Eyeshadow%' AND campaignname NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN campaignname ILIKE '%fab 5%' AND campaignname ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN campaignname ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN campaignname ILIKE '%face base%' THEN 'Face_base'
      WHEN campaignname ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN campaignname ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN campaignname ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN campaignname ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN campaignname ILIKE '%parfum%' OR campaignname ILIKE '%perfume%' OR campaignname ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN campaignname ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN campaignname ILIKE '%glam%' THEN 'Glam'
      WHEN campaignname ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN campaignname ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN campaignname ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN campaignname ILIKE '%kajal%' THEN 'Kajal'
      WHEN campaignname ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN campaignname ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN campaignname ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN campaignname ILIKE '%Marble Lipstick%' OR campaignname ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN campaignname ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN campaignname ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN campaignname ILIKE '%Lumi glow%' OR campaignname ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN campaignname ILIKE '%madness%' AND campaignname NOT ILIKE '%makeup%' AND campaignname NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN campaignname ILIKE '%makeup%' OR campaignname ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN campaignname ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN campaignname ILIKE '%Mascara%' AND campaignname NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN campaignname ILIKE '%mask%' THEN 'Mask'
      WHEN campaignname ILIKE '%Matcha%' THEN 'Matcha'
      WHEN campaignname ILIKE '%Matte Lipstick%' OR campaignname ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN campaignname ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN campaignname ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN campaignname ILIKE '%nail%' AND campaignname NOT ILIKE '%coat%' AND campaignname NOT ILIKE '%Stick On Nails%' AND campaignname NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN campaignname ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN campaignname ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN campaignname ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN campaignname ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN campaignname ILIKE '%pro%' AND campaignname NOT ILIKE '%hd%' AND campaignname NOT ILIKE '%everyday%' AND campaignname NOT ILIKE '%makeup%' AND campaignname NOT ILIKE '%eyeshadow%' AND campaignname NOT ILIKE '%lipstick%' AND campaignname NOT ILIKE '%banana powder%' AND campaignname NOT ILIKE '%proof%' THEN 'Pro'
      WHEN campaignname ILIKE '%pro%' AND (campaignname ILIKE '%hd%' OR campaignname ILIKE '%makeup%' OR campaignname ILIKE '%eyeshadow%' OR campaignname ILIKE '%lipstick%' OR campaignname ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN campaignname ILIKE '%See Me Shine%' AND campaignname NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN campaignname ILIKE '%serum%' AND campaignname NOT ILIKE '%everyday face bright%' AND campaignname NOT ILIKE '%matcha%' AND campaignname NOT ILIKE '%pink theraphy%' AND campaignname NOT ILIKE '%face%' AND campaignname NOT ILIKE '%snail%' AND campaignname NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN campaignname ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN campaignname ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN campaignname ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN campaignname ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN campaignname ILIKE '%Stay With Me%' AND campaignname NOT ILIKE '%duo%' AND campaignname NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN campaignname ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN campaignname ILIKE '%Sunscreen%' AND campaignname NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN campaignname ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN campaignname ILIKE '%Toner%' THEN 'Toner'
      WHEN (campaignname ILIKE '%pouch%' OR campaignname ILIKE '%superblender%' OR campaignname ILIKE '%brush%') AND campaignname NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN campaignname ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN campaignname ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group,
	orders AS metric
  FROM renee_orders.renee_zepto_orders_may25_nov25 
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30' AND (state IS NULL OR state = '0')
 )
 SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN  campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS ZEPTO_princess_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS ZEPTO_Midnight_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS ZEPTO_blush_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS ZEPTO_Body_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS ZEPTO_Bollywood_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS ZEPTO_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS ZEPTO_Brushes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS ZEPTO_Color_fix_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS ZEPTO_Combo_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS ZEPTO_Combos_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS ZEPTO_Cover_up_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS ZEPTO_Creme_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS ZEPTO_Everstay_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS ZEPTO_Everyday_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS ZEPTO_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS ZEPTO_Eye_stick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyebrow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyelashes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyeliner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS ZEPTO_Fab_5_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS ZEPTO_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_base_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS ZEPTO_Fearless_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS ZEPTO_Fragrances_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS ZEPTO_Frizz_free_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS ZEPTO_Glam_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS ZEPTO_Glitterish_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS ZEPTO_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS ZEPTO_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS ZEPTO_Kajal_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_liner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS ZEPTO_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS ZEPTO_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS ZEPTO_Madness_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS ZEPTO_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS ZEPTO_Mascara_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS ZEPTO_Mask_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS ZEPTO_Matcha_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS ZEPTO_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS ZEPTO_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS ZEPTO_Nail_paint_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS ZEPTO_PALMONAS_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS ZEPTO_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS ZEPTO_Prime_matte_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS ZEPTO_Primer_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS ZEPTO_Pro_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS ZEPTO_Pro_hd_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS ZEPTO_See_me_shine_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS ZEPTO_Serum_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS ZEPTO_Shine_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS ZEPTO_Shiner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS ZEPTO_Sindoor_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS ZEPTO_Stay_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS ZEPTO_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS ZEPTO_Sucker_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS ZEPTO_Sunscreen_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS ZEPTO_Tip_tip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS ZEPTO_Toner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS ZEPTO_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS ZEPTO_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS ZEPTO_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS ZEPTO_others_unmapped_national
   FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);


CREATE TABLE ds3_swiggy_orders_nogeo AS (
WITH categorized AS (
  SELECT 
    order_date AS "Date",
	CASE 
   WHEN product_name ILIKE '%princess%' THEN 'princess'
      WHEN product_name ILIKE '%midnight%' AND product_name NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN product_name ILIKE '%blush%' THEN 'blush'
      WHEN product_name ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN product_name ILIKE '%Bollywood%' AND product_name NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN product_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN product_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN product_name ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN product_name ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN product_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN product_name ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN product_name ILIKE '%free pouch%' AND product_name NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN product_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN product_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN product_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN product_name ILIKE '%Everyday%' AND product_name NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN product_name ILIKE '%Everyday%' AND product_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN product_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN product_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN product_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN product_name ILIKE '%eyeliner%' AND product_name NOT ILIKE '%glitterish%' AND product_name NOT ILIKE '%everyday%' AND product_name NOT ILIKE '%midnight%' AND product_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN product_name ILIKE '%Eyeshadow%' AND product_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN product_name ILIKE '%fab 5%' AND product_name ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN product_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN product_name ILIKE '%face base%' THEN 'Face_base'
      WHEN product_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN product_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN product_name ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN product_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN product_name ILIKE '%parfum%' OR product_name ILIKE '%perfume%' OR product_name ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN product_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN product_name ILIKE '%glam%' THEN 'Glam'
      WHEN product_name ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN product_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN product_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN product_name ILIKE '%kajal%' THEN 'Kajal'
      WHEN product_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN product_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN product_name ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN product_name ILIKE '%Marble Lipstick%' OR product_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN product_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN product_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN product_name ILIKE '%Lumi glow%' OR product_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN product_name ILIKE '%madness%' AND product_name NOT ILIKE '%makeup%' AND product_name NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN product_name ILIKE '%makeup%' OR product_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN product_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN product_name ILIKE '%Mascara%' AND product_name NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN product_name ILIKE '%mask%' THEN 'Mask'
      WHEN product_name ILIKE '%Matcha%' THEN 'Matcha'
      WHEN product_name ILIKE '%Matte Lipstick%' OR product_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN product_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN product_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN product_name ILIKE '%nail%' AND product_name NOT ILIKE '%coat%' AND product_name NOT ILIKE '%Stick On Nails%' AND product_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN product_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN product_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN product_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN product_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN product_name ILIKE '%pro%' AND product_name NOT ILIKE '%hd%' AND product_name NOT ILIKE '%everyday%' AND product_name NOT ILIKE '%makeup%' AND product_name NOT ILIKE '%eyeshadow%' AND product_name NOT ILIKE '%lipstick%' AND product_name NOT ILIKE '%banana powder%' AND product_name NOT ILIKE '%proof%' THEN 'Pro'
      WHEN product_name ILIKE '%pro%' AND (product_name ILIKE '%hd%' OR product_name ILIKE '%makeup%' OR product_name ILIKE '%eyeshadow%' OR product_name ILIKE '%lipstick%' OR product_name ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN product_name ILIKE '%See Me Shine%' AND product_name NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN product_name ILIKE '%serum%' AND product_name NOT ILIKE '%everyday face bright%' AND product_name NOT ILIKE '%matcha%' AND product_name NOT ILIKE '%pink theraphy%' AND product_name NOT ILIKE '%face%' AND product_name NOT ILIKE '%snail%' AND product_name NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN product_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN product_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN product_name ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN product_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN product_name ILIKE '%Stay With Me%' AND product_name NOT ILIKE '%duo%' AND product_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN product_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN product_name ILIKE '%Sunscreen%' AND product_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN product_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN product_name ILIKE '%Toner%' THEN 'Toner'
      WHEN (product_name ILIKE '%pouch%' OR product_name ILIKE '%superblender%' OR product_name ILIKE '%brush%') AND product_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN product_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN product_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group,
	units_sold AS metric
  FROM renee_orders.renee_swiggy_orders_may2025_nov2025 
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30' AND (state IS NULL OR state = '0')
 )
 SELECT 
  "Date",
   COALESCE(SUM(CASE WHEN  campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS SWIGGY_princess_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS SWIGGY_Midnight_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS SWIGGY_blush_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS SWIGGY_Body_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS SWIGGY_Bollywood_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS SWIGGY_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS SWIGGY_Brushes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS SWIGGY_Color_fix_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS SWIGGY_Combo_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS SWIGGY_Combos_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS SWIGGY_Cover_up_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS SWIGGY_Creme_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS SWIGGY_Everstay_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS SWIGGY_Everyday_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS SWIGGY_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS SWIGGY_Eye_stick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyebrow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyelashes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyeliner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS SWIGGY_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS SWIGGY_Fab_5_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS SWIGGY_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_base_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS SWIGGY_Face_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS SWIGGY_Fearless_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS SWIGGY_Fragrances_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS SWIGGY_Frizz_free_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS SWIGGY_Glam_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS SWIGGY_Glitterish_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS SWIGGY_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS SWIGGY_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS SWIGGY_Kajal_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS SWIGGY_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS SWIGGY_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS SWIGGY_Lip_liner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS SWIGGY_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS SWIGGY_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS SWIGGY_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS SWIGGY_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS SWIGGY_Madness_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS SWIGGY_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS SWIGGY_Mascara_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS SWIGGY_Mask_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS SWIGGY_Matcha_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS SWIGGY_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS SWIGGY_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS SWIGGY_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS SWIGGY_Nail_paint_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS SWIGGY_PALMONAS_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS SWIGGY_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS SWIGGY_Prime_matte_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS SWIGGY_Primer_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS SWIGGY_Pro_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS SWIGGY_Pro_hd_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS SWIGGY_See_me_shine_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS SWIGGY_Serum_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS SWIGGY_Shine_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS SWIGGY_Shiner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS SWIGGY_Sindoor_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS SWIGGY_Stay_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS SWIGGY_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS SWIGGY_Sucker_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS SWIGGY_Sunscreen_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS SWIGGY_Tip_tip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS SWIGGY_Toner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS SWIGGY_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS SWIGGY_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS SWIGGY_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS SWIGGY_others_unmapped_national
  FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);
CREATE TABLE ds3_zepto_orders_nogeo AS (
WITH categorized AS (
  SELECT 
    order_date AS "Date",
	CASE 
      WHEN campaignname ILIKE '%princess%' THEN 'princess'
      WHEN campaignname ILIKE '%midnight%' AND campaignname NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN campaignname ILIKE '%blush%' THEN 'blush'
      WHEN campaignname ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN campaignname ILIKE '%Bollywood%' AND campaignname NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN campaignname ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN campaignname ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN campaignname ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN campaignname ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN campaignname ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN campaignname ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN campaignname ILIKE '%free pouch%' AND campaignname NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN campaignname ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN campaignname ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN campaignname ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN campaignname ILIKE '%Everyday%' AND campaignname NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN campaignname ILIKE '%Everyday%' AND campaignname ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN campaignname ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN campaignname ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN campaignname ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN campaignname ILIKE '%eyeliner%' AND campaignname NOT ILIKE '%glitterish%' AND campaignname NOT ILIKE '%everyday%' AND campaignname NOT ILIKE '%midnight%' AND campaignname NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN campaignname ILIKE '%Eyeshadow%' AND campaignname NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN campaignname ILIKE '%fab 5%' AND campaignname ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN campaignname ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN campaignname ILIKE '%face base%' THEN 'Face_base'
      WHEN campaignname ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN campaignname ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN campaignname ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN campaignname ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN campaignname ILIKE '%parfum%' OR campaignname ILIKE '%perfume%' OR campaignname ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN campaignname ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN campaignname ILIKE '%glam%' THEN 'Glam'
      WHEN campaignname ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN campaignname ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN campaignname ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN campaignname ILIKE '%kajal%' THEN 'Kajal'
      WHEN campaignname ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN campaignname ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN campaignname ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN campaignname ILIKE '%Marble Lipstick%' OR campaignname ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN campaignname ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN campaignname ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN campaignname ILIKE '%Lumi glow%' OR campaignname ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN campaignname ILIKE '%madness%' AND campaignname NOT ILIKE '%makeup%' AND campaignname NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN campaignname ILIKE '%makeup%' OR campaignname ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN campaignname ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN campaignname ILIKE '%Mascara%' AND campaignname NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN campaignname ILIKE '%mask%' THEN 'Mask'
      WHEN campaignname ILIKE '%Matcha%' THEN 'Matcha'
      WHEN campaignname ILIKE '%Matte Lipstick%' OR campaignname ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN campaignname ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN campaignname ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN campaignname ILIKE '%nail%' AND campaignname NOT ILIKE '%coat%' AND campaignname NOT ILIKE '%Stick On Nails%' AND campaignname NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN campaignname ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN campaignname ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN campaignname ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN campaignname ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN campaignname ILIKE '%pro%' AND campaignname NOT ILIKE '%hd%' AND campaignname NOT ILIKE '%everyday%' AND campaignname NOT ILIKE '%makeup%' AND campaignname NOT ILIKE '%eyeshadow%' AND campaignname NOT ILIKE '%lipstick%' AND campaignname NOT ILIKE '%banana powder%' AND campaignname NOT ILIKE '%proof%' THEN 'Pro'
      WHEN campaignname ILIKE '%pro%' AND (campaignname ILIKE '%hd%' OR campaignname ILIKE '%makeup%' OR campaignname ILIKE '%eyeshadow%' OR campaignname ILIKE '%lipstick%' OR campaignname ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN campaignname ILIKE '%See Me Shine%' AND campaignname NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN campaignname ILIKE '%serum%' AND campaignname NOT ILIKE '%everyday face bright%' AND campaignname NOT ILIKE '%matcha%' AND campaignname NOT ILIKE '%pink theraphy%' AND campaignname NOT ILIKE '%face%' AND campaignname NOT ILIKE '%snail%' AND campaignname NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN campaignname ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN campaignname ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN campaignname ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN campaignname ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN campaignname ILIKE '%Stay With Me%' AND campaignname NOT ILIKE '%duo%' AND campaignname NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN campaignname ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN campaignname ILIKE '%Sunscreen%' AND campaignname NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN campaignname ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN campaignname ILIKE '%Toner%' THEN 'Toner'
      WHEN (campaignname ILIKE '%pouch%' OR campaignname ILIKE '%superblender%' OR campaignname ILIKE '%brush%') AND campaignname NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN campaignname ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN campaignname ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group,
	orders AS metric
  FROM renee_orders.renee_zepto_orders_may25_nov25 
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30' AND (state IS NULL OR state = '0')
 )
 SELECT 
  "Date",
  COALESCE(SUM(CASE WHEN  campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS ZEPTO_princess_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS ZEPTO_Midnight_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS ZEPTO_blush_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS ZEPTO_Body_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS ZEPTO_Bollywood_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS ZEPTO_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS ZEPTO_Brushes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS ZEPTO_Color_fix_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS ZEPTO_Combo_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS ZEPTO_Combos_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS ZEPTO_Cover_up_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS ZEPTO_Creme_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS ZEPTO_Everstay_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS ZEPTO_Everyday_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS ZEPTO_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS ZEPTO_Eye_stick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyebrow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyelashes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyeliner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS ZEPTO_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS ZEPTO_Fab_5_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS ZEPTO_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_base_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS ZEPTO_Face_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS ZEPTO_Fearless_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS ZEPTO_Fragrances_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS ZEPTO_Frizz_free_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS ZEPTO_Glam_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS ZEPTO_Glitterish_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS ZEPTO_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS ZEPTO_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS ZEPTO_Kajal_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS ZEPTO_Lip_liner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS ZEPTO_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS ZEPTO_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS ZEPTO_Madness_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS ZEPTO_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS ZEPTO_Mascara_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS ZEPTO_Mask_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS ZEPTO_Matcha_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS ZEPTO_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS ZEPTO_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS ZEPTO_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS ZEPTO_Nail_paint_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS ZEPTO_PALMONAS_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS ZEPTO_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS ZEPTO_Prime_matte_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS ZEPTO_Primer_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS ZEPTO_Pro_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS ZEPTO_Pro_hd_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS ZEPTO_See_me_shine_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS ZEPTO_Serum_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS ZEPTO_Shine_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS ZEPTO_Shiner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS ZEPTO_Sindoor_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS ZEPTO_Stay_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS ZEPTO_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS ZEPTO_Sucker_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS ZEPTO_Sunscreen_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS ZEPTO_Tip_tip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS ZEPTO_Toner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS ZEPTO_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS ZEPTO_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS ZEPTO_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS ZEPTO_others_unmapped_national
   FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);


CREATE TABLE ds3_blinkit_orders_nogeo AS (
WITH categorized AS (
  SELECT 
    order_date AS "Date",
	CASE 
 WHEN item_name ILIKE '%princess%' THEN 'princess'
      WHEN item_name ILIKE '%midnight%' AND item_name NOT ILIKE '%nail paint%' THEN 'Midnight'
      WHEN item_name ILIKE '%blush%' THEN 'blush'
      WHEN item_name ILIKE '%Body Mist%' THEN 'Body_mist'
      WHEN item_name ILIKE '%Bollywood%' AND item_name NOT ILIKE '%filter%' THEN 'Bollywood'
      WHEN item_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
      WHEN item_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
      WHEN item_name ILIKE '%makeup brush%' THEN 'Brushes'
      WHEN item_name ILIKE '%Color Fix%' THEN 'Color_fix'
      WHEN item_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
      WHEN item_name ILIKE '%Power Play Kit%' THEN 'Combos'
      WHEN item_name ILIKE '%free pouch%' AND item_name NOT ILIKE '%makeup%' THEN 'Combos'
      WHEN item_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
      WHEN item_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
      WHEN item_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
      WHEN item_name ILIKE '%Everyday%' AND item_name NOT ILIKE '%Face birght%' THEN 'Everyday'
      WHEN item_name ILIKE '%Everyday%' AND item_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
      WHEN item_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
      WHEN item_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
      WHEN item_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
      WHEN item_name ILIKE '%eyeliner%' AND item_name NOT ILIKE '%glitterish%' AND item_name NOT ILIKE '%everyday%' AND item_name NOT ILIKE '%midnight%' AND item_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
      WHEN item_name ILIKE '%Eyeshadow%' AND item_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
      WHEN item_name ILIKE '%fab 5%' AND item_name ILIKE '%fab 10%' THEN 'Fab_5'
      WHEN item_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
      WHEN item_name ILIKE '%face base%' THEN 'Face_base'
      WHEN item_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
      WHEN item_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
      WHEN item_name ILIKE '%Face Mist%' THEN 'Face_mist'
      WHEN item_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
      WHEN item_name ILIKE '%parfum%' OR item_name ILIKE '%perfume%' OR item_name ILIKE '%fragrances%' THEN 'Fragrances'
      WHEN item_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
      WHEN item_name ILIKE '%glam%' THEN 'Glam'
      WHEN item_name ILIKE '%Glitterish%' THEN 'Glitterish'
      WHEN item_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
      WHEN item_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
      WHEN item_name ILIKE '%kajal%' THEN 'Kajal'
      WHEN item_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
      WHEN item_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
      WHEN item_name ILIKE '%lip liner%' THEN 'Lip_liner'
      WHEN item_name ILIKE '%Marble Lipstick%' OR item_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
      WHEN item_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
      WHEN item_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
      WHEN item_name ILIKE '%Lumi glow%' OR item_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
      WHEN item_name ILIKE '%madness%' AND item_name NOT ILIKE '%makeup%' AND item_name NOT ILIKE '%midnight%' THEN 'Madness'
      WHEN item_name ILIKE '%makeup%' OR item_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
      WHEN item_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
      WHEN item_name ILIKE '%Mascara%' AND item_name NOT ILIKE '%midnight%' THEN 'Mascara'
      WHEN item_name ILIKE '%mask%' THEN 'Mask'
      WHEN item_name ILIKE '%Matcha%' THEN 'Matcha'
      WHEN item_name ILIKE '%Matte Lipstick%' OR item_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
      WHEN item_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
      WHEN item_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
      WHEN item_name ILIKE '%nail%' AND item_name NOT ILIKE '%coat%' AND item_name NOT ILIKE '%Stick On Nails%' AND item_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
      WHEN item_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
      WHEN item_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
      WHEN item_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
      WHEN item_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
      WHEN item_name ILIKE '%pro%' AND item_name NOT ILIKE '%hd%' AND item_name NOT ILIKE '%everyday%' AND item_name NOT ILIKE '%makeup%' AND item_name NOT ILIKE '%eyeshadow%' AND item_name NOT ILIKE '%lipstick%' AND item_name NOT ILIKE '%banana powder%' AND item_name NOT ILIKE '%proof%' THEN 'Pro'
      WHEN item_name ILIKE '%pro%' AND (item_name ILIKE '%hd%' OR item_name ILIKE '%makeup%' OR item_name ILIKE '%eyeshadow%' OR item_name ILIKE '%lipstick%' OR item_name ILIKE '%banana powder%') THEN 'Pro_hd'
      WHEN item_name ILIKE '%See Me Shine%' AND item_name NOT ILIKE '%lip%' THEN 'See_me_shine'
      WHEN item_name ILIKE '%serum%' AND item_name NOT ILIKE '%everyday face bright%' AND item_name NOT ILIKE '%matcha%' AND item_name NOT ILIKE '%pink theraphy%' AND item_name NOT ILIKE '%face%' AND item_name NOT ILIKE '%snail%' AND item_name NOT ILIKE '%eyebrow%' THEN 'Serum'
      WHEN item_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
      WHEN item_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
      WHEN item_name ILIKE '%sindoor%' THEN 'Sindoor'
      WHEN item_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
      WHEN item_name ILIKE '%Stay With Me%' AND item_name NOT ILIKE '%duo%' AND item_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
      WHEN item_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
      WHEN item_name ILIKE '%Sunscreen%' AND item_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
      WHEN item_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
      WHEN item_name ILIKE '%Toner%' THEN 'Toner'
      WHEN (item_name ILIKE '%pouch%' OR item_name ILIKE '%superblender%' OR item_name ILIKE '%brush%') AND item_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
      WHEN item_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
      WHEN item_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
      ELSE 'others_unmapped'
    END AS campaign_group,
	qty_sold AS metric
  FROM renee_orders.renee_blinkit_orders_may2025_nov2025
  WHERE order_date BETWEEN '2024-01-01' AND '2025-11-30' AND (state IS NULL OR state = '0')
 )
 SELECT 
  "Date",
     COALESCE(SUM(CASE WHEN  campaign_group = 'princess' THEN metric ELSE 0 END), 0) AS BLINKIT_princess_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Midnight' THEN metric ELSE 0 END), 0) AS BLINKIT_Midnight_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'blush' THEN metric ELSE 0 END), 0) AS BLINKIT_blush_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Body_mist' THEN metric ELSE 0 END), 0) AS BLINKIT_Body_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood' THEN metric ELSE 0 END), 0) AS BLINKIT_Bollywood_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Bollywood_filter' THEN metric ELSE 0 END), 0) AS BLINKIT_Bollywood_filter_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Brushes' THEN metric ELSE 0 END), 0) AS BLINKIT_Brushes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Color_fix' THEN metric ELSE 0 END), 0) AS BLINKIT_Color_fix_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combo' THEN metric ELSE 0 END), 0) AS BLINKIT_Combo_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Combos' THEN metric ELSE 0 END), 0) AS BLINKIT_Combos_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Cover_up' THEN metric ELSE 0 END), 0) AS BLINKIT_Cover_up_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Creme' THEN metric ELSE 0 END), 0) AS BLINKIT_Creme_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everstay' THEN metric ELSE 0 END), 0) AS BLINKIT_Everstay_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday' THEN metric ELSE 0 END), 0) AS BLINKIT_Everyday_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Everyday_face_bright' THEN metric ELSE 0 END), 0) AS BLINKIT_Everyday_face_bright_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eye_stick' THEN metric ELSE 0 END), 0) AS BLINKIT_Eye_stick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyebrow' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyebrow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyelashes' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyelashes_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeliner' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyeliner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Eyeshadow' THEN metric ELSE 0 END), 0) AS BLINKIT_Eyeshadow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_5' THEN metric ELSE 0 END), 0) AS BLINKIT_Fab_5_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fab_bullet' THEN metric ELSE 0 END), 0) AS BLINKIT_Fab_bullet_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_base' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_base_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_cream' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_gloss' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Face_mist' THEN metric ELSE 0 END), 0) AS BLINKIT_Face_mist_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fearless' THEN metric ELSE 0 END), 0) AS BLINKIT_Fearless_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Fragrances' THEN metric ELSE 0 END), 0) AS BLINKIT_Fragrances_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Frizz_free' THEN metric ELSE 0 END), 0) AS BLINKIT_Frizz_free_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glam' THEN metric ELSE 0 END), 0) AS BLINKIT_Glam_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Glitterish' THEN metric ELSE 0 END), 0) AS BLINKIT_Glitterish_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'H2O_Hydrating' THEN metric ELSE 0 END), 0) AS BLINKIT_H2O_Hydrating_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Highlighter_cream' THEN metric ELSE 0 END), 0) AS BLINKIT_Highlighter_cream_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Kajal' THEN metric ELSE 0 END), 0) AS BLINKIT_Kajal_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Drip' THEN metric ELSE 0 END), 0) AS BLINKIT_Lip_Drip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_Gloss' THEN metric ELSE 0 END), 0) AS BLINKIT_Lip_Gloss_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lip_liner' THEN metric ELSE 0 END), 0) AS BLINKIT_Lip_liner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lipstick' THEN metric ELSE 0 END), 0) AS BLINKIT_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Liquid_Lipstick' THEN metric ELSE 0 END), 0) AS BLINKIT_Liquid_Lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Look_Makeup' THEN metric ELSE 0 END), 0) AS BLINKIT_Look_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Lumi_glow' THEN metric ELSE 0 END), 0) AS BLINKIT_Lumi_glow_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Madness' THEN metric ELSE 0 END), 0) AS BLINKIT_Madness_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Makeup' THEN metric ELSE 0 END), 0) AS BLINKIT_Makeup_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mascara' THEN metric ELSE 0 END), 0) AS BLINKIT_Mascara_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Mask' THEN metric ELSE 0 END), 0) AS BLINKIT_Mask_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matcha' THEN metric ELSE 0 END), 0) AS BLINKIT_Matcha_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_lipstick' THEN metric ELSE 0 END), 0) AS BLINKIT_Matte_lipstick_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Matte_liquid' THEN metric ELSE 0 END), 0) AS BLINKIT_Matte_liquid_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tinted_moisturiser' THEN metric ELSE 0 END), 0) AS BLINKIT_Tinted_moisturiser_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Nail_paint' THEN metric ELSE 0 END), 0) AS BLINKIT_Nail_paint_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'PALMONAS' THEN metric ELSE 0 END), 0) AS BLINKIT_PALMONAS_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pink_therapy' THEN metric ELSE 0 END), 0) AS BLINKIT_Pink_therapy_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Prime_matte' THEN metric ELSE 0 END), 0) AS BLINKIT_Prime_matte_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Primer' THEN metric ELSE 0 END), 0) AS BLINKIT_Primer_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro' THEN metric ELSE 0 END), 0) AS BLINKIT_Pro_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Pro_hd' THEN metric ELSE 0 END), 0) AS BLINKIT_Pro_hd_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'See_me_shine' THEN metric ELSE 0 END), 0) AS BLINKIT_See_me_shine_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Serum' THEN metric ELSE 0 END), 0) AS BLINKIT_Serum_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shine_forever' THEN metric ELSE 0 END), 0) AS BLINKIT_Shine_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Shiner' THEN metric ELSE 0 END), 0) AS BLINKIT_Shiner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sindoor' THEN metric ELSE 0 END), 0) AS BLINKIT_Sindoor_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_forever' THEN metric ELSE 0 END), 0) AS BLINKIT_Stay_forever_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Stay_with_me' THEN metric ELSE 0 END), 0) AS BLINKIT_Stay_with_me_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sucker' THEN metric ELSE 0 END), 0) AS BLINKIT_Sucker_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Sunscreen' THEN metric ELSE 0 END), 0) AS BLINKIT_Sunscreen_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tip_tip' THEN metric ELSE 0 END), 0) AS BLINKIT_Tip_tip_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Toner' THEN metric ELSE 0 END), 0) AS BLINKIT_Toner_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'Tools_and_accessories' THEN metric ELSE 0 END), 0) AS BLINKIT_Tools_and_accessories_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_blush_nationaling' THEN metric ELSE 0 END), 0) AS BLINKIT_You_are_blushing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'You_are_glowing' THEN metric ELSE 0 END), 0) AS BLINKIT_You_are_glowing_national,
  COALESCE(SUM(CASE WHEN  campaign_group = 'others_unmapped' THEN metric ELSE 0 END), 0) AS BLINKIT_others_unmapped_national
  FROM categorized
GROUP BY "Date"
ORDER BY "Date"
);




create TABLE DS_swiggy_ads_nopro as (
  select campaign_date as "Date",
  sum(spend) as swiggy_spend
  from renee_other_ads.renee_swiggy_jan2025_nov2025
  where campaign_date between '2024-01-01' and '2025-11-30'
  GROUP BY "Date"
  ORDER BY "Date"
);


create table DS_DA_ADS as (
  SELECT order_date as "Date",sum(orders) as OTH_Y_DailyAlliance
  FROM renee_orders.renee_daily_alliance_may2024_jul2025
  where order_date between '2024-01-01' and '2025-11-30'
  GROUP BY "Date"
  ORDER BY "Date"
);

create table DS_website_affiliates_ads as (
  select campaign_date as "Date",
  sum(website_affiliates) as OTH_NMD_DailyAlliance,
  sum(amazon_total_spend) as AMAZON_NMD_AmazonAds,
  sum(flipkart_total_spend) as FLIPKART_NMD_FlipkartAds
  FROM renee_other_ads.renee_ads_data
  where campaign_date between '2024-01-01' and '2025-11-30'
  GROUP BY "Date"
  ORDER BY "Date"
);
