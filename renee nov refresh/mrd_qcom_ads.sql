CREATE TABLE DS_blinkit_banner_ads_nopro AS (
  WITH base AS (
    SELECT campaign_date,
      estimated_budget_consumed
    FROM renee_other_ads.renee_blinkit_banner_listing_sept25_nov25
    UNION ALL
    SELECT campaign_date,
      spend
    FROM renee_other_ads.renee_blinkit_jan2025_nov2025
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-08-31'
  )
  SELECT campaign_date AS "Date",
    COALESCE(SUM(estimated_budget_consumed), 0) AS blinkit_banner_listing_spend
  from base
  GROUP BY "Date"
  ORDER BY "Date"
);
create table DS_blinkit_product_ads_nopro as (
  with base as (
    SELECT campaign_date,
      estimated_budget_consumed
    FROM renee_other_ads.renee_blinkit_product_listing_sept25_nov25
    UNION ALL
    SELECT campaign_date,
      spend
    FROM renee_other_ads.renee_blinkit_jan2025_nov2025
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-08-31'
  )
  SELECT campaign_date AS "Date",
    COALESCE(SUM(estimated_budget_consumed), 0) AS blinkit_product_listing_spend
  from base
  GROUP BY "Date"
  ORDER BY "Date"
) create table DS_blinkit_product_recommendation_nopro as (
  with base as (
    SELECT campaign_date,
      estimated_budget_consumed
    FROM renee_other_ads.renee_blinkit_product_recommendation_sept25_nov25
    UNION ALL
    SELECT campaign_date,
      spend
    FROM renee_other_ads.renee_blinkit_jan2025_nov2025
    WHERE campaign_date BETWEEN '2025-01-01' AND '2025-08-31'
  )
  SELECT campaign_date AS "Date",
    COALESCE(SUM(estimated_budget_consumed), 0) AS blinkit_product_recommendation_spend
  from base
  GROUP BY "Date"
  ORDER BY "Date"
) create TABLE DS_swiggy_ads_nopro as (
  select campaign_date as "Date",
    sum(spend) as swiggy_spend
  from renee_other_ads.renee_swiggy_jan2025_nov2025
  where campaign_date between '2024-01-01' and '2025-11-30'
  GROUP BY "Date"
  ORDER BY "Date"
);
create table DS_zepto_ads_nopro as (
  select campaign_date as "Date",
    sum(spend) as zepto_spend
  FROM renee_other_ads.renee_zepto_jan2025_nov2025
  where campaign_date between '2024-01-01' and '2025-11-30'
  GROUP BY "Date"
  ORDER BY "Date"
);
-- Query returned successfully in 48 min 52 secs.
create table ds_blinkit_product_recommendation_ads_nogeo as (
  with categorized AS (
    SELECT campaign_date AS "Date",
      CASE
        WHEN campaign_name ILIKE '%princess%' THEN 'princess'
        WHEN campaign_name ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%nail paint%' THEN 'Midnight'
        WHEN campaign_name ILIKE '%blush%' THEN 'blush'
        WHEN campaign_name ILIKE '%Body Mist%' THEN 'Body_mist'
        WHEN campaign_name ILIKE '%Bollywood%'
        AND campaign_name NOT ILIKE '%filter%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
        WHEN campaign_name ILIKE '%makeup brush%' THEN 'Brushes'
        WHEN campaign_name ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN campaign_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
        WHEN campaign_name ILIKE '%Power Play Kit%' THEN 'Combos'
        WHEN campaign_name ILIKE '%free pouch%'
        AND campaign_name NOT ILIKE '%makeup%' THEN 'Combos'
        WHEN campaign_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
        WHEN campaign_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
        WHEN campaign_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name NOT ILIKE '%Face birght%' THEN 'Everyday'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
        WHEN campaign_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
        WHEN campaign_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
        WHEN campaign_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
        WHEN campaign_name ILIKE '%eyeliner%'
        AND campaign_name NOT ILIKE '%glitterish%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
        WHEN campaign_name ILIKE '%Eyeshadow%'
        AND campaign_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
        WHEN campaign_name ILIKE '%fab 5%'
        AND campaign_name ILIKE '%fab 10%' THEN 'Fab_5'
        WHEN campaign_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
        WHEN campaign_name ILIKE '%face base%' THEN 'Face_base'
        WHEN campaign_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
        WHEN campaign_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
        WHEN campaign_name ILIKE '%Face Mist%' THEN 'Face_mist'
        WHEN campaign_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
        WHEN campaign_name ILIKE '%parfum%'
        OR campaign_name ILIKE '%perfume%'
        OR campaign_name ILIKE '%fragrances%' THEN 'Fragrances'
        WHEN campaign_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
        WHEN campaign_name ILIKE '%glam%' THEN 'Glam'
        WHEN campaign_name ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN campaign_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
        WHEN campaign_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
        WHEN campaign_name ILIKE '%kajal%' THEN 'Kajal'
        WHEN campaign_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
        WHEN campaign_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
        WHEN campaign_name ILIKE '%lip liner%' THEN 'Lip_liner'
        WHEN campaign_name ILIKE '%Marble Lipstick%'
        OR campaign_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
        WHEN campaign_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
        WHEN campaign_name ILIKE '%Lumi glow%'
        OR campaign_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
        WHEN campaign_name ILIKE '%madness%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Madness'
        WHEN campaign_name ILIKE '%makeup%'
        OR campaign_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
        WHEN campaign_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Mascara%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Mascara'
        WHEN campaign_name ILIKE '%mask%' THEN 'Mask'
        WHEN campaign_name ILIKE '%Matcha%' THEN 'Matcha'
        WHEN campaign_name ILIKE '%Matte Lipstick%'
        OR campaign_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
        WHEN campaign_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
        WHEN campaign_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
        WHEN campaign_name ILIKE '%nail%'
        AND campaign_name NOT ILIKE '%coat%'
        AND campaign_name NOT ILIKE '%Stick On Nails%'
        AND campaign_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
        WHEN campaign_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
        WHEN campaign_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
        WHEN campaign_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
        WHEN campaign_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
        WHEN campaign_name ILIKE '%pro%'
        AND campaign_name NOT ILIKE '%hd%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%eyeshadow%'
        AND campaign_name NOT ILIKE '%lipstick%'
        AND campaign_name NOT ILIKE '%banana powder%'
        AND campaign_name NOT ILIKE '%proof%' THEN 'Pro'
        WHEN campaign_name ILIKE '%pro%'
        AND (
          campaign_name ILIKE '%hd%'
          OR campaign_name ILIKE '%makeup%'
          OR campaign_name ILIKE '%eyeshadow%'
          OR campaign_name ILIKE '%lipstick%'
          OR campaign_name ILIKE '%banana powder%'
        ) THEN 'Pro_hd'
        WHEN campaign_name ILIKE '%See Me Shine%'
        AND campaign_name NOT ILIKE '%lip%' THEN 'See_me_shine'
        WHEN campaign_name ILIKE '%serum%'
        AND campaign_name NOT ILIKE '%everyday face bright%'
        AND campaign_name NOT ILIKE '%matcha%'
        AND campaign_name NOT ILIKE '%pink theraphy%'
        AND campaign_name NOT ILIKE '%face%'
        AND campaign_name NOT ILIKE '%snail%'
        AND campaign_name NOT ILIKE '%eyebrow%' THEN 'Serum'
        WHEN campaign_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
        WHEN campaign_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
        WHEN campaign_name ILIKE '%sindoor%' THEN 'Sindoor'
        WHEN campaign_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
        WHEN campaign_name ILIKE '%Stay With Me%'
        AND campaign_name NOT ILIKE '%duo%'
        AND campaign_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
        WHEN campaign_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
        WHEN campaign_name ILIKE '%Sunscreen%'
        AND campaign_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
        WHEN campaign_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
        WHEN campaign_name ILIKE '%Toner%' THEN 'Toner'
        WHEN (
          campaign_name ILIKE '%pouch%'
          OR campaign_name ILIKE '%superblender%'
          OR campaign_name ILIKE '%brush%'
        )
        AND campaign_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
        WHEN campaign_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
        WHEN campaign_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
        ELSE 'others_unmapped'
      END AS campaign_group,
      estimated_budget_consumed AS metric
    FROM renee_other_ads.renee_blinkit_product_recommendation_sept25_nov25
    WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30'
  )
  SELECT "Date",
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'princess' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_princess_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Midnight' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Midnight_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'blush' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_blush_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Body_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Body_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Bollywood_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood_filter' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Bollywood_filter_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Brushes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Brushes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Color_fix' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Color_fix_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combo' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Combo_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combos' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Combos_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Cover_up' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Cover_up_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Creme' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Creme_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everstay' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Everstay_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Everyday_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday_face_bright' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Everyday_face_bright_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eye_stick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Eye_stick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyebrow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Eyebrow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyelashes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Eyelashes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeliner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Eyeliner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeshadow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Eyeshadow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_5' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Fab_5_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_bullet' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Fab_bullet_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_base' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Face_base_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Face_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Face_gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Face_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fearless' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Fearless_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fragrances' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Fragrances_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Frizz_free' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Frizz_free_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glam' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Glam_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glitterish' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Glitterish_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'H2O_Hydrating' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_H2O_Hydrating_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Highlighter_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Highlighter_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Kajal' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Kajal_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Drip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Lip_Drip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Lip_Gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_liner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Lip_liner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Liquid_Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Liquid_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Look_Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Look_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lumi_glow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Lumi_glow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Madness' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Madness_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mascara' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Mascara_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mask' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Mask_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matcha' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Matcha_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Matte_lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_liquid' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Matte_liquid_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tinted_moisturiser' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Tinted_moisturiser_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Nail_paint' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Nail_paint_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'PALMONAS' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_PALMONAS_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pink_therapy' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Pink_therapy_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Prime_matte' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Prime_matte_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Primer' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Primer_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Pro_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro_hd' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Pro_hd_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'See_me_shine' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_See_me_shine_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Serum' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Serum_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shine_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Shine_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shiner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Shiner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sindoor' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Sindoor_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Stay_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_with_me' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Stay_with_me_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sucker' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Sucker_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sunscreen' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Sunscreen_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tip_tip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Tip_tip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Toner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Toner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tools_and_accessories' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_Tools_and_accessories_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_blush_nationaling' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_You_are_blushing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_glowing' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_You_are_glowing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'others_unmapped' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_recommendation_others_unmapped_national
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);
) create table ds_blinkit_banner_ads_nogeo as (
  with categorized AS (
    SELECT campaign_date AS "Date",
      CASE
        WHEN campaign_name ILIKE '%princess%' THEN 'princess'
        WHEN campaign_name ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%nail paint%' THEN 'Midnight'
        WHEN campaign_name ILIKE '%blush%' THEN 'blush'
        WHEN campaign_name ILIKE '%Body Mist%' THEN 'Body_mist'
        WHEN campaign_name ILIKE '%Bollywood%'
        AND campaign_name NOT ILIKE '%filter%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
        WHEN campaign_name ILIKE '%makeup brush%' THEN 'Brushes'
        WHEN campaign_name ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN campaign_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
        WHEN campaign_name ILIKE '%Power Play Kit%' THEN 'Combos'
        WHEN campaign_name ILIKE '%free pouch%'
        AND campaign_name NOT ILIKE '%makeup%' THEN 'Combos'
        WHEN campaign_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
        WHEN campaign_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
        WHEN campaign_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name NOT ILIKE '%Face birght%' THEN 'Everyday'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
        WHEN campaign_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
        WHEN campaign_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
        WHEN campaign_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
        WHEN campaign_name ILIKE '%eyeliner%'
        AND campaign_name NOT ILIKE '%glitterish%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
        WHEN campaign_name ILIKE '%Eyeshadow%'
        AND campaign_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
        WHEN campaign_name ILIKE '%fab 5%'
        AND campaign_name ILIKE '%fab 10%' THEN 'Fab_5'
        WHEN campaign_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
        WHEN campaign_name ILIKE '%face base%' THEN 'Face_base'
        WHEN campaign_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
        WHEN campaign_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
        WHEN campaign_name ILIKE '%Face Mist%' THEN 'Face_mist'
        WHEN campaign_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
        WHEN campaign_name ILIKE '%parfum%'
        OR campaign_name ILIKE '%perfume%'
        OR campaign_name ILIKE '%fragrances%' THEN 'Fragrances'
        WHEN campaign_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
        WHEN campaign_name ILIKE '%glam%' THEN 'Glam'
        WHEN campaign_name ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN campaign_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
        WHEN campaign_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
        WHEN campaign_name ILIKE '%kajal%' THEN 'Kajal'
        WHEN campaign_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
        WHEN campaign_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
        WHEN campaign_name ILIKE '%lip liner%' THEN 'Lip_liner'
        WHEN campaign_name ILIKE '%Marble Lipstick%'
        OR campaign_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
        WHEN campaign_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
        WHEN campaign_name ILIKE '%Lumi glow%'
        OR campaign_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
        WHEN campaign_name ILIKE '%madness%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Madness'
        WHEN campaign_name ILIKE '%makeup%'
        OR campaign_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
        WHEN campaign_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Mascara%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Mascara'
        WHEN campaign_name ILIKE '%mask%' THEN 'Mask'
        WHEN campaign_name ILIKE '%Matcha%' THEN 'Matcha'
        WHEN campaign_name ILIKE '%Matte Lipstick%'
        OR campaign_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
        WHEN campaign_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
        WHEN campaign_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
        WHEN campaign_name ILIKE '%nail%'
        AND campaign_name NOT ILIKE '%coat%'
        AND campaign_name NOT ILIKE '%Stick On Nails%'
        AND campaign_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
        WHEN campaign_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
        WHEN campaign_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
        WHEN campaign_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
        WHEN campaign_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
        WHEN campaign_name ILIKE '%pro%'
        AND campaign_name NOT ILIKE '%hd%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%eyeshadow%'
        AND campaign_name NOT ILIKE '%lipstick%'
        AND campaign_name NOT ILIKE '%banana powder%'
        AND campaign_name NOT ILIKE '%proof%' THEN 'Pro'
        WHEN campaign_name ILIKE '%pro%'
        AND (
          campaign_name ILIKE '%hd%'
          OR campaign_name ILIKE '%makeup%'
          OR campaign_name ILIKE '%eyeshadow%'
          OR campaign_name ILIKE '%lipstick%'
          OR campaign_name ILIKE '%banana powder%'
        ) THEN 'Pro_hd'
        WHEN campaign_name ILIKE '%See Me Shine%'
        AND campaign_name NOT ILIKE '%lip%' THEN 'See_me_shine'
        WHEN campaign_name ILIKE '%serum%'
        AND campaign_name NOT ILIKE '%everyday face bright%'
        AND campaign_name NOT ILIKE '%matcha%'
        AND campaign_name NOT ILIKE '%pink theraphy%'
        AND campaign_name NOT ILIKE '%face%'
        AND campaign_name NOT ILIKE '%snail%'
        AND campaign_name NOT ILIKE '%eyebrow%' THEN 'Serum'
        WHEN campaign_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
        WHEN campaign_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
        WHEN campaign_name ILIKE '%sindoor%' THEN 'Sindoor'
        WHEN campaign_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
        WHEN campaign_name ILIKE '%Stay With Me%'
        AND campaign_name NOT ILIKE '%duo%'
        AND campaign_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
        WHEN campaign_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
        WHEN campaign_name ILIKE '%Sunscreen%'
        AND campaign_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
        WHEN campaign_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
        WHEN campaign_name ILIKE '%Toner%' THEN 'Toner'
        WHEN (
          campaign_name ILIKE '%pouch%'
          OR campaign_name ILIKE '%superblender%'
          OR campaign_name ILIKE '%brush%'
        )
        AND campaign_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
        WHEN campaign_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
        WHEN campaign_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
        ELSE 'others_unmapped'
      END AS campaign_group,
      estimated_budget_consumed AS metric
    FROM renee_other_ads.renee_blinkit_banner_listing_sept25_nov25
    WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30'
  )
  SELECT "Date",
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'princess' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_princess_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Midnight' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Midnight_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'blush' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_blush_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Body_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Body_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Bollywood_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood_filter' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Bollywood_filter_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Brushes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Brushes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Color_fix' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Color_fix_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combo' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Combo_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combos' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Combos_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Cover_up' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Cover_up_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Creme' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Creme_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everstay' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Everstay_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Everyday_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday_face_bright' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Everyday_face_bright_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eye_stick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Eye_stick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyebrow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Eyebrow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyelashes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Eyelashes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeliner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Eyeliner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeshadow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Eyeshadow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_5' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Fab_5_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_bullet' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Fab_bullet_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_base' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Face_base_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Face_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Face_gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Face_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fearless' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Fearless_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fragrances' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Fragrances_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Frizz_free' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Frizz_free_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glam' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Glam_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glitterish' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Glitterish_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'H2O_Hydrating' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_H2O_Hydrating_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Highlighter_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Highlighter_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Kajal' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Kajal_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Drip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Lip_Drip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Lip_Gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_liner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Lip_liner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Liquid_Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Liquid_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Look_Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Look_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lumi_glow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Lumi_glow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Madness' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Madness_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mascara' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Mascara_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mask' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Mask_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matcha' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Matcha_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Matte_lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_liquid' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Matte_liquid_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tinted_moisturiser' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Tinted_moisturiser_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Nail_paint' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Nail_paint_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'PALMONAS' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_PALMONAS_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pink_therapy' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Pink_therapy_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Prime_matte' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Prime_matte_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Primer' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Primer_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Pro_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro_hd' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Pro_hd_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'See_me_shine' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_See_me_shine_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Serum' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Serum_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shine_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Shine_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shiner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Shiner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sindoor' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Sindoor_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Stay_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_with_me' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Stay_with_me_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sucker' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Sucker_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sunscreen' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Sunscreen_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tip_tip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Tip_tip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Toner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Toner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tools_and_accessories' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_Tools_and_accessories_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_blush_nationaling' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_You_are_blushing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_glowing' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_You_are_glowing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'others_unmapped' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_banner_listing_others_unmapped_national
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);
) create table ds_blinkit_product_listing_ads_nogeo as (
  with categorized AS (
    SELECT campaign_date AS "Date",
      CASE
        WHEN campaign_name ILIKE '%princess%' THEN 'princess'
        WHEN campaign_name ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%nail paint%' THEN 'Midnight'
        WHEN campaign_name ILIKE '%blush%' THEN 'blush'
        WHEN campaign_name ILIKE '%Body Mist%' THEN 'Body_mist'
        WHEN campaign_name ILIKE '%Bollywood%'
        AND campaign_name NOT ILIKE '%filter%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
        WHEN campaign_name ILIKE '%makeup brush%' THEN 'Brushes'
        WHEN campaign_name ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN campaign_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
        WHEN campaign_name ILIKE '%Power Play Kit%' THEN 'Combos'
        WHEN campaign_name ILIKE '%free pouch%'
        AND campaign_name NOT ILIKE '%makeup%' THEN 'Combos'
        WHEN campaign_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
        WHEN campaign_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
        WHEN campaign_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name NOT ILIKE '%Face birght%' THEN 'Everyday'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
        WHEN campaign_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
        WHEN campaign_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
        WHEN campaign_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
        WHEN campaign_name ILIKE '%eyeliner%'
        AND campaign_name NOT ILIKE '%glitterish%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
        WHEN campaign_name ILIKE '%Eyeshadow%'
        AND campaign_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
        WHEN campaign_name ILIKE '%fab 5%'
        AND campaign_name ILIKE '%fab 10%' THEN 'Fab_5'
        WHEN campaign_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
        WHEN campaign_name ILIKE '%face base%' THEN 'Face_base'
        WHEN campaign_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
        WHEN campaign_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
        WHEN campaign_name ILIKE '%Face Mist%' THEN 'Face_mist'
        WHEN campaign_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
        WHEN campaign_name ILIKE '%parfum%'
        OR campaign_name ILIKE '%perfume%'
        OR campaign_name ILIKE '%fragrances%' THEN 'Fragrances'
        WHEN campaign_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
        WHEN campaign_name ILIKE '%glam%' THEN 'Glam'
        WHEN campaign_name ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN campaign_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
        WHEN campaign_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
        WHEN campaign_name ILIKE '%kajal%' THEN 'Kajal'
        WHEN campaign_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
        WHEN campaign_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
        WHEN campaign_name ILIKE '%lip liner%' THEN 'Lip_liner'
        WHEN campaign_name ILIKE '%Marble Lipstick%'
        OR campaign_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
        WHEN campaign_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
        WHEN campaign_name ILIKE '%Lumi glow%'
        OR campaign_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
        WHEN campaign_name ILIKE '%madness%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Madness'
        WHEN campaign_name ILIKE '%makeup%'
        OR campaign_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
        WHEN campaign_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Mascara%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Mascara'
        WHEN campaign_name ILIKE '%mask%' THEN 'Mask'
        WHEN campaign_name ILIKE '%Matcha%' THEN 'Matcha'
        WHEN campaign_name ILIKE '%Matte Lipstick%'
        OR campaign_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
        WHEN campaign_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
        WHEN campaign_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
        WHEN campaign_name ILIKE '%nail%'
        AND campaign_name NOT ILIKE '%coat%'
        AND campaign_name NOT ILIKE '%Stick On Nails%'
        AND campaign_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
        WHEN campaign_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
        WHEN campaign_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
        WHEN campaign_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
        WHEN campaign_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
        WHEN campaign_name ILIKE '%pro%'
        AND campaign_name NOT ILIKE '%hd%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%eyeshadow%'
        AND campaign_name NOT ILIKE '%lipstick%'
        AND campaign_name NOT ILIKE '%banana powder%'
        AND campaign_name NOT ILIKE '%proof%' THEN 'Pro'
        WHEN campaign_name ILIKE '%pro%'
        AND (
          campaign_name ILIKE '%hd%'
          OR campaign_name ILIKE '%makeup%'
          OR campaign_name ILIKE '%eyeshadow%'
          OR campaign_name ILIKE '%lipstick%'
          OR campaign_name ILIKE '%banana powder%'
        ) THEN 'Pro_hd'
        WHEN campaign_name ILIKE '%See Me Shine%'
        AND campaign_name NOT ILIKE '%lip%' THEN 'See_me_shine'
        WHEN campaign_name ILIKE '%serum%'
        AND campaign_name NOT ILIKE '%everyday face bright%'
        AND campaign_name NOT ILIKE '%matcha%'
        AND campaign_name NOT ILIKE '%pink theraphy%'
        AND campaign_name NOT ILIKE '%face%'
        AND campaign_name NOT ILIKE '%snail%'
        AND campaign_name NOT ILIKE '%eyebrow%' THEN 'Serum'
        WHEN campaign_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
        WHEN campaign_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
        WHEN campaign_name ILIKE '%sindoor%' THEN 'Sindoor'
        WHEN campaign_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
        WHEN campaign_name ILIKE '%Stay With Me%'
        AND campaign_name NOT ILIKE '%duo%'
        AND campaign_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
        WHEN campaign_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
        WHEN campaign_name ILIKE '%Sunscreen%'
        AND campaign_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
        WHEN campaign_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
        WHEN campaign_name ILIKE '%Toner%' THEN 'Toner'
        WHEN (
          campaign_name ILIKE '%pouch%'
          OR campaign_name ILIKE '%superblender%'
          OR campaign_name ILIKE '%brush%'
        )
        AND campaign_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
        WHEN campaign_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
        WHEN campaign_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
        ELSE 'others_unmapped'
      END AS campaign_group,
      estimated_budget_consumed AS metric
    FROM renee_other_ads.renee_blinkit_product_listing_sept25_nov25
    WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30'
  )
  SELECT "Date",
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'princess' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_princess_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Midnight' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Midnight_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'blush' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_blush_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Body_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Body_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Bollywood_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood_filter' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Bollywood_filter_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Brushes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Brushes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Color_fix' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Color_fix_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combo' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Combo_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combos' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Combos_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Cover_up' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Cover_up_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Creme' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Creme_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everstay' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Everstay_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Everyday_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday_face_bright' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Everyday_face_bright_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eye_stick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Eye_stick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyebrow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Eyebrow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyelashes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Eyelashes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeliner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Eyeliner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeshadow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Eyeshadow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_5' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Fab_5_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_bullet' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Fab_bullet_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_base' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Face_base_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Face_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Face_gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Face_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fearless' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Fearless_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fragrances' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Fragrances_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Frizz_free' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Frizz_free_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glam' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Glam_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glitterish' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Glitterish_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'H2O_Hydrating' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_H2O_Hydrating_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Highlighter_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Highlighter_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Kajal' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Kajal_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Drip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Lip_Drip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Lip_Gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_liner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Lip_liner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Liquid_Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Liquid_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Look_Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Look_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lumi_glow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Lumi_glow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Madness' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Madness_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mascara' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Mascara_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mask' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Mask_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matcha' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Matcha_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Matte_lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_liquid' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Matte_liquid_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tinted_moisturiser' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Tinted_moisturiser_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Nail_paint' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Nail_paint_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'PALMONAS' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_PALMONAS_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pink_therapy' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Pink_therapy_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Prime_matte' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Prime_matte_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Primer' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Primer_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Pro_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro_hd' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Pro_hd_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'See_me_shine' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_See_me_shine_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Serum' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Serum_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shine_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Shine_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shiner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Shiner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sindoor' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Sindoor_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Stay_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_with_me' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Stay_with_me_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sucker' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Sucker_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sunscreen' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Sunscreen_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tip_tip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Tip_tip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Toner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Toner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tools_and_accessories' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_Tools_and_accessories_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_blush_nationaling' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_You_are_blushing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_glowing' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_You_are_glowing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'others_unmapped' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS BLINKIT_product_listing_others_unmapped_national
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);
) create table ds_swiggy_ads_nogeo as (
  with categorized AS (
    SELECT campaign_date AS "Date",
      CASE
        WHEN campaign_name ILIKE '%princess%' THEN 'princess'
        WHEN campaign_name ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%nail paint%' THEN 'Midnight'
        WHEN campaign_name ILIKE '%blush%' THEN 'blush'
        WHEN campaign_name ILIKE '%Body Mist%' THEN 'Body_mist'
        WHEN campaign_name ILIKE '%Bollywood%'
        AND campaign_name NOT ILIKE '%filter%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
        WHEN campaign_name ILIKE '%makeup brush%' THEN 'Brushes'
        WHEN campaign_name ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN campaign_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
        WHEN campaign_name ILIKE '%Power Play Kit%' THEN 'Combos'
        WHEN campaign_name ILIKE '%free pouch%'
        AND campaign_name NOT ILIKE '%makeup%' THEN 'Combos'
        WHEN campaign_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
        WHEN campaign_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
        WHEN campaign_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name NOT ILIKE '%Face birght%' THEN 'Everyday'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
        WHEN campaign_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
        WHEN campaign_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
        WHEN campaign_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
        WHEN campaign_name ILIKE '%eyeliner%'
        AND campaign_name NOT ILIKE '%glitterish%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
        WHEN campaign_name ILIKE '%Eyeshadow%'
        AND campaign_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
        WHEN campaign_name ILIKE '%fab 5%'
        AND campaign_name ILIKE '%fab 10%' THEN 'Fab_5'
        WHEN campaign_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
        WHEN campaign_name ILIKE '%face base%' THEN 'Face_base'
        WHEN campaign_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
        WHEN campaign_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
        WHEN campaign_name ILIKE '%Face Mist%' THEN 'Face_mist'
        WHEN campaign_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
        WHEN campaign_name ILIKE '%parfum%'
        OR campaign_name ILIKE '%perfume%'
        OR campaign_name ILIKE '%fragrances%' THEN 'Fragrances'
        WHEN campaign_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
        WHEN campaign_name ILIKE '%glam%' THEN 'Glam'
        WHEN campaign_name ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN campaign_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
        WHEN campaign_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
        WHEN campaign_name ILIKE '%kajal%' THEN 'Kajal'
        WHEN campaign_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
        WHEN campaign_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
        WHEN campaign_name ILIKE '%lip liner%' THEN 'Lip_liner'
        WHEN campaign_name ILIKE '%Marble Lipstick%'
        OR campaign_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
        WHEN campaign_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
        WHEN campaign_name ILIKE '%Lumi glow%'
        OR campaign_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
        WHEN campaign_name ILIKE '%madness%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Madness'
        WHEN campaign_name ILIKE '%makeup%'
        OR campaign_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
        WHEN campaign_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Mascara%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Mascara'
        WHEN campaign_name ILIKE '%mask%' THEN 'Mask'
        WHEN campaign_name ILIKE '%Matcha%' THEN 'Matcha'
        WHEN campaign_name ILIKE '%Matte Lipstick%'
        OR campaign_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
        WHEN campaign_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
        WHEN campaign_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
        WHEN campaign_name ILIKE '%nail%'
        AND campaign_name NOT ILIKE '%coat%'
        AND campaign_name NOT ILIKE '%Stick On Nails%'
        AND campaign_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
        WHEN campaign_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
        WHEN campaign_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
        WHEN campaign_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
        WHEN campaign_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
        WHEN campaign_name ILIKE '%pro%'
        AND campaign_name NOT ILIKE '%hd%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%eyeshadow%'
        AND campaign_name NOT ILIKE '%lipstick%'
        AND campaign_name NOT ILIKE '%banana powder%'
        AND campaign_name NOT ILIKE '%proof%' THEN 'Pro'
        WHEN campaign_name ILIKE '%pro%'
        AND (
          campaign_name ILIKE '%hd%'
          OR campaign_name ILIKE '%makeup%'
          OR campaign_name ILIKE '%eyeshadow%'
          OR campaign_name ILIKE '%lipstick%'
          OR campaign_name ILIKE '%banana powder%'
        ) THEN 'Pro_hd'
        WHEN campaign_name ILIKE '%See Me Shine%'
        AND campaign_name NOT ILIKE '%lip%' THEN 'See_me_shine'
        WHEN campaign_name ILIKE '%serum%'
        AND campaign_name NOT ILIKE '%everyday face bright%'
        AND campaign_name NOT ILIKE '%matcha%'
        AND campaign_name NOT ILIKE '%pink theraphy%'
        AND campaign_name NOT ILIKE '%face%'
        AND campaign_name NOT ILIKE '%snail%'
        AND campaign_name NOT ILIKE '%eyebrow%' THEN 'Serum'
        WHEN campaign_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
        WHEN campaign_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
        WHEN campaign_name ILIKE '%sindoor%' THEN 'Sindoor'
        WHEN campaign_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
        WHEN campaign_name ILIKE '%Stay With Me%'
        AND campaign_name NOT ILIKE '%duo%'
        AND campaign_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
        WHEN campaign_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
        WHEN campaign_name ILIKE '%Sunscreen%'
        AND campaign_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
        WHEN campaign_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
        WHEN campaign_name ILIKE '%Toner%' THEN 'Toner'
        WHEN (
          campaign_name ILIKE '%pouch%'
          OR campaign_name ILIKE '%superblender%'
          OR campaign_name ILIKE '%brush%'
        )
        AND campaign_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
        WHEN campaign_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
        WHEN campaign_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
        ELSE 'others_unmapped'
      END AS campaign_group,
      total_budget_burnt AS metric
    FROM renee_other_ads.renee_swiggy_ads_sept25_nov25
    WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30'
  )
  SELECT "Date",
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'princess' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_princess_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Midnight' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Midnight_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'blush' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_blush_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Body_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Body_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Bollywood_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood_filter' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Bollywood_filter_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Brushes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Brushes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Color_fix' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Color_fix_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combo' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Combo_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combos' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Combos_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Cover_up' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Cover_up_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Creme' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Creme_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everstay' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Everstay_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Everyday_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday_face_bright' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Everyday_face_bright_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eye_stick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Eye_stick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyebrow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Eyebrow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyelashes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Eyelashes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeliner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Eyeliner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeshadow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Eyeshadow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_5' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Fab_5_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_bullet' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Fab_bullet_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_base' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Face_base_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Face_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Face_gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Face_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fearless' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Fearless_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fragrances' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Fragrances_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Frizz_free' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Frizz_free_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glam' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Glam_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glitterish' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Glitterish_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'H2O_Hydrating' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_H2O_Hydrating_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Highlighter_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Highlighter_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Kajal' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Kajal_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Drip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Lip_Drip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Lip_Gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_liner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Lip_liner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Liquid_Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Liquid_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Look_Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Look_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lumi_glow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Lumi_glow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Madness' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Madness_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mascara' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Mascara_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mask' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Mask_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matcha' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Matcha_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Matte_lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_liquid' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Matte_liquid_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tinted_moisturiser' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Tinted_moisturiser_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Nail_paint' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Nail_paint_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'PALMONAS' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_PALMONAS_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pink_therapy' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Pink_therapy_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Prime_matte' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Prime_matte_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Primer' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Primer_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Pro_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro_hd' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Pro_hd_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'See_me_shine' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_See_me_shine_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Serum' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Serum_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shine_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Shine_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shiner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Shiner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sindoor' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Sindoor_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Stay_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_with_me' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Stay_with_me_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sucker' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Sucker_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sunscreen' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Sunscreen_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tip_tip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Tip_tip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Toner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Toner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tools_and_accessories' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_Tools_and_accessories_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_blush_nationaling' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_You_are_blushing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_glowing' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_You_are_glowing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'others_unmapped' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS swiggy_ads_others_unmapped_national
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);
) create table ds_zepto_ads_nogeo as (
  with categorized AS (
    SELECT campaign_date AS "Date",
      CASE
        WHEN campaign_name ILIKE '%princess%' THEN 'princess'
        WHEN campaign_name ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%nail paint%' THEN 'Midnight'
        WHEN campaign_name ILIKE '%blush%' THEN 'blush'
        WHEN campaign_name ILIKE '%Body Mist%' THEN 'Body_mist'
        WHEN campaign_name ILIKE '%Bollywood%'
        AND campaign_name NOT ILIKE '%filter%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter 3gm%' THEN 'Bollywood'
        WHEN campaign_name ILIKE '%Bollywood filter%' THEN 'Bollywood_filter'
        WHEN campaign_name ILIKE '%makeup brush%' THEN 'Brushes'
        WHEN campaign_name ILIKE '%Color Fix%' THEN 'Color_fix'
        WHEN campaign_name ILIKE '%Dream Kit Mini%' THEN 'Combo'
        WHEN campaign_name ILIKE '%Power Play Kit%' THEN 'Combos'
        WHEN campaign_name ILIKE '%free pouch%'
        AND campaign_name NOT ILIKE '%makeup%' THEN 'Combos'
        WHEN campaign_name ILIKE '%Cover Up hair%' THEN 'Cover_up'
        WHEN campaign_name ILIKE '%Creme Mini Lipstick%' THEN 'Creme'
        WHEN campaign_name ILIKE '%Everstay Long Stay%' THEN 'Everstay'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name NOT ILIKE '%Face birght%' THEN 'Everyday'
        WHEN campaign_name ILIKE '%Everyday%'
        AND campaign_name ILIKE '%Face birght%' THEN 'Everyday_face_bright'
        WHEN campaign_name ILIKE '%Retinol Eye Stick%' THEN 'Eye_stick'
        WHEN campaign_name ILIKE '%Superdense Eyebrow Pencil%' THEN 'Eyebrow'
        WHEN campaign_name ILIKE '%False Eyelashes%' THEN 'Eyelashes'
        WHEN campaign_name ILIKE '%eyeliner%'
        AND campaign_name NOT ILIKE '%glitterish%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%midnight%'
        AND campaign_name NOT ILIKE '%pro hd%' THEN 'Eyeliner'
        WHEN campaign_name ILIKE '%Eyeshadow%'
        AND campaign_name NOT ILIKE '%fearless%' THEN 'Eyeshadow'
        WHEN campaign_name ILIKE '%fab 5%'
        AND campaign_name ILIKE '%fab 10%' THEN 'Fab_5'
        WHEN campaign_name ILIKE '%fab bullet%' THEN 'Fab_bullet'
        WHEN campaign_name ILIKE '%face base%' THEN 'Face_base'
        WHEN campaign_name ILIKE '%Day & Night Cream%' THEN 'Face_cream'
        WHEN campaign_name ILIKE '%Face Gloss with Hyaluronic Acid%' THEN 'Face_gloss'
        WHEN campaign_name ILIKE '%Face Mist%' THEN 'Face_mist'
        WHEN campaign_name ILIKE '%Fearless Eyeshadow Palette%' THEN 'Fearless'
        WHEN campaign_name ILIKE '%parfum%'
        OR campaign_name ILIKE '%perfume%'
        OR campaign_name ILIKE '%fragrances%' THEN 'Fragrances'
        WHEN campaign_name ILIKE '%Frizz Free Anti Frizz Hair Gel%' THEN 'Frizz_free'
        WHEN campaign_name ILIKE '%glam%' THEN 'Glam'
        WHEN campaign_name ILIKE '%Glitterish%' THEN 'Glitterish'
        WHEN campaign_name ILIKE '%H2O Hydrating%' THEN 'H2O_Hydrating'
        WHEN campaign_name ILIKE '%Strobe Cream%' THEN 'Highlighter_cream'
        WHEN campaign_name ILIKE '%kajal%' THEN 'Kajal'
        WHEN campaign_name ILIKE '%Lip Drip Glossy Balm%' THEN 'Lip_Drip'
        WHEN campaign_name ILIKE '%Crystal Lip Gloss%' THEN 'Lip_Gloss'
        WHEN campaign_name ILIKE '%lip liner%' THEN 'Lip_liner'
        WHEN campaign_name ILIKE '%Marble Lipstick%'
        OR campaign_name ILIKE '%Poutstay Transfer Proof Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Glossy Liquid Lip Color%' THEN 'Liquid_Lipstick'
        WHEN campaign_name ILIKE '%Look Makeup Combo%' THEN 'Look_Makeup'
        WHEN campaign_name ILIKE '%Lumi glow%'
        OR campaign_name ILIKE '%lumi-glow%' THEN 'Lumi_glow'
        WHEN campaign_name ILIKE '%madness%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Madness'
        WHEN campaign_name ILIKE '%makeup%'
        OR campaign_name ILIKE '%Multi Mousse for Lips%' THEN 'Makeup'
        WHEN campaign_name ILIKE '%Marble Liquid Lipstick%' THEN 'Lipstick'
        WHEN campaign_name ILIKE '%Mascara%'
        AND campaign_name NOT ILIKE '%midnight%' THEN 'Mascara'
        WHEN campaign_name ILIKE '%mask%' THEN 'Mask'
        WHEN campaign_name ILIKE '%Matcha%' THEN 'Matcha'
        WHEN campaign_name ILIKE '%Matte Lipstick%'
        OR campaign_name ILIKE '%Holographic Pouch%' THEN 'Matte_lipstick'
        WHEN campaign_name ILIKE '%Matte Liquid%' THEN 'Matte_liquid'
        WHEN campaign_name ILIKE '%Tinted Moisturiser%' THEN 'Tinted_moisturiser'
        WHEN campaign_name ILIKE '%nail%'
        AND campaign_name NOT ILIKE '%coat%'
        AND campaign_name NOT ILIKE '%Stick On Nails%'
        AND campaign_name NOT ILIKE '%Twist & Erase%' THEN 'Nail_paint'
        WHEN campaign_name ILIKE '%PALMONAS%' THEN 'PALMONAS'
        WHEN campaign_name ILIKE '%Pink Therapy%' THEN 'Pink_therapy'
        WHEN campaign_name ILIKE '%Prime Matte Lipstick%' THEN 'Prime_matte'
        WHEN campaign_name ILIKE '%Centre Stage Primer%' THEN 'Primer'
        WHEN campaign_name ILIKE '%pro%'
        AND campaign_name NOT ILIKE '%hd%'
        AND campaign_name NOT ILIKE '%everyday%'
        AND campaign_name NOT ILIKE '%makeup%'
        AND campaign_name NOT ILIKE '%eyeshadow%'
        AND campaign_name NOT ILIKE '%lipstick%'
        AND campaign_name NOT ILIKE '%banana powder%'
        AND campaign_name NOT ILIKE '%proof%' THEN 'Pro'
        WHEN campaign_name ILIKE '%pro%'
        AND (
          campaign_name ILIKE '%hd%'
          OR campaign_name ILIKE '%makeup%'
          OR campaign_name ILIKE '%eyeshadow%'
          OR campaign_name ILIKE '%lipstick%'
          OR campaign_name ILIKE '%banana powder%'
        ) THEN 'Pro_hd'
        WHEN campaign_name ILIKE '%See Me Shine%'
        AND campaign_name NOT ILIKE '%lip%' THEN 'See_me_shine'
        WHEN campaign_name ILIKE '%serum%'
        AND campaign_name NOT ILIKE '%everyday face bright%'
        AND campaign_name NOT ILIKE '%matcha%'
        AND campaign_name NOT ILIKE '%pink theraphy%'
        AND campaign_name NOT ILIKE '%face%'
        AND campaign_name NOT ILIKE '%snail%'
        AND campaign_name NOT ILIKE '%eyebrow%' THEN 'Serum'
        WHEN campaign_name ILIKE '%Shine Forever%' THEN 'Shine_forever'
        WHEN campaign_name ILIKE '%Hot Shot Face & Body Glowstick%' THEN 'Shiner'
        WHEN campaign_name ILIKE '%sindoor%' THEN 'Sindoor'
        WHEN campaign_name ILIKE '%Stay Forever Matte Liquid Lipsticks%' THEN 'Stay_forever'
        WHEN campaign_name ILIKE '%Stay With Me%'
        AND campaign_name NOT ILIKE '%duo%'
        AND campaign_name NOT ILIKE '%mini%' THEN 'Stay_with_me'
        WHEN campaign_name ILIKE '%Sucker Oil Pulling Stick%' THEN 'Sucker'
        WHEN campaign_name ILIKE '%Sunscreen%'
        AND campaign_name NOT ILIKE '%invicible%' THEN 'Sunscreen'
        WHEN campaign_name ILIKE '%Tip Tip Water Tint%' THEN 'Tip_tip'
        WHEN campaign_name ILIKE '%Toner%' THEN 'Toner'
        WHEN (
          campaign_name ILIKE '%pouch%'
          OR campaign_name ILIKE '%superblender%'
          OR campaign_name ILIKE '%brush%'
        )
        AND campaign_name NOT ILIKE '%lit%' THEN 'Tools_and_accessories'
        WHEN campaign_name ILIKE '%You Are Blushing%' THEN 'You_are_blushing'
        WHEN campaign_name ILIKE '%You Are glowing%' THEN 'You_are_glowing'
        ELSE 'others_unmapped'
      END AS campaign_group,
      total_budget_burnt AS metric
    FROM renee_other_ads.renee_zepto_ads_sept25_nov25
    WHERE campaign_date BETWEEN '2024-01-01' AND '2025-11-30'
  )
  SELECT "Date",
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'princess' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_princess_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Midnight' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Midnight_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'blush' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_blush_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Body_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Body_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Bollywood_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Bollywood_filter' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Bollywood_filter_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Brushes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Brushes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Color_fix' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Color_fix_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combo' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Combo_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Combos' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Combos_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Cover_up' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Cover_up_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Creme' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Creme_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everstay' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Everstay_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Everyday_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Everyday_face_bright' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Everyday_face_bright_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eye_stick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Eye_stick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyebrow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Eyebrow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyelashes' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Eyelashes_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeliner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Eyeliner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Eyeshadow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Eyeshadow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_5' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Fab_5_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fab_bullet' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Fab_bullet_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_base' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Face_base_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Face_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Face_gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Face_mist' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Face_mist_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fearless' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Fearless_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Fragrances' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Fragrances_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Frizz_free' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Frizz_free_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glam' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Glam_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Glitterish' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Glitterish_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'H2O_Hydrating' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_H2O_Hydrating_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Highlighter_cream' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Highlighter_cream_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Kajal' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Kajal_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Drip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Lip_Drip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_Gloss' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Lip_Gloss_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lip_liner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Lip_liner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Liquid_Lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Liquid_Lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Look_Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Look_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Lumi_glow' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Lumi_glow_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Madness' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Madness_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Makeup' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Makeup_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mascara' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Mascara_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Mask' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Mask_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matcha' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Matcha_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_lipstick' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Matte_lipstick_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Matte_liquid' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Matte_liquid_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tinted_moisturiser' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Tinted_moisturiser_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Nail_paint' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Nail_paint_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'PALMONAS' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_PALMONAS_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pink_therapy' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Pink_therapy_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Prime_matte' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Prime_matte_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Primer' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Primer_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Pro_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Pro_hd' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Pro_hd_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'See_me_shine' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_See_me_shine_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Serum' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Serum_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shine_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Shine_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Shiner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Shiner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sindoor' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Sindoor_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_forever' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Stay_forever_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Stay_with_me' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Stay_with_me_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sucker' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Sucker_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Sunscreen' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Sunscreen_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tip_tip' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Tip_tip_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Toner' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Toner_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'Tools_and_accessories' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_Tools_and_accessories_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_blush_nationaling' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_You_are_blushing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'You_are_glowing' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_You_are_glowing_national,
    COALESCE(
      SUM(
        CASE
          WHEN campaign_group = 'others_unmapped' THEN metric
          ELSE 0
        END
      ),
      0
    ) AS zepto_ads_others_unmapped_national
  FROM categorized
  GROUP BY "Date"
  ORDER BY "Date"
);
)