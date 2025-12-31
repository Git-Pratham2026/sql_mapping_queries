with step3 AS (
  SELECT 
    COALESCE(d1."Date", d2."Date") AS date,
    COALESCE(d1."Geo", d2."Geo") AS region,
    COALESCE(d1.D2C_Y_princess_Princess, 0) AS D2C_Y_princess_Princess,
    COALESCE(d2.Meta_princess, 0) AS Meta_princess,
    COALESCE(d2.Meta_Body_mist, 0) AS Meta_Body_mist,
    COALESCE(d2.Meta_Bollywood_filter, 0) AS Meta_Bollywood_filter,
    COALESCE(d2.Meta_Bollywood, 0) AS Meta_Bollywood,
    COALESCE(d2.Meta_Brush, 0) AS Meta_Brush,
    COALESCE(d2.Meta_Color_fix, 0) AS Meta_Color_fix,
    COALESCE(d2.Meta_Combo, 0) AS Meta_Combo,
    COALESCE(d2.Meta_Combos, 0) AS Meta_Combos,
    COALESCE(d2.Meta_Cover_up, 0) AS Meta_Cover_up,
    COALESCE(d2.Meta_Creme, 0) AS Meta_Creme,
    COALESCE(d2.Meta_Everstay, 0) AS Meta_Everstay,
    COALESCE(d2.Meta_Everyday, 0) AS Meta_Everyday,
    COALESCE(d2.Meta_Everyday_face_bright, 0) AS Meta_Everyday_face_bright,
    COALESCE(d2.Meta_Eyeliner, 0) AS Meta_Eyeliner,
    COALESCE(d2.Meta_Fab5, 0) AS Meta_Fab5,
    COALESCE(d2.Meta_Face_gloss, 0) AS Meta_Face_gloss,
    COALESCE(d2.Meta_Fearless, 0) AS Meta_Fearless,
    COALESCE(d2.Meta_fragrances, 0) AS Meta_fragrances,
    COALESCE(d2.Meta_Frizz_free, 0) AS Meta_Frizz_free,
    COALESCE(d2.Meta_Glam, 0) AS Meta_Glam,
    COALESCE(d2.Meta_Glitterish, 0) AS Meta_Glitterish,
    COALESCE(d2.Meta_H2O, 0) AS Meta_H2O,
    COALESCE(d2.Meta_Kajal, 0) AS Meta_Kajal,
    COALESCE(d2.Meta_Lip_drip, 0) AS Meta_Lip_drip,
    COALESCE(d2.Meta_Lip_liner, 0) AS Meta_Lip_liner,
    COALESCE(d2.Meta_Lumi_glow, 0) AS Meta_Lumi_glow,
    COALESCE(d2.Meta_Madness, 0) AS Meta_Madness,
    COALESCE(d2.Meta_Makeup, 0) AS Meta_Makeup,
    COALESCE(d2.Meta_Mascara, 0) AS Meta_Mascara,
    COALESCE(d2.Meta_Matte_lipstick, 0) AS Meta_Matte_lipstick,
    COALESCE(d2.Meta_Midnight, 0) AS Meta_Midnight,
    COALESCE(d2.Meta_Palmonas, 0) AS Meta_Palmonas,
    COALESCE(d2.Meta_Pink_therapy, 0) AS Meta_Pink_therapy,
    COALESCE(d2.Meta_Prime_matte, 0) AS Meta_Prime_matte,
    COALESCE(d2.Meta_Pro_hd, 0) AS Meta_Pro_hd,
    COALESCE(d2.Meta_See_me_shine, 0) AS Meta_See_me_shine,
    COALESCE(d2.Meta_Serum, 0) AS Meta_Serum,
    COALESCE(d2.Meta_Shine_forever, 0) AS Meta_Shine_forever,
    COALESCE(d2.Meta_Liquid_sindoor, 0) AS Meta_Liquid_sindoor,
    COALESCE(d2.Meta_Stay_forever, 0) AS Meta_Stay_forever,
    COALESCE(d2.Meta_Stay_with_me, 0) AS Meta_Stay_with_me,
    COALESCE(d2.Meta_Sucker, 0) AS Meta_Sucker,
    COALESCE(d2.Meta_Sunscreen, 0) AS Meta_Sunscreen,
    COALESCE(d2.Meta_Tip_tip, 0) AS Meta_Tip_tip,
    COALESCE(d2.Meta_Toner, 0) AS Meta_Toner,
    COALESCE(d2.Meta_You_are_blushing, 0) AS Meta_You_are_blushing,
    COALESCE(d2.Meta_You_are_glowing, 0) AS Meta_You_are_glowing,
    COALESCE(d2.Meta_others_unmapped, 0) AS Meta_others_unmapped,
    COALESCE(d2.Meta_all, 0) AS Meta_all
  FROM DS_D2C_PRINCESS_2 d1
  FULL OUTER JOIN DS_FB_2 d2 
    ON d1."Date" = d2."Date" AND d1."Geo" = d2."Geo"
),

step4 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Meta_all,
    COALESCE(d2.Google_Demand_gen, 0) AS Google_Demand_gen,
    COALESCE(d2.Google_DISPLAY, 0) AS Google_DISPLAY,
    COALESCE(d2.Google_UAC, 0) AS Google_UAC,
    COALESCE(d2.Google_Perf_Max, 0) AS Google_Perf_Max,
    COALESCE(d2.Google_Search, 0) AS Google_Search,
    COALESCE(d2.Google_SHOPPING, 0) AS Google_SHOPPING,
    COALESCE(d2.Google_Video, 0) AS Google_Video,
    COALESCE(d2.Google_others, 0) AS Google_others,
    COALESCE(d2.Google_search_brand, 0) AS Google_search_brand,
    COALESCE(d2.Google_search_non_brand, 0) AS Google_search_non_brand,
    COALESCE(d2.Google_dg_video, 0) AS Google_dg_video,
    COALESCE(d2.Google_dg_non_video, 0) AS Google_dg_non_video,
    COALESCE(d2.Google_all, 0) AS Google_all
  FROM step3 d1
  FULL OUTER JOIN DS_GADS_2 d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step5 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_all,
    d1.Google_all,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_search_non_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,

    COALESCE(d2.d2c_cosmetisc_Fearless, 0) AS d2c_cosmetisc_Fragrances,
    COALESCE(d2.d2c_cosmetisc_Midnight, 0) AS d2c_cosmetisc_Midnight,
    COALESCE(d2.d2c_cosmetisc_Cover_up, 0) AS d2c_cosmetisc_Cover_up,
    COALESCE(d2.d2c_cosmetisc_princess, 0) AS d2c_cosmetisc_princess,
    COALESCE(d2.d2c_cosmetisc_Sunscreen, 0) AS d2c_cosmetisc_Sunscreen,
    COALESCE(d2.d2c_cosmetisc_Nail_paint, 0) AS d2c_cosmetisc_Nail_paint,
    COALESCE(d2.d2c_cosmetisc_Matte_lipstick, 0) AS d2c_cosmetisc_Matte_lipstick,
    COALESCE(d2.d2c_cosmetisc_Kajal, 0) AS d2c_cosmetisc_Kajal,
    COALESCE(d2.d2c_cosmetisc_Everyday, 0) AS d2c_cosmetisc_Everyday,
    COALESCE(d2.d2c_cosmetisc_Frizz_free, 0) AS d2c_cosmetisc_Frizz_free,
    COALESCE(d2.d2c_cosmetisc_Lumi_glow, 0) AS d2c_cosmetisc_Lumi_glow,
    COALESCE(d2.d2c_cosmetisc_Madness, 0) AS d2c_cosmetisc_Madness,
    COALESCE(d2.d2c_cosmetisc_Matte_liquid, 0) AS d2c_cosmetisc_Matte_liquid,
    COALESCE(d2.d2c_cosmetisc_Bollywood_filter, 0) AS d2c_cosmetisc_Bollywood_filter,
    COALESCE(d2.d2c_cosmetisc_Eyeliner, 0) AS d2c_cosmetisc_Eyeliner,
    COALESCE(d2.d2c_cosmetisc_Mascara, 0) AS d2c_cosmetisc_Mascara,
    COALESCE(d2.d2c_cosmetisc_Tip_tip, 0) AS d2c_cosmetisc_Tip_tip,
    COALESCE(d2.d2c_cosmetisc_Pro_hd, 0) AS d2c_cosmetisc_Pro_hd,
    COALESCE(d2.d2c_cosmetisc_Face_base, 0) AS d2c_cosmetisc_Face_base,
    COALESCE(d2.d2c_cosmetisc_Makeup, 0) AS d2c_cosmetisc_Makeup,
    COALESCE(d2.d2c_cosmetisc_Glam, 0) AS d2c_cosmetisc_Glam,

    COALESCE(
      d2.d2c_cosmetisc_blush
    + d2.d2c_cosmetisc_Body_mist
    + d2.d2c_cosmetisc_Bollywood
    + d2.d2c_cosmetisc_Brushes
    + d2.d2c_cosmetisc_Color_fix
    + d2.d2c_cosmetisc_Combo
    + d2.d2c_cosmetisc_Combos
    + d2.d2c_cosmetisc_Creme
    + d2.d2c_cosmetisc_Everstay
    + d2.d2c_cosmetisc_Everyday_face_bright
    + d2.d2c_cosmetisc_Eye_stick
    + d2.d2c_cosmetisc_Eyebrow
    + d2.d2c_cosmetisc_Eyelashes
    + d2.d2c_cosmetisc_Eyeshadow
    + d2.d2c_cosmetisc_Fab_5
    + d2.d2c_cosmetisc_Fab_bullet
    + d2.d2c_cosmetisc_Face_cream
    + d2.d2c_cosmetisc_Face_gloss
    + d2.d2c_cosmetisc_Face_mist
    + d2.d2c_cosmetisc_Fearless
    + d2.d2c_cosmetisc_Glitterish
    + d2.d2c_cosmetisc_H2O_Hydrating
    + d2.d2c_cosmetisc_Highlighter_cream
    + d2.d2c_cosmetisc_Lip_Drip
    + d2.d2c_cosmetisc_Lip_Gloss
    + d2.d2c_cosmetisc_Lip_liner
    + d2.d2c_cosmetisc_Lipstick
    + d2.d2c_cosmetisc_Liquid_Lipstick
    + d2.d2c_cosmetisc_Look_Makeup
    + d2.d2c_cosmetisc_Mask
    + d2.d2c_cosmetisc_Matcha
    + d2.d2c_cosmetisc_Tinted_moisturiser
    + d2.d2c_cosmetisc_PALMONAS
    + d2.d2c_cosmetisc_Pink_therapy
    + d2.d2c_cosmetisc_Prime_matte
    + d2.d2c_cosmetisc_Primer
    + d2.d2c_cosmetisc_Pro
    + d2.d2c_cosmetisc_See_me_shine
    + d2.d2c_cosmetisc_Serum
    + d2.d2c_cosmetisc_Shine_forever
    + d2.d2c_cosmetisc_Shiner
    + d2.d2c_cosmetisc_Sindoor
    + d2.d2c_cosmetisc_Stay_forever
    + d2.d2c_cosmetisc_Stay_with_me
    + d2.d2c_cosmetisc_Sucker
    + d2.d2c_cosmetisc_Toner
    + d2.d2c_cosmetisc_Tools_and_accessories
    + d2.d2c_cosmetisc_You_are_blushing
    + d2.d2c_cosmetisc_You_are_glowing
    + d2.d2c_cosmetisc_others_unmapped
      , 0) AS d2c_cosmetisc_other

  FROM step4 d1
  FULL OUTER JOIN DS_D2C_COSMETICS d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step7 AS (
  SELECT
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_all,
    d1.Google_all,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_search_non_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,


    COALESCE(d2.discount_Fragrances, 0) AS discount_Fragrances,
    COALESCE(d2.discount_Midnight, 0) AS discount_Midnight,
    COALESCE(d2.discount_Cover_up, 0) AS discount_Cover_up,
    COALESCE(d2.discount_princess, 0) AS discount_princess,
    COALESCE(d2.discount_Sunscreen, 0) AS discount_Sunscreen,
    COALESCE(d2.discount_Nail_paint, 0) AS discount_Nail_paint,
    COALESCE(d2.discount_Matte_lipstick, 0) AS discount_Matte_lipstick,
    COALESCE(d2.discount_Kajal, 0) AS discount_Kajal,
    COALESCE(d2.discount_Everyday, 0) AS discount_Everyday,
    COALESCE(d2.discount_Frizz_free, 0) AS discount_Frizz_free,
    COALESCE(d2.discount_Lumi_glow, 0) AS discount_Lumi_glow,
    COALESCE(d2.discount_Madness, 0) AS discount_Madness,
    COALESCE(d2.discount_Matte_liquid, 0) AS discount_Matte_liquid,
    COALESCE(d2.discount_Bollywood_filter, 0) AS discount_Bollywood_filter,
    COALESCE(d2.discount_Eyeliner, 0) AS discount_Eyeliner,
    COALESCE(d2.discount_Mascara, 0) AS discount_Mascara,
    COALESCE(d2.discount_Tip_tip, 0) AS discount_Tip_tip,
    COALESCE(d2.discount_Pro_hd, 0) AS discount_Pro_hd,
    COALESCE(d2.discount_Face_base, 0) AS discount_Face_base,
    COALESCE(d2.discount_Makeup, 0) AS discount_Makeup,
    COALESCE(d2.discount_Glam, 0) AS discount_Glam,

      COALESCE(
      d2.discount_blush
      + d2.discount_Body_mist
      + d2.discount_Bollywood
      + d2.discount_Brushes
      + d2.discount_Color_fix
      + d2.discount_Combo
      + d2.discount_Combos
      + d2.discount_Creme
      + d2.discount_Everstay
      + d2.discount_Everyday_face_bright
      + d2.discount_Eye_stick
      + d2.discount_Eyebrow
      + d2.discount_Eyelashes
      + d2.discount_Eyeshadow
      + d2.discount_Fab_5
      + d2.discount_Fab_bullet
      + d2.discount_Face_cream
      + d2.discount_Face_gloss
      + d2.discount_Face_mist
      + d2.discount_Fearless
      + d2.discount_Glitterish
      + d2.discount_H2O_Hydrating
      + d2.discount_Highlighter_cream
      + d2.discount_Lip_Drip
      + d2.discount_Lip_Gloss
      + d2.discount_Lip_liner
      + d2.discount_Lipstick
      + d2.discount_Liquid_Lipstick
      + d2.discount_Look_Makeup
      + d2.discount_Mask
      + d2.discount_Matcha
      + d2.discount_Tinted_moisturiser
      + d2.discount_PALMONAS
      + d2.discount_Pink_therapy
      + d2.discount_Prime_matte
      + d2.discount_Primer
      + d2.discount_Pro
      + d2.discount_See_me_shine
      + d2.discount_Serum
      + d2.discount_Shine_forever
      + d2.discount_Shiner
      + d2.discount_Sindoor
      + d2.discount_Stay_forever
      + d2.discount_Stay_with_me
      + d2.discount_Sucker
      + d2.discount_Toner
      + d2.discount_Tools_and_accessories
      + d2.discount_You_are_blushing
      + d2.discount_You_are_glowing
      + d2.discount_others_unmapped
  , 0) AS discount_other

  FROM step5 d1
  FULL OUTER JOIN DS_DISCOUNT d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),


step8 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    d1.Meta_all,
    d1.Google_all,
    d1.region,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_search_non_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,

    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,

    COALESCE(d2.OTH_Y_DailyAlliance, 0) AS OTH_Y_DailyAlliance
  FROM step7 d1
  FULL OUTER JOIN DS_DA_2 d2
    ON d1.date = d2."Date"
),

step9 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_all,
    d1.Google_all,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_search_non_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,
    
    d1.OTH_Y_DailyAlliance,
    COALESCE(d2.OTH_NMD_DailyAlliance, 0) AS OTH_NMD_DailyAlliance,
    COALESCE(d2.AMAZON_NMD_AmazonAds, 0) AS AMAZON_NMD_AmazonAds,
    COALESCE(d2.FLIPKART_NMD_FlipkartAds, 0) AS FLIPKART_NMD_FlipkartAds
    FROM step8 d1
  FULL OUTER JOIN DS_website_affiliates_2 d2
    ON d1.date = d2."Date"
),

step10 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    d1.Meta_all,
    d1.Google_all,
    d1.region,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    d1.Google_search_non_brand,
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,
    
    d1.OTH_Y_DailyAlliance,
    d1.OTH_NMD_DailyAlliance,
    d1.AMAZON_NMD_AmazonAds,
    d1.FLIPKART_NMD_FlipkartAds,

    COALESCE(d2.Google_Demand_gen_national , 0) AS Google_Demand_gen_national,
    COALESCE(d2.Google_DISPLAY_national, 0) AS Google_DISPLAY_national,
    COALESCE(d2.Google_UAC_national, 0) AS Google_UAC_national,
    COALESCE(d2.Google_Perf_Max_national, 0) AS Google_Perf_Max_national,
    COALESCE(d2.Google_Search_national, 0) AS Google_Search_national,
    COALESCE(d2.Google_SHOPPING_national, 0) AS Google_SHOPPING_national,
    COALESCE(d2.Google_Video_national, 0) AS Google_Video_national,
    COALESCE(d2.Google_others_national, 0) AS Google_others_national,
    COALESCE(d2.Google_search_brand_national, 0) AS Google_search_brand_national,
    COALESCE(d2.Google_search_non_brand_national, 0) AS Google_search_non_brand_national,
    COALESCE(d2.Google_all_national, 0) AS Google_all_national
    FROM step9 d1
  FULL OUTER JOIN DS_google_nogeo_2 d2
    ON d1.date = d2."Date"
),

step11 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    d1.Meta_all,
    d1.Google_all,
    d1.region,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_search_non_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,
    
    d1.OTH_Y_DailyAlliance,
    d1.OTH_NMD_DailyAlliance,
    d1.AMAZON_NMD_AmazonAds,
    d1.FLIPKART_NMD_FlipkartAds,

    d1.Google_Demand_gen_national,
    d1.Google_DISPLAY_national,
    d1.Google_UAC_national,
    d1.Google_Perf_Max_national,
    d1.Google_Search_national,
    d1.Google_SHOPPING_national,
    d1.Google_Video_national,
    d1.Google_others_national,
    d1.Google_search_brand_national,
    d1.Google_search_non_brand_national,
    d1.Google_all_national,

    COALESCE(d2.blinkit_spend, 0) AS blinkit_spend
    FROM step10 d1
  FULL OUTER JOIN DS_blinkit_2 d2
    ON d1.date = d2."Date"
),

step12 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    d1.Meta_all,
    d1.Google_all,
    d1.region,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    d1.Google_search_non_brand,
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,
    
    d1.OTH_Y_DailyAlliance,
    d1.OTH_NMD_DailyAlliance,
    d1.AMAZON_NMD_AmazonAds,
    d1.FLIPKART_NMD_FlipkartAds,

    d1.Google_Demand_gen_national,
    d1.Google_DISPLAY_national,
    d1.Google_UAC_national,
    d1.Google_Perf_Max_national,
    d1.Google_Search_national,
    d1.Google_SHOPPING_national,
    d1.Google_Video_national,
    d1.Google_others_national,
    d1.Google_search_brand_national,
    d1.Google_search_non_brand_national,
    d1.Google_all_national,

    d1.blinkit_spend,

    COALESCE(d2.swiggy_spend, 0) AS swiggy_spend
    FROM step11 d1
  FULL OUTER JOIN DS_swiggy_2 d2
    ON d1.date = d2."Date"
),

step13 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    d1.Meta_all,
    d1.Google_all,
    d1.region,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    d1.Google_search_non_brand,
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,
    
    d1.OTH_Y_DailyAlliance,
    d1.OTH_NMD_DailyAlliance,
    d1.AMAZON_NMD_AmazonAds,
    d1.FLIPKART_NMD_FlipkartAds,

    d1.Google_Demand_gen_national,
    d1.Google_DISPLAY_national,
    d1.Google_UAC_national,
    d1.Google_Perf_Max_national,
    d1.Google_Search_national,
    d1.Google_SHOPPING_national,
    d1.Google_Video_national,
    d1.Google_others_national,
    d1.Google_search_brand_national,
    d1.Google_search_non_brand_national,
    d1.Google_all_national,

    d1.blinkit_spend,
    d1.swiggy_spend,

    COALESCE(d2.zepto_spend, 0) AS zepto_spend
    FROM step12 d1
  FULL OUTER JOIN DS_zepto_2 d2
    ON d1.date = d2."Date"
),


step14 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    COALESCE(d1.region, d2."Geo") AS region,
    d1.Meta_all,
    d1.Google_all,
    d1.D2C_Y_princess_Princess,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_search_non_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,
    
    d1.OTH_Y_DailyAlliance,
    d1.OTH_NMD_DailyAlliance,
    d1.AMAZON_NMD_AmazonAds,
    d1.FLIPKART_NMD_FlipkartAds,

    d1.Google_Demand_gen_national,
    d1.Google_DISPLAY_national,
    d1.Google_UAC_national,
    d1.Google_Perf_Max_national,
    d1.Google_Search_national,
    d1.Google_SHOPPING_national,
    d1.Google_Video_national,
    d1.Google_others_national,
    d1.Google_search_brand_national,
    d1.Google_search_non_brand_national,
    d1.Google_all_national,

    d1.blinkit_spend,
    d1.swiggy_spend,
    d1.zepto_spend,

    COALESCE(d2.AMAZON_Fragrances, 0) AS AMAZON_Fragrances,
    COALESCE(d2.AMAZON_Midnight, 0) AS AMAZON_Midnight,
    COALESCE(d2.AMAZON_Cover_up, 0) AS AMAZON_Cover_up,
    COALESCE(d2.AMAZON_princess, 0) AS AMAZON_princess,
    COALESCE(d2.AMAZON_Sunscreen, 0) AS AMAZON_Sunscreen,
    COALESCE(d2.AMAZON_Nail_paint, 0) AS AMAZON_Nail_paint,
    COALESCE(d2.AMAZON_Matte_lipstick, 0) AS AMAZON_Matte_lipstick,
    COALESCE(d2.AMAZON_Kajal, 0) AS AMAZON_Kajal,
    COALESCE(d2.AMAZON_Everyday, 0) AS AMAZON_Everyday,
    COALESCE(d2.AMAZON_Frizz_free, 0) AS AMAZON_Frizz_free,
    COALESCE(d2.AMAZON_Lumi_glow, 0) AS AMAZON_Lumi_glow,
    COALESCE(d2.AMAZON_Madness, 0) AS AMAZON_Madness,
    COALESCE(d2.AMAZON_Matte_liquid, 0) AS AMAZON_Matte_liquid,
    COALESCE(d2.AMAZON_Bollywood_filter, 0) AS AMAZON_Bollywood_filter,
    COALESCE(d2.AMAZON_Eyeliner, 0) AS AMAZON_Eyeliner,
    COALESCE(d2.AMAZON_Mascara, 0) AS AMAZON_Mascara,
    COALESCE(d2.AMAZON_Tip_tip, 0) AS AMAZON_Tip_tip,
    COALESCE(d2.AMAZON_Pro_hd, 0) AS AMAZON_Pro_hd,
    COALESCE(d2.AMAZON_Face_base, 0) AS AMAZON_Face_base,
    COALESCE(d2.AMAZON_Makeup, 0) AS AMAZON_Makeup,
    COALESCE(d2.AMAZON_Glam, 0) AS AMAZON_Glam,

      COALESCE(
        d2.AMAZON_blush
      + d2.AMAZON_Body_mist
      + d2.AMAZON_Bollywood
      + d2.AMAZON_Brushes
      + d2.AMAZON_Color_fix
      + d2.AMAZON_Combo
      + d2.AMAZON_Combos
      + d2.AMAZON_Creme
      + d2.AMAZON_Everstay
      + d2.AMAZON_Everyday_face_bright
      + d2.AMAZON_Eye_stick
      + d2.AMAZON_Eyebrow
      + d2.AMAZON_Eyelashes
      + d2.AMAZON_Eyeshadow
      + d2.AMAZON_Fab_5
      + d2.AMAZON_Fab_bullet
      + d2.AMAZON_Face_cream
      + d2.AMAZON_Face_gloss
      + d2.AMAZON_Face_mist
      + d2.AMAZON_Fearless
      + d2.AMAZON_Glitterish
      + d2.AMAZON_H2O_Hydrating
      + d2.AMAZON_Highlighter_cream
      + d2.AMAZON_Lip_Drip
      + d2.AMAZON_Lip_Gloss
      + d2.AMAZON_Lip_liner
      + d2.AMAZON_Lipstick
      + d2.AMAZON_Liquid_Lipstick
      + d2.AMAZON_Look_Makeup
      + d2.AMAZON_Mask
      + d2.AMAZON_Matcha
      + d2.AMAZON_Tinted_moisturiser
      + d2.AMAZON_PALMONAS
      + d2.AMAZON_Pink_therapy
      + d2.AMAZON_Prime_matte
      + d2.AMAZON_Primer
      + d2.AMAZON_Pro
      + d2.AMAZON_See_me_shine
      + d2.AMAZON_Serum
      + d2.AMAZON_Shine_forever
      + d2.AMAZON_Shiner
      + d2.AMAZON_Sindoor
      + d2.AMAZON_Stay_forever
      + d2.AMAZON_Stay_with_me
      + d2.AMAZON_Sucker
      + d2.AMAZON_Toner
      + d2.AMAZON_Tools_and_accessories
      + d2.AMAZON_You_are_blushing
      + d2.AMAZON_You_are_glowing
      + d2.AMAZON_others_unmapped
  , 0) AS AMAZON_other,

  

    COALESCE(d2.BIGBASKET_Fragrances, 0) AS BIGBASKET_Fragrances,
    COALESCE(d2.BIGBASKET_Midnight, 0) AS BIGBASKET_Midnight,
    COALESCE(d2.BIGBASKET_Cover_up, 0) AS BIGBASKET_Cover_up,
    COALESCE(d2.BIGBASKET_princess, 0) AS BIGBASKET_princess,
    COALESCE(d2.BIGBASKET_Sunscreen, 0) AS BIGBASKET_Sunscreen,
    COALESCE(d2.BIGBASKET_Nail_paint, 0) AS BIGBASKET_Nail_paint,
    COALESCE(d2.BIGBASKET_Matte_lipstick, 0) AS BIGBASKET_Matte_lipstick,
    COALESCE(d2.BIGBASKET_Kajal, 0) AS BIGBASKET_Kajal,
    COALESCE(d2.BIGBASKET_Everyday, 0) AS BIGBASKET_Everyday,
    COALESCE(d2.BIGBASKET_Frizz_free, 0) AS BIGBASKET_Frizz_free,
    COALESCE(d2.BIGBASKET_Lumi_glow, 0) AS BIGBASKET_Lumi_glow,
    COALESCE(d2.BIGBASKET_Madness, 0) AS BIGBASKET_Madness,
    COALESCE(d2.BIGBASKET_Matte_liquid, 0) AS BIGBASKET_Matte_liquid,
    COALESCE(d2.BIGBASKET_Bollywood_filter, 0) AS BIGBASKET_Bollywood_filter,
    COALESCE(d2.BIGBASKET_Eyeliner, 0) AS BIGBASKET_Eyeliner,
    COALESCE(d2.BIGBASKET_Mascara, 0) AS BIGBASKET_Mascara,
    COALESCE(d2.BIGBASKET_Tip_tip, 0) AS BIGBASKET_Tip_tip,
    COALESCE(d2.BIGBASKET_Pro_hd, 0) AS BIGBASKET_Pro_hd,
    COALESCE(d2.BIGBASKET_Face_base, 0) AS BIGBASKET_Face_base,
    COALESCE(d2.BIGBASKET_Makeup, 0) AS BIGBASKET_Makeup,
    COALESCE(d2.BIGBASKET_Glam, 0) AS BIGBASKET_Glam,

      COALESCE(
        d2.BIGBASKET_blush
      + d2.BIGBASKET_Body_mist
      + d2.BIGBASKET_Bollywood
      + d2.BIGBASKET_Brushes
      + d2.BIGBASKET_Color_fix
      + d2.BIGBASKET_Combo
      + d2.BIGBASKET_Combos
      + d2.BIGBASKET_Creme
      + d2.BIGBASKET_Everstay
      + d2.BIGBASKET_Everyday_face_bright
      + d2.BIGBASKET_Eye_stick
      + d2.BIGBASKET_Eyebrow
      + d2.BIGBASKET_Eyelashes
      + d2.BIGBASKET_Eyeshadow
      + d2.BIGBASKET_Fab_5
      + d2.BIGBASKET_Fab_bullet
      + d2.BIGBASKET_Face_cream
      + d2.BIGBASKET_Face_gloss
      + d2.BIGBASKET_Face_mist
      + d2.BIGBASKET_Fearless
      + d2.BIGBASKET_Glitterish
      + d2.BIGBASKET_H2O_Hydrating
      + d2.BIGBASKET_Highlighter_cream
      + d2.BIGBASKET_Lip_Drip
      + d2.BIGBASKET_Lip_Gloss
      + d2.BIGBASKET_Lip_liner
      + d2.BIGBASKET_Lipstick
      + d2.BIGBASKET_Liquid_Lipstick
      + d2.BIGBASKET_Look_Makeup
      + d2.BIGBASKET_Mask
      + d2.BIGBASKET_Matcha
      + d2.BIGBASKET_Tinted_moisturiser
      + d2.BIGBASKET_PALMONAS
      + d2.BIGBASKET_Pink_therapy
      + d2.BIGBASKET_Prime_matte
      + d2.BIGBASKET_Primer
      + d2.BIGBASKET_Pro
      + d2.BIGBASKET_See_me_shine
      + d2.BIGBASKET_Serum
      + d2.BIGBASKET_Shine_forever
      + d2.BIGBASKET_Shiner
      + d2.BIGBASKET_Sindoor
      + d2.BIGBASKET_Stay_forever
      + d2.BIGBASKET_Stay_with_me
      + d2.BIGBASKET_Sucker
      + d2.BIGBASKET_Toner
      + d2.BIGBASKET_Tools_and_accessories
      + d2.BIGBASKET_You_are_blushing
      + d2.BIGBASKET_You_are_glowing
      + d2.BIGBASKET_others_unmapped
  , 0) AS BIGBASKET_other,

  

    COALESCE(d2.BLINKIT_Fragrances, 0) AS BLINKIT_Fragrances,
    COALESCE(d2.BLINKIT_Midnight, 0) AS BLINKIT_Midnight,
    COALESCE(d2.BLINKIT_Cover_up, 0) AS BLINKIT_Cover_up,
    COALESCE(d2.BLINKIT_princess, 0) AS BLINKIT_princess,
    COALESCE(d2.BLINKIT_Sunscreen, 0) AS BLINKIT_Sunscreen,
    COALESCE(d2.BLINKIT_Nail_paint, 0) AS BLINKIT_Nail_paint,
    COALESCE(d2.BLINKIT_Matte_lipstick, 0) AS BLINKIT_Matte_lipstick,
    COALESCE(d2.BLINKIT_Kajal, 0) AS BLINKIT_Kajal,
    COALESCE(d2.BLINKIT_Everyday, 0) AS BLINKIT_Everyday,
    COALESCE(d2.BLINKIT_Frizz_free, 0) AS BLINKIT_Frizz_free,
    COALESCE(d2.BLINKIT_Lumi_glow, 0) AS BLINKIT_Lumi_glow,
    COALESCE(d2.BLINKIT_Madness, 0) AS BLINKIT_Madness,
    COALESCE(d2.BLINKIT_Matte_liquid, 0) AS BLINKIT_Matte_liquid,
    COALESCE(d2.BLINKIT_Bollywood_filter, 0) AS BLINKIT_Bollywood_filter,
    COALESCE(d2.BLINKIT_Eyeliner, 0) AS BLINKIT_Eyeliner,
    COALESCE(d2.BLINKIT_Mascara, 0) AS BLINKIT_Mascara,
    COALESCE(d2.BLINKIT_Tip_tip, 0) AS BLINKIT_Tip_tip,
    COALESCE(d2.BLINKIT_Pro_hd, 0) AS BLINKIT_Pro_hd,
    COALESCE(d2.BLINKIT_Face_base, 0) AS BLINKIT_Face_base,
    COALESCE(d2.BLINKIT_Makeup, 0) AS BLINKIT_Makeup,
    COALESCE(d2.BLINKIT_Glam, 0) AS BLINKIT_Glam,

      COALESCE(
        d2.BLINKIT_blush
      + d2.BLINKIT_Body_mist
      + d2.BLINKIT_Bollywood
      + d2.BLINKIT_Brushes
      + d2.BLINKIT_Color_fix
      + d2.BLINKIT_Combo
      + d2.BLINKIT_Combos
      + d2.BLINKIT_Creme
      + d2.BLINKIT_Everstay
      + d2.BLINKIT_Everyday_face_bright
      + d2.BLINKIT_Eye_stick
      + d2.BLINKIT_Eyebrow
      + d2.BLINKIT_Eyelashes
      + d2.BLINKIT_Eyeshadow
      + d2.BLINKIT_Fab_5
      + d2.BLINKIT_Fab_bullet
      + d2.BLINKIT_Face_cream
      + d2.BLINKIT_Face_gloss
      + d2.BLINKIT_Face_mist
      + d2.BLINKIT_Fearless
      + d2.BLINKIT_Glitterish
      + d2.BLINKIT_H2O_Hydrating
      + d2.BLINKIT_Highlighter_cream
      + d2.BLINKIT_Lip_Drip
      + d2.BLINKIT_Lip_Gloss
      + d2.BLINKIT_Lip_liner
      + d2.BLINKIT_Lipstick
      + d2.BLINKIT_Liquid_Lipstick
      + d2.BLINKIT_Look_Makeup
      + d2.BLINKIT_Mask
      + d2.BLINKIT_Matcha
      + d2.BLINKIT_Tinted_moisturiser
      + d2.BLINKIT_PALMONAS
      + d2.BLINKIT_Pink_therapy
      + d2.BLINKIT_Prime_matte
      + d2.BLINKIT_Primer
      + d2.BLINKIT_Pro
      + d2.BLINKIT_See_me_shine
      + d2.BLINKIT_Serum
      + d2.BLINKIT_Shine_forever
      + d2.BLINKIT_Shiner
      + d2.BLINKIT_Sindoor
      + d2.BLINKIT_Stay_forever
      + d2.BLINKIT_Stay_with_me
      + d2.BLINKIT_Sucker
      + d2.BLINKIT_Toner
      + d2.BLINKIT_Tools_and_accessories
      + d2.BLINKIT_You_are_blushing
      + d2.BLINKIT_You_are_glowing
      + d2.BLINKIT_others_unmapped
  , 0) AS BLINKIT_other,

  

    COALESCE(d2.FLIPKART_Fragrances, 0) AS FLIPKART_Fragrances,
    COALESCE(d2.FLIPKART_Midnight, 0) AS FLIPKART_Midnight,
    COALESCE(d2.FLIPKART_Cover_up, 0) AS FLIPKART_Cover_up,
    COALESCE(d2.FLIPKART_princess, 0) AS FLIPKART_princess,
    COALESCE(d2.FLIPKART_Sunscreen, 0) AS FLIPKART_Sunscreen,
    COALESCE(d2.FLIPKART_Nail_paint, 0) AS FLIPKART_Nail_paint,
    COALESCE(d2.FLIPKART_Matte_lipstick, 0) AS FLIPKART_Matte_lipstick,
    COALESCE(d2.FLIPKART_Kajal, 0) AS FLIPKART_Kajal,
    COALESCE(d2.FLIPKART_Everyday, 0) AS FLIPKART_Everyday,
    COALESCE(d2.FLIPKART_Frizz_free, 0) AS FLIPKART_Frizz_free,
    COALESCE(d2.FLIPKART_Lumi_glow, 0) AS FLIPKART_Lumi_glow,
    COALESCE(d2.FLIPKART_Madness, 0) AS FLIPKART_Madness,
    COALESCE(d2.FLIPKART_Matte_liquid, 0) AS FLIPKART_Matte_liquid,
    COALESCE(d2.FLIPKART_Bollywood_filter, 0) AS FLIPKART_Bollywood_filter,
    COALESCE(d2.FLIPKART_Eyeliner, 0) AS FLIPKART_Eyeliner,
    COALESCE(d2.FLIPKART_Mascara, 0) AS FLIPKART_Mascara,
    COALESCE(d2.FLIPKART_Tip_tip, 0) AS FLIPKART_Tip_tip,
    COALESCE(d2.FLIPKART_Pro_hd, 0) AS FLIPKART_Pro_hd,
    COALESCE(d2.FLIPKART_Face_base, 0) AS FLIPKART_Face_base,
    COALESCE(d2.FLIPKART_Makeup, 0) AS FLIPKART_Makeup,
    COALESCE(d2.FLIPKART_Glam, 0) AS FLIPKART_Glam,

      COALESCE(
        d2.FLIPKART_blush
      + d2.FLIPKART_Body_mist
      + d2.FLIPKART_Bollywood
      + d2.FLIPKART_Brushes
      + d2.FLIPKART_Color_fix
      + d2.FLIPKART_Combo
      + d2.FLIPKART_Combos
      + d2.FLIPKART_Creme
      + d2.FLIPKART_Everstay
      + d2.FLIPKART_Everyday_face_bright
      + d2.FLIPKART_Eye_stick
      + d2.FLIPKART_Eyebrow
      + d2.FLIPKART_Eyelashes
      + d2.FLIPKART_Eyeshadow
      + d2.FLIPKART_Fab_5
      + d2.FLIPKART_Fab_bullet
      + d2.FLIPKART_Face_cream
      + d2.FLIPKART_Face_gloss
      + d2.FLIPKART_Face_mist
      + d2.FLIPKART_Fearless
      + d2.FLIPKART_Glitterish
      + d2.FLIPKART_H2O_Hydrating
      + d2.FLIPKART_Highlighter_cream
      + d2.FLIPKART_Lip_Drip
      + d2.FLIPKART_Lip_Gloss
      + d2.FLIPKART_Lip_liner
      + d2.FLIPKART_Lipstick
      + d2.FLIPKART_Liquid_Lipstick
      + d2.FLIPKART_Look_Makeup
      + d2.FLIPKART_Mask
      + d2.FLIPKART_Matcha
      + d2.FLIPKART_Tinted_moisturiser
      + d2.FLIPKART_PALMONAS
      + d2.FLIPKART_Pink_therapy
      + d2.FLIPKART_Prime_matte
      + d2.FLIPKART_Primer
      + d2.FLIPKART_Pro
      + d2.FLIPKART_See_me_shine
      + d2.FLIPKART_Serum
      + d2.FLIPKART_Shine_forever
      + d2.FLIPKART_Shiner
      + d2.FLIPKART_Sindoor
      + d2.FLIPKART_Stay_forever
      + d2.FLIPKART_Stay_with_me
      + d2.FLIPKART_Sucker
      + d2.FLIPKART_Toner
      + d2.FLIPKART_Tools_and_accessories
      + d2.FLIPKART_You_are_blushing
      + d2.FLIPKART_You_are_glowing
      + d2.FLIPKART_others_unmapped
  , 0) AS FLIPKART_other,

  

    COALESCE(d2.MEESHO_Fragrances, 0) AS MEESHO_Fragrances,
    COALESCE(d2.MEESHO_Midnight, 0) AS MEESHO_Midnight,
    COALESCE(d2.MEESHO_Cover_up, 0) AS MEESHO_Cover_up,
    COALESCE(d2.MEESHO_princess, 0) AS MEESHO_princess,
    COALESCE(d2.MEESHO_Sunscreen, 0) AS MEESHO_Sunscreen,
    COALESCE(d2.MEESHO_Nail_paint, 0) AS MEESHO_Nail_paint,
    COALESCE(d2.MEESHO_Matte_lipstick, 0) AS MEESHO_Matte_lipstick,
    COALESCE(d2.MEESHO_Kajal, 0) AS MEESHO_Kajal,
    COALESCE(d2.MEESHO_Everyday, 0) AS MEESHO_Everyday,
    COALESCE(d2.MEESHO_Frizz_free, 0) AS MEESHO_Frizz_free,
    COALESCE(d2.MEESHO_Lumi_glow, 0) AS MEESHO_Lumi_glow,
    COALESCE(d2.MEESHO_Madness, 0) AS MEESHO_Madness,
    COALESCE(d2.MEESHO_Matte_liquid, 0) AS MEESHO_Matte_liquid,
    COALESCE(d2.MEESHO_Bollywood_filter, 0) AS MEESHO_Bollywood_filter,
    COALESCE(d2.MEESHO_Eyeliner, 0) AS MEESHO_Eyeliner,
    COALESCE(d2.MEESHO_Mascara, 0) AS MEESHO_Mascara,
    COALESCE(d2.MEESHO_Tip_tip, 0) AS MEESHO_Tip_tip,
    COALESCE(d2.MEESHO_Pro_hd, 0) AS MEESHO_Pro_hd,
    COALESCE(d2.MEESHO_Face_base, 0) AS MEESHO_Face_base,
    COALESCE(d2.MEESHO_Makeup, 0) AS MEESHO_Makeup,
    COALESCE(d2.MEESHO_Glam, 0) AS MEESHO_Glam,

      COALESCE(
        d2.MEESHO_blush
      + d2.MEESHO_Body_mist
      + d2.MEESHO_Bollywood
      + d2.MEESHO_Brushes
      + d2.MEESHO_Color_fix
      + d2.MEESHO_Combo
      + d2.MEESHO_Combos
      + d2.MEESHO_Creme
      + d2.MEESHO_Everstay
      + d2.MEESHO_Everyday_face_bright
      + d2.MEESHO_Eye_stick
      + d2.MEESHO_Eyebrow
      + d2.MEESHO_Eyelashes
      + d2.MEESHO_Eyeshadow
      + d2.MEESHO_Fab_5
      + d2.MEESHO_Fab_bullet
      + d2.MEESHO_Face_cream
      + d2.MEESHO_Face_gloss
      + d2.MEESHO_Face_mist
      + d2.MEESHO_Fearless
      + d2.MEESHO_Glitterish
      + d2.MEESHO_H2O_Hydrating
      + d2.MEESHO_Highlighter_cream
      + d2.MEESHO_Lip_Drip
      + d2.MEESHO_Lip_Gloss
      + d2.MEESHO_Lip_liner
      + d2.MEESHO_Lipstick
      + d2.MEESHO_Liquid_Lipstick
      + d2.MEESHO_Look_Makeup
      + d2.MEESHO_Mask
      + d2.MEESHO_Matcha
      + d2.MEESHO_Tinted_moisturiser
      + d2.MEESHO_PALMONAS
      + d2.MEESHO_Pink_therapy
      + d2.MEESHO_Prime_matte
      + d2.MEESHO_Primer
      + d2.MEESHO_Pro
      + d2.MEESHO_See_me_shine
      + d2.MEESHO_Serum
      + d2.MEESHO_Shine_forever
      + d2.MEESHO_Shiner
      + d2.MEESHO_Sindoor
      + d2.MEESHO_Stay_forever
      + d2.MEESHO_Stay_with_me
      + d2.MEESHO_Sucker
      + d2.MEESHO_Toner
      + d2.MEESHO_Tools_and_accessories
      + d2.MEESHO_You_are_blushing
      + d2.MEESHO_You_are_glowing
      + d2.MEESHO_others_unmapped
  , 0) AS MEESHO_other,

  

    COALESCE(d2.MYNTRA_Fragrances, 0) AS MYNTRA_Fragrances,
    COALESCE(d2.MYNTRA_Midnight, 0) AS MYNTRA_Midnight,
    COALESCE(d2.MYNTRA_Cover_up, 0) AS MYNTRA_Cover_up,
    COALESCE(d2.MYNTRA_princess, 0) AS MYNTRA_princess,
    COALESCE(d2.MYNTRA_Sunscreen, 0) AS MYNTRA_Sunscreen,
    COALESCE(d2.MYNTRA_Nail_paint, 0) AS MYNTRA_Nail_paint,
    COALESCE(d2.MYNTRA_Matte_lipstick, 0) AS MYNTRA_Matte_lipstick,
    COALESCE(d2.MYNTRA_Kajal, 0) AS MYNTRA_Kajal,
    COALESCE(d2.MYNTRA_Everyday, 0) AS MYNTRA_Everyday,
    COALESCE(d2.MYNTRA_Frizz_free, 0) AS MYNTRA_Frizz_free,
    COALESCE(d2.MYNTRA_Lumi_glow, 0) AS MYNTRA_Lumi_glow,
    COALESCE(d2.MYNTRA_Madness, 0) AS MYNTRA_Madness,
    COALESCE(d2.MYNTRA_Matte_liquid, 0) AS MYNTRA_Matte_liquid,
    COALESCE(d2.MYNTRA_Bollywood_filter, 0) AS MYNTRA_Bollywood_filter,
    COALESCE(d2.MYNTRA_Eyeliner, 0) AS MYNTRA_Eyeliner,
    COALESCE(d2.MYNTRA_Mascara, 0) AS MYNTRA_Mascara,
    COALESCE(d2.MYNTRA_Tip_tip, 0) AS MYNTRA_Tip_tip,
    COALESCE(d2.MYNTRA_Pro_hd, 0) AS MYNTRA_Pro_hd,
    COALESCE(d2.MYNTRA_Face_base, 0) AS MYNTRA_Face_base,
    COALESCE(d2.MYNTRA_Makeup, 0) AS MYNTRA_Makeup,
    COALESCE(d2.MYNTRA_Glam, 0) AS MYNTRA_Glam,

      COALESCE(
        d2.MYNTRA_blush
      + d2.MYNTRA_Body_mist
      + d2.MYNTRA_Bollywood
      + d2.MYNTRA_Brushes
      + d2.MYNTRA_Color_fix
      + d2.MYNTRA_Combo
      + d2.MYNTRA_Combos
      + d2.MYNTRA_Creme
      + d2.MYNTRA_Everstay
      + d2.MYNTRA_Everyday_face_bright
      + d2.MYNTRA_Eye_stick
      + d2.MYNTRA_Eyebrow
      + d2.MYNTRA_Eyelashes
      + d2.MYNTRA_Eyeshadow
      + d2.MYNTRA_Fab_5
      + d2.MYNTRA_Fab_bullet
      + d2.MYNTRA_Face_cream
      + d2.MYNTRA_Face_gloss
      + d2.MYNTRA_Face_mist
      + d2.MYNTRA_Fearless
      + d2.MYNTRA_Glitterish
      + d2.MYNTRA_H2O_Hydrating
      + d2.MYNTRA_Highlighter_cream
      + d2.MYNTRA_Lip_Drip
      + d2.MYNTRA_Lip_Gloss
      + d2.MYNTRA_Lip_liner
      + d2.MYNTRA_Lipstick
      + d2.MYNTRA_Liquid_Lipstick
      + d2.MYNTRA_Look_Makeup
      + d2.MYNTRA_Mask
      + d2.MYNTRA_Matcha
      + d2.MYNTRA_Tinted_moisturiser
      + d2.MYNTRA_PALMONAS
      + d2.MYNTRA_Pink_therapy
      + d2.MYNTRA_Prime_matte
      + d2.MYNTRA_Primer
      + d2.MYNTRA_Pro
      + d2.MYNTRA_See_me_shine
      + d2.MYNTRA_Serum
      + d2.MYNTRA_Shine_forever
      + d2.MYNTRA_Shiner
      + d2.MYNTRA_Sindoor
      + d2.MYNTRA_Stay_forever
      + d2.MYNTRA_Stay_with_me
      + d2.MYNTRA_Sucker
      + d2.MYNTRA_Toner
      + d2.MYNTRA_Tools_and_accessories
      + d2.MYNTRA_You_are_blushing
      + d2.MYNTRA_You_are_glowing
      + d2.MYNTRA_others_unmapped
  , 0) AS MYNTRA_other,

  

    COALESCE(d2.NYKAA_Fragrances, 0) AS NYKAA_Fragrances,
    COALESCE(d2.NYKAA_Midnight, 0) AS NYKAA_Midnight,
    COALESCE(d2.NYKAA_Cover_up, 0) AS NYKAA_Cover_up,
    COALESCE(d2.NYKAA_princess, 0) AS NYKAA_princess,
    COALESCE(d2.NYKAA_Sunscreen, 0) AS NYKAA_Sunscreen,
    COALESCE(d2.NYKAA_Nail_paint, 0) AS NYKAA_Nail_paint,
    COALESCE(d2.NYKAA_Matte_lipstick, 0) AS NYKAA_Matte_lipstick,
    COALESCE(d2.NYKAA_Kajal, 0) AS NYKAA_Kajal,
    COALESCE(d2.NYKAA_Everyday, 0) AS NYKAA_Everyday,
    COALESCE(d2.NYKAA_Frizz_free, 0) AS NYKAA_Frizz_free,
    COALESCE(d2.NYKAA_Lumi_glow, 0) AS NYKAA_Lumi_glow,
    COALESCE(d2.NYKAA_Madness, 0) AS NYKAA_Madness,
    COALESCE(d2.NYKAA_Matte_liquid, 0) AS NYKAA_Matte_liquid,
    COALESCE(d2.NYKAA_Bollywood_filter, 0) AS NYKAA_Bollywood_filter,
    COALESCE(d2.NYKAA_Eyeliner, 0) AS NYKAA_Eyeliner,
    COALESCE(d2.NYKAA_Mascara, 0) AS NYKAA_Mascara,
    COALESCE(d2.NYKAA_Tip_tip, 0) AS NYKAA_Tip_tip,
    COALESCE(d2.NYKAA_Pro_hd, 0) AS NYKAA_Pro_hd,
    COALESCE(d2.NYKAA_Face_base, 0) AS NYKAA_Face_base,
    COALESCE(d2.NYKAA_Makeup, 0) AS NYKAA_Makeup,
    COALESCE(d2.NYKAA_Glam, 0) AS NYKAA_Glam,

      COALESCE(
        d2.NYKAA_blush
      + d2.NYKAA_Body_mist
      + d2.NYKAA_Bollywood
      + d2.NYKAA_Brushes
      + d2.NYKAA_Color_fix
      + d2.NYKAA_Combo
      + d2.NYKAA_Combos
      + d2.NYKAA_Creme
      + d2.NYKAA_Everstay
      + d2.NYKAA_Everyday_face_bright
      + d2.NYKAA_Eye_stick
      + d2.NYKAA_Eyebrow
      + d2.NYKAA_Eyelashes
      + d2.NYKAA_Eyeshadow
      + d2.NYKAA_Fab_5
      + d2.NYKAA_Fab_bullet
      + d2.NYKAA_Face_cream
      + d2.NYKAA_Face_gloss
      + d2.NYKAA_Face_mist
      + d2.NYKAA_Fearless
      + d2.NYKAA_Glitterish
      + d2.NYKAA_H2O_Hydrating
      + d2.NYKAA_Highlighter_cream
      + d2.NYKAA_Lip_Drip
      + d2.NYKAA_Lip_Gloss
      + d2.NYKAA_Lip_liner
      + d2.NYKAA_Lipstick
      + d2.NYKAA_Liquid_Lipstick
      + d2.NYKAA_Look_Makeup
      + d2.NYKAA_Mask
      + d2.NYKAA_Matcha
      + d2.NYKAA_Tinted_moisturiser
      + d2.NYKAA_PALMONAS
      + d2.NYKAA_Pink_therapy
      + d2.NYKAA_Prime_matte
      + d2.NYKAA_Primer
      + d2.NYKAA_Pro
      + d2.NYKAA_See_me_shine
      + d2.NYKAA_Serum
      + d2.NYKAA_Shine_forever
      + d2.NYKAA_Shiner
      + d2.NYKAA_Sindoor
      + d2.NYKAA_Stay_forever
      + d2.NYKAA_Stay_with_me
      + d2.NYKAA_Sucker
      + d2.NYKAA_Toner
      + d2.NYKAA_Tools_and_accessories
      + d2.NYKAA_You_are_blushing
      + d2.NYKAA_You_are_glowing
      + d2.NYKAA_others_unmapped
  , 0) AS NYKAA_other,

  

    COALESCE(d2.OTHER_B2C_Fragrances, 0) AS OTHER_B2C_Fragrances,
    COALESCE(d2.OTHER_B2C_Midnight, 0) AS OTHER_B2C_Midnight,
    COALESCE(d2.OTHER_B2C_Cover_up, 0) AS OTHER_B2C_Cover_up,
    COALESCE(d2.OTHER_B2C_princess, 0) AS OTHER_B2C_princess,
    COALESCE(d2.OTHER_B2C_Sunscreen, 0) AS OTHER_B2C_Sunscreen,
    COALESCE(d2.OTHER_B2C_Nail_paint, 0) AS OTHER_B2C_Nail_paint,
    COALESCE(d2.OTHER_B2C_Matte_lipstick, 0) AS OTHER_B2C_Matte_lipstick,
    COALESCE(d2.OTHER_B2C_Kajal, 0) AS OTHER_B2C_Kajal,
    COALESCE(d2.OTHER_B2C_Everyday, 0) AS OTHER_B2C_Everyday,
    COALESCE(d2.OTHER_B2C_Frizz_free, 0) AS OTHER_B2C_Frizz_free,
    COALESCE(d2.OTHER_B2C_Lumi_glow, 0) AS OTHER_B2C_Lumi_glow,
    COALESCE(d2.OTHER_B2C_Madness, 0) AS OTHER_B2C_Madness,
    COALESCE(d2.OTHER_B2C_Matte_liquid, 0) AS OTHER_B2C_Matte_liquid,
    COALESCE(d2.OTHER_B2C_Bollywood_filter, 0) AS OTHER_B2C_Bollywood_filter,
    COALESCE(d2.OTHER_B2C_Eyeliner, 0) AS OTHER_B2C_Eyeliner,
    COALESCE(d2.OTHER_B2C_Mascara, 0) AS OTHER_B2C_Mascara,
    COALESCE(d2.OTHER_B2C_Tip_tip, 0) AS OTHER_B2C_Tip_tip,
    COALESCE(d2.OTHER_B2C_Pro_hd, 0) AS OTHER_B2C_Pro_hd,
    COALESCE(d2.OTHER_B2C_Face_base, 0) AS OTHER_B2C_Face_base,
    COALESCE(d2.OTHER_B2C_Makeup, 0) AS OTHER_B2C_Makeup,
    COALESCE(d2.OTHER_B2C_Glam, 0) AS OTHER_B2C_Glam,

      COALESCE(
        d2.OTHER_B2C_blush
      + d2.OTHER_B2C_Body_mist
      + d2.OTHER_B2C_Bollywood
      + d2.OTHER_B2C_Brushes
      + d2.OTHER_B2C_Color_fix
      + d2.OTHER_B2C_Combo
      + d2.OTHER_B2C_Combos
      + d2.OTHER_B2C_Creme
      + d2.OTHER_B2C_Everstay
      + d2.OTHER_B2C_Everyday_face_bright
      + d2.OTHER_B2C_Eye_stick
      + d2.OTHER_B2C_Eyebrow
      + d2.OTHER_B2C_Eyelashes
      + d2.OTHER_B2C_Eyeshadow
      + d2.OTHER_B2C_Fab_5
      + d2.OTHER_B2C_Fab_bullet
      + d2.OTHER_B2C_Face_cream
      + d2.OTHER_B2C_Face_gloss
      + d2.OTHER_B2C_Face_mist
      + d2.OTHER_B2C_Fearless
      + d2.OTHER_B2C_Glitterish
      + d2.OTHER_B2C_H2O_Hydrating
      + d2.OTHER_B2C_Highlighter_cream
      + d2.OTHER_B2C_Lip_Drip
      + d2.OTHER_B2C_Lip_Gloss
      + d2.OTHER_B2C_Lip_liner
      + d2.OTHER_B2C_Lipstick
      + d2.OTHER_B2C_Liquid_Lipstick
      + d2.OTHER_B2C_Look_Makeup
      + d2.OTHER_B2C_Mask
      + d2.OTHER_B2C_Matcha
      + d2.OTHER_B2C_Tinted_moisturiser
      + d2.OTHER_B2C_PALMONAS
      + d2.OTHER_B2C_Pink_therapy
      + d2.OTHER_B2C_Prime_matte
      + d2.OTHER_B2C_Primer
      + d2.OTHER_B2C_Pro
      + d2.OTHER_B2C_See_me_shine
      + d2.OTHER_B2C_Serum
      + d2.OTHER_B2C_Shine_forever
      + d2.OTHER_B2C_Shiner
      + d2.OTHER_B2C_Sindoor
      + d2.OTHER_B2C_Stay_forever
      + d2.OTHER_B2C_Stay_with_me
      + d2.OTHER_B2C_Sucker
      + d2.OTHER_B2C_Toner
      + d2.OTHER_B2C_Tools_and_accessories
      + d2.OTHER_B2C_You_are_blushing
      + d2.OTHER_B2C_You_are_glowing
      + d2.OTHER_B2C_others_unmapped
  , 0) AS OTHER_B2C_other,

  

    COALESCE(d2.PURPLLE_Fragrances, 0) AS PURPLLE_Fragrances,
    COALESCE(d2.PURPLLE_Midnight, 0) AS PURPLLE_Midnight,
    COALESCE(d2.PURPLLE_Cover_up, 0) AS PURPLLE_Cover_up,
    COALESCE(d2.PURPLLE_princess, 0) AS PURPLLE_princess,
    COALESCE(d2.PURPLLE_Sunscreen, 0) AS PURPLLE_Sunscreen,
    COALESCE(d2.PURPLLE_Nail_paint, 0) AS PURPLLE_Nail_paint,
    COALESCE(d2.PURPLLE_Matte_lipstick, 0) AS PURPLLE_Matte_lipstick,
    COALESCE(d2.PURPLLE_Kajal, 0) AS PURPLLE_Kajal,
    COALESCE(d2.PURPLLE_Everyday, 0) AS PURPLLE_Everyday,
    COALESCE(d2.PURPLLE_Frizz_free, 0) AS PURPLLE_Frizz_free,
    COALESCE(d2.PURPLLE_Lumi_glow, 0) AS PURPLLE_Lumi_glow,
    COALESCE(d2.PURPLLE_Madness, 0) AS PURPLLE_Madness,
    COALESCE(d2.PURPLLE_Matte_liquid, 0) AS PURPLLE_Matte_liquid,
    COALESCE(d2.PURPLLE_Bollywood_filter, 0) AS PURPLLE_Bollywood_filter,
    COALESCE(d2.PURPLLE_Eyeliner, 0) AS PURPLLE_Eyeliner,
    COALESCE(d2.PURPLLE_Mascara, 0) AS PURPLLE_Mascara,
    COALESCE(d2.PURPLLE_Tip_tip, 0) AS PURPLLE_Tip_tip,
    COALESCE(d2.PURPLLE_Pro_hd, 0) AS PURPLLE_Pro_hd,
    COALESCE(d2.PURPLLE_Face_base, 0) AS PURPLLE_Face_base,
    COALESCE(d2.PURPLLE_Makeup, 0) AS PURPLLE_Makeup,
    COALESCE(d2.PURPLLE_Glam, 0) AS PURPLLE_Glam,

      COALESCE(
        d2.PURPLLE_blush
      + d2.PURPLLE_Body_mist
      + d2.PURPLLE_Bollywood
      + d2.PURPLLE_Brushes
      + d2.PURPLLE_Color_fix
      + d2.PURPLLE_Combo
      + d2.PURPLLE_Combos
      + d2.PURPLLE_Creme
      + d2.PURPLLE_Everstay
      + d2.PURPLLE_Everyday_face_bright
      + d2.PURPLLE_Eye_stick
      + d2.PURPLLE_Eyebrow
      + d2.PURPLLE_Eyelashes
      + d2.PURPLLE_Eyeshadow
      + d2.PURPLLE_Fab_5
      + d2.PURPLLE_Fab_bullet
      + d2.PURPLLE_Face_cream
      + d2.PURPLLE_Face_gloss
      + d2.PURPLLE_Face_mist
      + d2.PURPLLE_Fearless
      + d2.PURPLLE_Glitterish
      + d2.PURPLLE_H2O_Hydrating
      + d2.PURPLLE_Highlighter_cream
      + d2.PURPLLE_Lip_Drip
      + d2.PURPLLE_Lip_Gloss
      + d2.PURPLLE_Lip_liner
      + d2.PURPLLE_Lipstick
      + d2.PURPLLE_Liquid_Lipstick
      + d2.PURPLLE_Look_Makeup
      + d2.PURPLLE_Mask
      + d2.PURPLLE_Matcha
      + d2.PURPLLE_Tinted_moisturiser
      + d2.PURPLLE_PALMONAS
      + d2.PURPLLE_Pink_therapy
      + d2.PURPLLE_Prime_matte
      + d2.PURPLLE_Primer
      + d2.PURPLLE_Pro
      + d2.PURPLLE_See_me_shine
      + d2.PURPLLE_Serum
      + d2.PURPLLE_Shine_forever
      + d2.PURPLLE_Shiner
      + d2.PURPLLE_Sindoor
      + d2.PURPLLE_Stay_forever
      + d2.PURPLLE_Stay_with_me
      + d2.PURPLLE_Sucker
      + d2.PURPLLE_Toner
      + d2.PURPLLE_Tools_and_accessories
      + d2.PURPLLE_You_are_blushing
      + d2.PURPLLE_You_are_glowing
      + d2.PURPLLE_others_unmapped
  , 0) AS PURPLLE_other,

  

    COALESCE(d2.RELIANCE_Fragrances, 0) AS RELIANCE_Fragrances,
    COALESCE(d2.RELIANCE_Midnight, 0) AS RELIANCE_Midnight,
    COALESCE(d2.RELIANCE_Cover_up, 0) AS RELIANCE_Cover_up,
    COALESCE(d2.RELIANCE_princess, 0) AS RELIANCE_princess,
    COALESCE(d2.RELIANCE_Sunscreen, 0) AS RELIANCE_Sunscreen,
    COALESCE(d2.RELIANCE_Nail_paint, 0) AS RELIANCE_Nail_paint,
    COALESCE(d2.RELIANCE_Matte_lipstick, 0) AS RELIANCE_Matte_lipstick,
    COALESCE(d2.RELIANCE_Kajal, 0) AS RELIANCE_Kajal,
    COALESCE(d2.RELIANCE_Everyday, 0) AS RELIANCE_Everyday,
    COALESCE(d2.RELIANCE_Frizz_free, 0) AS RELIANCE_Frizz_free,
    COALESCE(d2.RELIANCE_Lumi_glow, 0) AS RELIANCE_Lumi_glow,
    COALESCE(d2.RELIANCE_Madness, 0) AS RELIANCE_Madness,
    COALESCE(d2.RELIANCE_Matte_liquid, 0) AS RELIANCE_Matte_liquid,
    COALESCE(d2.RELIANCE_Bollywood_filter, 0) AS RELIANCE_Bollywood_filter,
    COALESCE(d2.RELIANCE_Eyeliner, 0) AS RELIANCE_Eyeliner,
    COALESCE(d2.RELIANCE_Mascara, 0) AS RELIANCE_Mascara,
    COALESCE(d2.RELIANCE_Tip_tip, 0) AS RELIANCE_Tip_tip,
    COALESCE(d2.RELIANCE_Pro_hd, 0) AS RELIANCE_Pro_hd,
    COALESCE(d2.RELIANCE_Face_base, 0) AS RELIANCE_Face_base,
    COALESCE(d2.RELIANCE_Makeup, 0) AS RELIANCE_Makeup,
    COALESCE(d2.RELIANCE_Glam, 0) AS RELIANCE_Glam,

      COALESCE(
        d2.RELIANCE_blush
      + d2.RELIANCE_Body_mist
      + d2.RELIANCE_Bollywood
      + d2.RELIANCE_Brushes
      + d2.RELIANCE_Color_fix
      + d2.RELIANCE_Combo
      + d2.RELIANCE_Combos
      + d2.RELIANCE_Creme
      + d2.RELIANCE_Everstay
      + d2.RELIANCE_Everyday_face_bright
      + d2.RELIANCE_Eye_stick
      + d2.RELIANCE_Eyebrow
      + d2.RELIANCE_Eyelashes
      + d2.RELIANCE_Eyeshadow
      + d2.RELIANCE_Fab_5
      + d2.RELIANCE_Fab_bullet
      + d2.RELIANCE_Face_cream
      + d2.RELIANCE_Face_gloss
      + d2.RELIANCE_Face_mist
      + d2.RELIANCE_Fearless
      + d2.RELIANCE_Glitterish
      + d2.RELIANCE_H2O_Hydrating
      + d2.RELIANCE_Highlighter_cream
      + d2.RELIANCE_Lip_Drip
      + d2.RELIANCE_Lip_Gloss
      + d2.RELIANCE_Lip_liner
      + d2.RELIANCE_Lipstick
      + d2.RELIANCE_Liquid_Lipstick
      + d2.RELIANCE_Look_Makeup
      + d2.RELIANCE_Mask
      + d2.RELIANCE_Matcha
      + d2.RELIANCE_Tinted_moisturiser
      + d2.RELIANCE_PALMONAS
      + d2.RELIANCE_Pink_therapy
      + d2.RELIANCE_Prime_matte
      + d2.RELIANCE_Primer
      + d2.RELIANCE_Pro
      + d2.RELIANCE_See_me_shine
      + d2.RELIANCE_Serum
      + d2.RELIANCE_Shine_forever
      + d2.RELIANCE_Shiner
      + d2.RELIANCE_Sindoor
      + d2.RELIANCE_Stay_forever
      + d2.RELIANCE_Stay_with_me
      + d2.RELIANCE_Sucker
      + d2.RELIANCE_Toner
      + d2.RELIANCE_Tools_and_accessories
      + d2.RELIANCE_You_are_blushing
      + d2.RELIANCE_You_are_glowing
      + d2.RELIANCE_others_unmapped
  , 0) AS RELIANCE_other,

  

    COALESCE(d2.SWIGGY_Fragrances, 0) AS SWIGGY_Fragrances,
    COALESCE(d2.SWIGGY_Midnight, 0) AS SWIGGY_Midnight,
    COALESCE(d2.SWIGGY_Cover_up, 0) AS SWIGGY_Cover_up,
    COALESCE(d2.SWIGGY_princess, 0) AS SWIGGY_princess,
    COALESCE(d2.SWIGGY_Sunscreen, 0) AS SWIGGY_Sunscreen,
    COALESCE(d2.SWIGGY_Nail_paint, 0) AS SWIGGY_Nail_paint,
    COALESCE(d2.SWIGGY_Matte_lipstick, 0) AS SWIGGY_Matte_lipstick,
    COALESCE(d2.SWIGGY_Kajal, 0) AS SWIGGY_Kajal,
    COALESCE(d2.SWIGGY_Everyday, 0) AS SWIGGY_Everyday,
    COALESCE(d2.SWIGGY_Frizz_free, 0) AS SWIGGY_Frizz_free,
    COALESCE(d2.SWIGGY_Lumi_glow, 0) AS SWIGGY_Lumi_glow,
    COALESCE(d2.SWIGGY_Madness, 0) AS SWIGGY_Madness,
    COALESCE(d2.SWIGGY_Matte_liquid, 0) AS SWIGGY_Matte_liquid,
    COALESCE(d2.SWIGGY_Bollywood_filter, 0) AS SWIGGY_Bollywood_filter,
    COALESCE(d2.SWIGGY_Eyeliner, 0) AS SWIGGY_Eyeliner,
    COALESCE(d2.SWIGGY_Mascara, 0) AS SWIGGY_Mascara,
    COALESCE(d2.SWIGGY_Tip_tip, 0) AS SWIGGY_Tip_tip,
    COALESCE(d2.SWIGGY_Pro_hd, 0) AS SWIGGY_Pro_hd,
    COALESCE(d2.SWIGGY_Face_base, 0) AS SWIGGY_Face_base,
    COALESCE(d2.SWIGGY_Makeup, 0) AS SWIGGY_Makeup,
    COALESCE(d2.SWIGGY_Glam, 0) AS SWIGGY_Glam,

      COALESCE(
        d2.SWIGGY_blush
      + d2.SWIGGY_Body_mist
      + d2.SWIGGY_Bollywood
      + d2.SWIGGY_Brushes
      + d2.SWIGGY_Color_fix
      + d2.SWIGGY_Combo
      + d2.SWIGGY_Combos
      + d2.SWIGGY_Creme
      + d2.SWIGGY_Everstay
      + d2.SWIGGY_Everyday_face_bright
      + d2.SWIGGY_Eye_stick
      + d2.SWIGGY_Eyebrow
      + d2.SWIGGY_Eyelashes
      + d2.SWIGGY_Eyeshadow
      + d2.SWIGGY_Fab_5
      + d2.SWIGGY_Fab_bullet
      + d2.SWIGGY_Face_cream
      + d2.SWIGGY_Face_gloss
      + d2.SWIGGY_Face_mist
      + d2.SWIGGY_Fearless
      + d2.SWIGGY_Glitterish
      + d2.SWIGGY_H2O_Hydrating
      + d2.SWIGGY_Highlighter_cream
      + d2.SWIGGY_Lip_Drip
      + d2.SWIGGY_Lip_Gloss
      + d2.SWIGGY_Lip_liner
      + d2.SWIGGY_Lipstick
      + d2.SWIGGY_Liquid_Lipstick
      + d2.SWIGGY_Look_Makeup
      + d2.SWIGGY_Mask
      + d2.SWIGGY_Matcha
      + d2.SWIGGY_Tinted_moisturiser
      + d2.SWIGGY_PALMONAS
      + d2.SWIGGY_Pink_therapy
      + d2.SWIGGY_Prime_matte
      + d2.SWIGGY_Primer
      + d2.SWIGGY_Pro
      + d2.SWIGGY_See_me_shine
      + d2.SWIGGY_Serum
      + d2.SWIGGY_Shine_forever
      + d2.SWIGGY_Shiner
      + d2.SWIGGY_Sindoor
      + d2.SWIGGY_Stay_forever
      + d2.SWIGGY_Stay_with_me
      + d2.SWIGGY_Sucker
      + d2.SWIGGY_Toner
      + d2.SWIGGY_Tools_and_accessories
      + d2.SWIGGY_You_are_blushing
      + d2.SWIGGY_You_are_glowing
      + d2.SWIGGY_others_unmapped
  , 0) AS SWIGGY_other,

  

    COALESCE(d2.WEBSITE_Fragrances, 0) AS WEBSITE_Fragrances,
    COALESCE(d2.WEBSITE_Midnight, 0) AS WEBSITE_Midnight,
    COALESCE(d2.WEBSITE_Cover_up, 0) AS WEBSITE_Cover_up,
    COALESCE(d2.WEBSITE_princess, 0) AS WEBSITE_princess,
    COALESCE(d2.WEBSITE_Sunscreen, 0) AS WEBSITE_Sunscreen,
    COALESCE(d2.WEBSITE_Nail_paint, 0) AS WEBSITE_Nail_paint,
    COALESCE(d2.WEBSITE_Matte_lipstick, 0) AS WEBSITE_Matte_lipstick,
    COALESCE(d2.WEBSITE_Kajal, 0) AS WEBSITE_Kajal,
    COALESCE(d2.WEBSITE_Everyday, 0) AS WEBSITE_Everyday,
    COALESCE(d2.WEBSITE_Frizz_free, 0) AS WEBSITE_Frizz_free,
    COALESCE(d2.WEBSITE_Lumi_glow, 0) AS WEBSITE_Lumi_glow,
    COALESCE(d2.WEBSITE_Madness, 0) AS WEBSITE_Madness,
    COALESCE(d2.WEBSITE_Matte_liquid, 0) AS WEBSITE_Matte_liquid,
    COALESCE(d2.WEBSITE_Bollywood_filter, 0) AS WEBSITE_Bollywood_filter,
    COALESCE(d2.WEBSITE_Eyeliner, 0) AS WEBSITE_Eyeliner,
    COALESCE(d2.WEBSITE_Mascara, 0) AS WEBSITE_Mascara,
    COALESCE(d2.WEBSITE_Tip_tip, 0) AS WEBSITE_Tip_tip,
    COALESCE(d2.WEBSITE_Pro_hd, 0) AS WEBSITE_Pro_hd,
    COALESCE(d2.WEBSITE_Face_base, 0) AS WEBSITE_Face_base,
    COALESCE(d2.WEBSITE_Makeup, 0) AS WEBSITE_Makeup,
    COALESCE(d2.WEBSITE_Glam, 0) AS WEBSITE_Glam,

      COALESCE(
        d2.WEBSITE_blush
      + d2.WEBSITE_Body_mist
      + d2.WEBSITE_Bollywood
      + d2.WEBSITE_Brushes
      + d2.WEBSITE_Color_fix
      + d2.WEBSITE_Combo
      + d2.WEBSITE_Combos
      + d2.WEBSITE_Creme
      + d2.WEBSITE_Everstay
      + d2.WEBSITE_Everyday_face_bright
      + d2.WEBSITE_Eye_stick
      + d2.WEBSITE_Eyebrow
      + d2.WEBSITE_Eyelashes
      + d2.WEBSITE_Eyeshadow
      + d2.WEBSITE_Fab_5
      + d2.WEBSITE_Fab_bullet
      + d2.WEBSITE_Face_cream
      + d2.WEBSITE_Face_gloss
      + d2.WEBSITE_Face_mist
      + d2.WEBSITE_Fearless
      + d2.WEBSITE_Glitterish
      + d2.WEBSITE_H2O_Hydrating
      + d2.WEBSITE_Highlighter_cream
      + d2.WEBSITE_Lip_Drip
      + d2.WEBSITE_Lip_Gloss
      + d2.WEBSITE_Lip_liner
      + d2.WEBSITE_Lipstick
      + d2.WEBSITE_Liquid_Lipstick
      + d2.WEBSITE_Look_Makeup
      + d2.WEBSITE_Mask
      + d2.WEBSITE_Matcha
      + d2.WEBSITE_Tinted_moisturiser
      + d2.WEBSITE_PALMONAS
      + d2.WEBSITE_Pink_therapy
      + d2.WEBSITE_Prime_matte
      + d2.WEBSITE_Primer
      + d2.WEBSITE_Pro
      + d2.WEBSITE_See_me_shine
      + d2.WEBSITE_Serum
      + d2.WEBSITE_Shine_forever
      + d2.WEBSITE_Shiner
      + d2.WEBSITE_Sindoor
      + d2.WEBSITE_Stay_forever
      + d2.WEBSITE_Stay_with_me
      + d2.WEBSITE_Sucker
      + d2.WEBSITE_Toner
      + d2.WEBSITE_Tools_and_accessories
      + d2.WEBSITE_You_are_blushing
      + d2.WEBSITE_You_are_glowing
      + d2.WEBSITE_others_unmapped
  , 0) AS WEBSITE_other,

  

    COALESCE(d2.ZEPTO_Fragrances, 0) AS ZEPTO_Fragrances,
    COALESCE(d2.ZEPTO_Midnight, 0) AS ZEPTO_Midnight,
    COALESCE(d2.ZEPTO_Cover_up, 0) AS ZEPTO_Cover_up,
    COALESCE(d2.ZEPTO_princess, 0) AS ZEPTO_princess,
    COALESCE(d2.ZEPTO_Sunscreen, 0) AS ZEPTO_Sunscreen,
    COALESCE(d2.ZEPTO_Nail_paint, 0) AS ZEPTO_Nail_paint,
    COALESCE(d2.ZEPTO_Matte_lipstick, 0) AS ZEPTO_Matte_lipstick,
    COALESCE(d2.ZEPTO_Kajal, 0) AS ZEPTO_Kajal,
    COALESCE(d2.ZEPTO_Everyday, 0) AS ZEPTO_Everyday,
    COALESCE(d2.ZEPTO_Frizz_free, 0) AS ZEPTO_Frizz_free,
    COALESCE(d2.ZEPTO_Lumi_glow, 0) AS ZEPTO_Lumi_glow,
    COALESCE(d2.ZEPTO_Madness, 0) AS ZEPTO_Madness,
    COALESCE(d2.ZEPTO_Matte_liquid, 0) AS ZEPTO_Matte_liquid,
    COALESCE(d2.ZEPTO_Bollywood_filter, 0) AS ZEPTO_Bollywood_filter,
    COALESCE(d2.ZEPTO_Eyeliner, 0) AS ZEPTO_Eyeliner,
    COALESCE(d2.ZEPTO_Mascara, 0) AS ZEPTO_Mascara,
    COALESCE(d2.ZEPTO_Tip_tip, 0) AS ZEPTO_Tip_tip,
    COALESCE(d2.ZEPTO_Pro_hd, 0) AS ZEPTO_Pro_hd,
    COALESCE(d2.ZEPTO_Face_base, 0) AS ZEPTO_Face_base,
    COALESCE(d2.ZEPTO_Makeup, 0) AS ZEPTO_Makeup,
    COALESCE(d2.ZEPTO_Glam, 0) AS ZEPTO_Glam,

      COALESCE(
        d2.ZEPTO_blush
      + d2.ZEPTO_Body_mist
      + d2.ZEPTO_Bollywood
      + d2.ZEPTO_Brushes
      + d2.ZEPTO_Color_fix
      + d2.ZEPTO_Combo
      + d2.ZEPTO_Combos
      + d2.ZEPTO_Creme
      + d2.ZEPTO_Everstay
      + d2.ZEPTO_Everyday_face_bright
      + d2.ZEPTO_Eye_stick
      + d2.ZEPTO_Eyebrow
      + d2.ZEPTO_Eyelashes
      + d2.ZEPTO_Eyeshadow
      + d2.ZEPTO_Fab_5
      + d2.ZEPTO_Fab_bullet
      + d2.ZEPTO_Face_cream
      + d2.ZEPTO_Face_gloss
      + d2.ZEPTO_Face_mist
      + d2.ZEPTO_Fearless
      + d2.ZEPTO_Glitterish
      + d2.ZEPTO_H2O_Hydrating
      + d2.ZEPTO_Highlighter_cream
      + d2.ZEPTO_Lip_Drip
      + d2.ZEPTO_Lip_Gloss
      + d2.ZEPTO_Lip_liner
      + d2.ZEPTO_Lipstick
      + d2.ZEPTO_Liquid_Lipstick
      + d2.ZEPTO_Look_Makeup
      + d2.ZEPTO_Mask
      + d2.ZEPTO_Matcha
      + d2.ZEPTO_Tinted_moisturiser
      + d2.ZEPTO_PALMONAS
      + d2.ZEPTO_Pink_therapy
      + d2.ZEPTO_Prime_matte
      + d2.ZEPTO_Primer
      + d2.ZEPTO_Pro
      + d2.ZEPTO_See_me_shine
      + d2.ZEPTO_Serum
      + d2.ZEPTO_Shine_forever
      + d2.ZEPTO_Shiner
      + d2.ZEPTO_Sindoor
      + d2.ZEPTO_Stay_forever
      + d2.ZEPTO_Stay_with_me
      + d2.ZEPTO_Sucker
      + d2.ZEPTO_Toner
      + d2.ZEPTO_Tools_and_accessories
      + d2.ZEPTO_You_are_blushing
      + d2.ZEPTO_You_are_glowing
      + d2.ZEPTO_others_unmapped
  , 0) AS ZEPTO_other

  FROM step13 d1
  FULL OUTER JOIN DS_ALL_MP d2
    ON d1.date = d2."Date" AND d1.region = d2."Geo"
),

step15 as (
  select
    COALESCE(d1.date, d2."Date") AS date,
    d1.region,
    d1.Meta_princess,
    d1.Meta_Body_mist,
    d1.Meta_Bollywood_filter,
    d1.Meta_Bollywood,
    d1.Meta_Brush,
    d1.Meta_Color_fix,
    d1.Meta_Combo,
    d1.Meta_Combos,
    d1.Meta_Cover_up,
    d1.Meta_Creme,
    d1.Meta_Everstay,
    d1.Meta_Everyday,
    d1.Meta_Everyday_face_bright,
    d1.Meta_Eyeliner,
    d1.Meta_Fab5,
    d1.Meta_Face_gloss,
    d1.Meta_Fearless,
    d1.Meta_fragrances,
    d1.Meta_Frizz_free,
    d1.Meta_Glam,
    d1.Meta_Glitterish,
    d1.Meta_H2O,
    d1.Meta_Kajal,
    d1.Meta_Lip_drip,
    d1.Meta_Lip_liner,
    d1.Meta_Lumi_glow,
    d1.Meta_Madness,
    d1.Meta_Makeup,
    d1.Meta_Mascara,
    d1.Meta_Matte_lipstick,
    d1.Meta_Midnight,
    d1.Meta_Palmonas,
    d1.Meta_Pink_therapy,
    d1.Meta_Prime_matte,
    d1.Meta_Pro_hd,
    d1.Meta_See_me_shine,
    d1.Meta_Serum,
    d1.Meta_Shine_forever,
    d1.Meta_Liquid_sindoor,
    d1.Meta_Stay_forever,
    d1.Meta_Stay_with_me,
    d1.Meta_Sucker,
    d1.Meta_Sunscreen,
    d1.Meta_Tip_tip,
    d1.Meta_Toner,
    d1.Meta_You_are_blushing,
    d1.Meta_You_are_glowing,
    d1.Meta_others_unmapped,
    d1.Meta_all,
    d1.Google_Demand_gen,
    d1.Google_DISPLAY,
    d1.Google_UAC,
    d1.Google_Perf_Max,
    d1.Google_Search,
    d1.Google_SHOPPING,
    d1.Google_Video,
    d1.Google_others,
    d1.Google_search_brand,
    d1.Google_search_non_brand,
    d1.Google_dg_video,
    d1.Google_dg_non_video,
    d1.Google_all,
    d1.D2C_Y_princess_Princess,
    d1.d2c_cosmetisc_Fragrances,
    d1.d2c_cosmetisc_Midnight,
    d1.d2c_cosmetisc_Cover_up,
    d1.d2c_cosmetisc_princess,
    d1.d2c_cosmetisc_Sunscreen,
    d1.d2c_cosmetisc_Nail_paint,
    d1.d2c_cosmetisc_Matte_lipstick,
    d1.d2c_cosmetisc_Kajal,
    d1.d2c_cosmetisc_Everyday,
    d1.d2c_cosmetisc_Frizz_free,
    d1.d2c_cosmetisc_Lumi_glow,
    d1.d2c_cosmetisc_Madness,
    d1.d2c_cosmetisc_Matte_liquid,
    d1.d2c_cosmetisc_Bollywood_filter,
    d1.d2c_cosmetisc_Eyeliner,
    d1.d2c_cosmetisc_Mascara,
    d1.d2c_cosmetisc_Tip_tip,
    d1.d2c_cosmetisc_Pro_hd,
    d1.d2c_cosmetisc_Face_base,
    d1.d2c_cosmetisc_Makeup,
    d1.d2c_cosmetisc_Glam,
    d1.d2c_cosmetisc_other,
    COALESCE(
      d1.d2c_cosmetisc_Fragrances
    + d1.d2c_cosmetisc_Midnight
    + d1.d2c_cosmetisc_Cover_up
    + d1.d2c_cosmetisc_princess
    + d1.d2c_cosmetisc_Sunscreen
    + d1.d2c_cosmetisc_Nail_paint
    + d1.d2c_cosmetisc_Matte_lipstick
    + d1.d2c_cosmetisc_Kajal
    + d1.d2c_cosmetisc_Everyday
    + d1.d2c_cosmetisc_Frizz_free
    + d1.d2c_cosmetisc_Lumi_glow
    + d1.d2c_cosmetisc_Madness
    + d1.d2c_cosmetisc_Matte_liquid
    + d1.d2c_cosmetisc_Bollywood_filter
    + d1.d2c_cosmetisc_Eyeliner
    + d1.d2c_cosmetisc_Mascara
    + d1.d2c_cosmetisc_Tip_tip
    + d1.d2c_cosmetisc_Pro_hd
    + d1.d2c_cosmetisc_Face_base
    + d1.d2c_cosmetisc_Makeup
    + d1.d2c_cosmetisc_Glam
    + d1.d2c_cosmetisc_other
, 0) AS d2c_cosmetisc_all,

    
    d1.discount_Fragrances,
    d1.discount_Midnight,
    d1.discount_Cover_up,
    d1.discount_princess,
    d1.discount_Sunscreen,
    d1.discount_Nail_paint,
    d1.discount_Matte_lipstick,
    d1.discount_Kajal,
    d1.discount_Everyday,
    d1.discount_Frizz_free,
    d1.discount_Lumi_glow,
    d1.discount_Madness,
    d1.discount_Matte_liquid,
    d1.discount_Bollywood_filter,
    d1.discount_Eyeliner,
    d1.discount_Mascara,
    d1.discount_Tip_tip,
    d1.discount_Pro_hd,
    d1.discount_Face_base,
    d1.discount_Makeup,
    d1.discount_Glam,
    d1.discount_other,
    COALESCE(
      d1.discount_Fragrances
    + d1.discount_Midnight
    + d1.discount_Cover_up
    + d1.discount_princess
    + d1.discount_Sunscreen
    + d1.discount_Nail_paint
    + d1.discount_Matte_lipstick
    + d1.discount_Kajal
    + d1.discount_Everyday
    + d1.discount_Frizz_free
    + d1.discount_Lumi_glow
    + d1.discount_Madness
    + d1.discount_Matte_liquid
    + d1.discount_Bollywood_filter
    + d1.discount_Eyeliner
    + d1.discount_Mascara
    + d1.discount_Tip_tip
    + d1.discount_Pro_hd
    + d1.discount_Face_base
    + d1.discount_Makeup
    + d1.discount_Glam
    + d1.discount_other
, 0) AS discount_all,
    
    d1.OTH_Y_DailyAlliance,
    d1.OTH_NMD_DailyAlliance,
    d1.AMAZON_NMD_AmazonAds,
    d1.FLIPKART_NMD_FlipkartAds,

    d1.Google_Demand_gen_national,
    d1.Google_DISPLAY_national,
    d1.Google_UAC_national,
    d1.Google_Perf_Max_national,
    d1.Google_Search_national,
    d1.Google_SHOPPING_national,
    d1.Google_Video_national,
    d1.Google_others_national,
    d1.Google_search_brand_national,
    d1.Google_search_non_brand_national,
    d1.Google_all_national,

    d1.blinkit_spend,
    d1.swiggy_spend,
    d1.zepto_spend,

    AMAZON_Fragrances,
AMAZON_Midnight,
AMAZON_Cover_up,
AMAZON_princess,
AMAZON_Sunscreen,
AMAZON_Nail_paint,
AMAZON_Matte_lipstick,
AMAZON_Kajal,
AMAZON_Everyday,
AMAZON_Frizz_free,
AMAZON_Lumi_glow,
AMAZON_Madness,
AMAZON_Matte_liquid,
AMAZON_Bollywood_filter,
AMAZON_Eyeliner,
AMAZON_Mascara,
AMAZON_Tip_tip,
AMAZON_Pro_hd,
AMAZON_Face_base,
AMAZON_Makeup,
AMAZON_Glam,
AMAZON_other,

-- BIGBASKET_Fragrances,
-- BIGBASKET_Midnight,
-- BIGBASKET_Cover_up,
-- BIGBASKET_princess,
-- BIGBASKET_Sunscreen,
-- BIGBASKET_Nail_paint,
-- BIGBASKET_Matte_lipstick,
-- BIGBASKET_Kajal,
-- BIGBASKET_Everyday,
-- BIGBASKET_Frizz_free,
-- BIGBASKET_Lumi_glow,
-- BIGBASKET_Madness,
-- BIGBASKET_Matte_liquid,
-- BIGBASKET_Bollywood_filter,
-- BIGBASKET_Eyeliner,
-- BIGBASKET_Mascara,
-- BIGBASKET_Tip_tip,
-- BIGBASKET_Pro_hd,
-- BIGBASKET_Face_base,
-- BIGBASKET_Makeup,
-- BIGBASKET_Glam,
-- BIGBASKET_other,

BLINKIT_Fragrances,
BLINKIT_Midnight,
BLINKIT_Cover_up,
BLINKIT_princess,
BLINKIT_Sunscreen,
BLINKIT_Nail_paint,
BLINKIT_Matte_lipstick,
BLINKIT_Kajal,
BLINKIT_Everyday,
BLINKIT_Frizz_free,
BLINKIT_Lumi_glow,
BLINKIT_Madness,
BLINKIT_Matte_liquid,
BLINKIT_Bollywood_filter,
BLINKIT_Eyeliner,
BLINKIT_Mascara,
BLINKIT_Tip_tip,
BLINKIT_Pro_hd,
BLINKIT_Face_base,
BLINKIT_Makeup,
BLINKIT_Glam,
BLINKIT_other,

FLIPKART_Fragrances,
FLIPKART_Midnight,
FLIPKART_Cover_up,
FLIPKART_princess,
FLIPKART_Sunscreen,
FLIPKART_Nail_paint,
FLIPKART_Matte_lipstick,
FLIPKART_Kajal,
FLIPKART_Everyday,
FLIPKART_Frizz_free,
FLIPKART_Lumi_glow,
FLIPKART_Madness,
FLIPKART_Matte_liquid,
FLIPKART_Bollywood_filter,
FLIPKART_Eyeliner,
FLIPKART_Mascara,
FLIPKART_Tip_tip,
FLIPKART_Pro_hd,
FLIPKART_Face_base,
FLIPKART_Makeup,
FLIPKART_Glam,
FLIPKART_other,

MEESHO_Fragrances,
MEESHO_Midnight,
MEESHO_Cover_up,
MEESHO_princess,
MEESHO_Sunscreen,
MEESHO_Nail_paint,
MEESHO_Matte_lipstick,
MEESHO_Kajal,
MEESHO_Everyday,
MEESHO_Frizz_free,
MEESHO_Lumi_glow,
MEESHO_Madness,
MEESHO_Matte_liquid,
MEESHO_Bollywood_filter,
MEESHO_Eyeliner,
MEESHO_Mascara,
MEESHO_Tip_tip,
MEESHO_Pro_hd,
MEESHO_Face_base,
MEESHO_Makeup,
MEESHO_Glam,
MEESHO_other,


-- MYNTRA_Fragrances,
-- MYNTRA_Midnight,
-- MYNTRA_Cover_up,
-- MYNTRA_princess,
-- MYNTRA_Sunscreen,
-- MYNTRA_Nail_paint,
-- MYNTRA_Matte_lipstick,
-- MYNTRA_Kajal,
-- MYNTRA_Everyday,
-- MYNTRA_Frizz_free,
-- MYNTRA_Lumi_glow,
-- MYNTRA_Madness,
-- MYNTRA_Matte_liquid,
-- MYNTRA_Bollywood_filter,
-- MYNTRA_Eyeliner,
-- MYNTRA_Mascara,
-- MYNTRA_Tip_tip,
-- MYNTRA_Pro_hd,
-- MYNTRA_Face_base,
-- MYNTRA_Makeup,
-- MYNTRA_Glam,
-- MYNTRA_other,


-- NYKAA_Fragrances,
-- NYKAA_Midnight,
-- NYKAA_Cover_up,
-- NYKAA_princess,
-- NYKAA_Sunscreen,
-- NYKAA_Nail_paint,
-- NYKAA_Matte_lipstick,
-- NYKAA_Kajal,
-- NYKAA_Everyday,
-- NYKAA_Frizz_free,
-- NYKAA_Lumi_glow,
-- NYKAA_Madness,
-- NYKAA_Matte_liquid,
-- NYKAA_Bollywood_filter,
-- NYKAA_Eyeliner,
-- NYKAA_Mascara,
-- NYKAA_Tip_tip,
-- NYKAA_Pro_hd,
-- NYKAA_Face_base,
-- NYKAA_Makeup,
-- NYKAA_Glam,
-- NYKAA_other,

OTHER_B2C_Fragrances,
OTHER_B2C_Midnight,
OTHER_B2C_Cover_up,
OTHER_B2C_princess,
OTHER_B2C_Sunscreen,
OTHER_B2C_Nail_paint,
OTHER_B2C_Matte_lipstick,
OTHER_B2C_Kajal,
OTHER_B2C_Everyday,
OTHER_B2C_Frizz_free,
OTHER_B2C_Lumi_glow,
OTHER_B2C_Madness,
OTHER_B2C_Matte_liquid,
OTHER_B2C_Bollywood_filter,
OTHER_B2C_Eyeliner,
OTHER_B2C_Mascara,
OTHER_B2C_Tip_tip,
OTHER_B2C_Pro_hd,
OTHER_B2C_Face_base,
OTHER_B2C_Makeup,
OTHER_B2C_Glam,
OTHER_B2C_other,

-- PURPLLE_Fragrances,
-- PURPLLE_Midnight,
-- PURPLLE_Cover_up,
-- PURPLLE_princess,
-- PURPLLE_Sunscreen,
-- PURPLLE_Nail_paint,
-- PURPLLE_Matte_lipstick,
-- PURPLLE_Kajal,
-- PURPLLE_Everyday,
-- PURPLLE_Frizz_free,
-- PURPLLE_Lumi_glow,
-- PURPLLE_Madness,
-- PURPLLE_Matte_liquid,
-- PURPLLE_Bollywood_filter,
-- PURPLLE_Eyeliner,
-- PURPLLE_Mascara,
-- PURPLLE_Tip_tip,
-- PURPLLE_Pro_hd,
-- PURPLLE_Face_base,
-- PURPLLE_Makeup,
-- PURPLLE_Glam,
-- PURPLLE_other,

-- RELIANCE_Fragrances,
-- RELIANCE_Midnight,
-- RELIANCE_Cover_up,
-- RELIANCE_princess,
-- RELIANCE_Sunscreen,
-- RELIANCE_Nail_paint,
-- RELIANCE_Matte_lipstick,
-- RELIANCE_Kajal,
-- RELIANCE_Everyday,
-- RELIANCE_Frizz_free,
-- RELIANCE_Lumi_glow,
-- RELIANCE_Madness,
-- RELIANCE_Matte_liquid,
-- RELIANCE_Bollywood_filter,
-- RELIANCE_Eyeliner,
-- RELIANCE_Mascara,
-- RELIANCE_Tip_tip,
-- RELIANCE_Pro_hd,
-- RELIANCE_Face_base,
-- RELIANCE_Makeup,
-- RELIANCE_Glam,
-- RELIANCE_other,

SWIGGY_Fragrances,
SWIGGY_Midnight,
SWIGGY_Cover_up,
SWIGGY_princess,
SWIGGY_Sunscreen,
SWIGGY_Nail_paint,
SWIGGY_Matte_lipstick,
SWIGGY_Kajal,
SWIGGY_Everyday,
SWIGGY_Frizz_free,
SWIGGY_Lumi_glow,
SWIGGY_Madness,
SWIGGY_Matte_liquid,
SWIGGY_Bollywood_filter,
SWIGGY_Eyeliner,
SWIGGY_Mascara,
SWIGGY_Tip_tip,
SWIGGY_Pro_hd,
SWIGGY_Face_base,
SWIGGY_Makeup,
SWIGGY_Glam,
SWIGGY_other,

WEBSITE_Fragrances,
WEBSITE_Midnight,
WEBSITE_Cover_up,
WEBSITE_princess,
WEBSITE_Sunscreen,
WEBSITE_Nail_paint,
WEBSITE_Matte_lipstick,
WEBSITE_Kajal,
WEBSITE_Everyday,
WEBSITE_Frizz_free,
WEBSITE_Lumi_glow,
WEBSITE_Madness,
WEBSITE_Matte_liquid,
WEBSITE_Bollywood_filter,
WEBSITE_Eyeliner,
WEBSITE_Mascara,
WEBSITE_Tip_tip,
WEBSITE_Pro_hd,
WEBSITE_Face_base,
WEBSITE_Makeup,
WEBSITE_Glam,
WEBSITE_other,

ZEPTO_Fragrances,
ZEPTO_Midnight,
ZEPTO_Cover_up,
ZEPTO_princess,
ZEPTO_Sunscreen,
ZEPTO_Nail_paint,
ZEPTO_Matte_lipstick,
ZEPTO_Kajal,
ZEPTO_Everyday,
ZEPTO_Frizz_free,
ZEPTO_Lumi_glow,
ZEPTO_Madness,
ZEPTO_Matte_liquid,
ZEPTO_Bollywood_filter,
ZEPTO_Eyeliner,
ZEPTO_Mascara,
ZEPTO_Tip_tip,
ZEPTO_Pro_hd,
ZEPTO_Face_base,
ZEPTO_Makeup,
ZEPTO_Glam,
ZEPTO_other,

COALESCE(
      d1.AMAZON_Fragrances
    + d1.AMAZON_Midnight
    + d1.AMAZON_Cover_up
    + d1.AMAZON_princess
    + d1.AMAZON_Sunscreen
    + d1.AMAZON_Nail_paint
    + d1.AMAZON_Matte_lipstick
    + d1.AMAZON_Kajal
    + d1.AMAZON_Everyday
    + d1.AMAZON_Frizz_free
    + d1.AMAZON_Lumi_glow
    + d1.AMAZON_Madness
    + d1.AMAZON_Matte_liquid
    + d1.AMAZON_Bollywood_filter
    + d1.AMAZON_Eyeliner
    + d1.AMAZON_Mascara
    + d1.AMAZON_Tip_tip
    + d1.AMAZON_Pro_hd
    + d1.AMAZON_Face_base
    + d1.AMAZON_Makeup
    + d1.AMAZON_Glam
    + d1.AMAZON_other
, 0) AS AMAZON_all,
-- COALESCE(
--       d1.BIGBASKET_Fragrances
--     + d1.BIGBASKET_Midnight
--     + d1.BIGBASKET_Cover_up
--     + d1.BIGBASKET_princess
--     + d1.BIGBASKET_Sunscreen
--     + d1.BIGBASKET_Nail_paint
--     + d1.BIGBASKET_Matte_lipstick
--     + d1.BIGBASKET_Kajal
--     + d1.BIGBASKET_Everyday
--     + d1.BIGBASKET_Frizz_free
--     + d1.BIGBASKET_Lumi_glow
--     + d1.BIGBASKET_Madness
--     + d1.BIGBASKET_Matte_liquid
--     + d1.BIGBASKET_Bollywood_filter
--     + d1.BIGBASKET_Eyeliner
--     + d1.BIGBASKET_Mascara
--     + d1.BIGBASKET_Tip_tip
--     + d1.BIGBASKET_Pro_hd
--     + d1.BIGBASKET_Face_base
--     + d1.BIGBASKET_Makeup
--     + d1.BIGBASKET_Glam
--     + d1.BIGBASKET_other
-- , 0) AS BIGBASKET_all,
COALESCE(
      d1.BLINKIT_Fragrances
    + d1.BLINKIT_Midnight
    + d1.BLINKIT_Cover_up
    + d1.BLINKIT_princess
    + d1.BLINKIT_Sunscreen
    + d1.BLINKIT_Nail_paint
    + d1.BLINKIT_Matte_lipstick
    + d1.BLINKIT_Kajal
    + d1.BLINKIT_Everyday
    + d1.BLINKIT_Frizz_free
    + d1.BLINKIT_Lumi_glow
    + d1.BLINKIT_Madness
    + d1.BLINKIT_Matte_liquid
    + d1.BLINKIT_Bollywood_filter
    + d1.BLINKIT_Eyeliner
    + d1.BLINKIT_Mascara
    + d1.BLINKIT_Tip_tip
    + d1.BLINKIT_Pro_hd
    + d1.BLINKIT_Face_base
    + d1.BLINKIT_Makeup
    + d1.BLINKIT_Glam
    + d1.BLINKIT_other
, 0) AS BLINKIT_all,
COALESCE(
      d1.FLIPKART_Fragrances
    + d1.FLIPKART_Midnight
    + d1.FLIPKART_Cover_up
    + d1.FLIPKART_princess
    + d1.FLIPKART_Sunscreen
    + d1.FLIPKART_Nail_paint
    + d1.FLIPKART_Matte_lipstick
    + d1.FLIPKART_Kajal
    + d1.FLIPKART_Everyday
    + d1.FLIPKART_Frizz_free
    + d1.FLIPKART_Lumi_glow
    + d1.FLIPKART_Madness
    + d1.FLIPKART_Matte_liquid
    + d1.FLIPKART_Bollywood_filter
    + d1.FLIPKART_Eyeliner
    + d1.FLIPKART_Mascara
    + d1.FLIPKART_Tip_tip
    + d1.FLIPKART_Pro_hd
    + d1.FLIPKART_Face_base
    + d1.FLIPKART_Makeup
    + d1.FLIPKART_Glam
    + d1.FLIPKART_other
, 0) AS FLIPKART_all,
COALESCE(
      d1.MEESHO_Fragrances
    + d1.MEESHO_Midnight
    + d1.MEESHO_Cover_up
    + d1.MEESHO_princess
    + d1.MEESHO_Sunscreen
    + d1.MEESHO_Nail_paint
    + d1.MEESHO_Matte_lipstick
    + d1.MEESHO_Kajal
    + d1.MEESHO_Everyday
    + d1.MEESHO_Frizz_free
    + d1.MEESHO_Lumi_glow
    + d1.MEESHO_Madness
    + d1.MEESHO_Matte_liquid
    + d1.MEESHO_Bollywood_filter
    + d1.MEESHO_Eyeliner
    + d1.MEESHO_Mascara
    + d1.MEESHO_Tip_tip
    + d1.MEESHO_Pro_hd
    + d1.MEESHO_Face_base
    + d1.MEESHO_Makeup
    + d1.MEESHO_Glam
    + d1.MEESHO_other
, 0) AS MEESHO_all,
-- COALESCE(
--       d1.MYNTRA_Fragrances
--     + d1.MYNTRA_Midnight
--     + d1.MYNTRA_Cover_up
--     + d1.MYNTRA_princess
--     + d1.MYNTRA_Sunscreen
--     + d1.MYNTRA_Nail_paint
--     + d1.MYNTRA_Matte_lipstick
--     + d1.MYNTRA_Kajal
--     + d1.MYNTRA_Everyday
--     + d1.MYNTRA_Frizz_free
--     + d1.MYNTRA_Lumi_glow
--     + d1.MYNTRA_Madness
--     + d1.MYNTRA_Matte_liquid
--     + d1.MYNTRA_Bollywood_filter
--     + d1.MYNTRA_Eyeliner
--     + d1.MYNTRA_Mascara
--     + d1.MYNTRA_Tip_tip
--     + d1.MYNTRA_Pro_hd
--     + d1.MYNTRA_Face_base
--     + d1.MYNTRA_Makeup
--     + d1.MYNTRA_Glam
--     + d1.MYNTRA_other
-- , 0) AS MYNTRA_all,
-- COALESCE(
--       d1.NYKAA_Fragrances
--     + d1.NYKAA_Midnight
--     + d1.NYKAA_Cover_up
--     + d1.NYKAA_princess
--     + d1.NYKAA_Sunscreen
--     + d1.NYKAA_Nail_paint
--     + d1.NYKAA_Matte_lipstick
--     + d1.NYKAA_Kajal
--     + d1.NYKAA_Everyday
--     + d1.NYKAA_Frizz_free
--     + d1.NYKAA_Lumi_glow
--     + d1.NYKAA_Madness
--     + d1.NYKAA_Matte_liquid
--     + d1.NYKAA_Bollywood_filter
--     + d1.NYKAA_Eyeliner
--     + d1.NYKAA_Mascara
--     + d1.NYKAA_Tip_tip
--     + d1.NYKAA_Pro_hd
--     + d1.NYKAA_Face_base
--     + d1.NYKAA_Makeup
--     + d1.NYKAA_Glam
--     + d1.NYKAA_other
-- , 0) AS NYKAA_all,
COALESCE(
      d1.OTHER_B2C_Fragrances
    + d1.OTHER_B2C_Midnight
    + d1.OTHER_B2C_Cover_up
    + d1.OTHER_B2C_princess
    + d1.OTHER_B2C_Sunscreen
    + d1.OTHER_B2C_Nail_paint
    + d1.OTHER_B2C_Matte_lipstick
    + d1.OTHER_B2C_Kajal
    + d1.OTHER_B2C_Everyday
    + d1.OTHER_B2C_Frizz_free
    + d1.OTHER_B2C_Lumi_glow
    + d1.OTHER_B2C_Madness
    + d1.OTHER_B2C_Matte_liquid
    + d1.OTHER_B2C_Bollywood_filter
    + d1.OTHER_B2C_Eyeliner
    + d1.OTHER_B2C_Mascara
    + d1.OTHER_B2C_Tip_tip
    + d1.OTHER_B2C_Pro_hd
    + d1.OTHER_B2C_Face_base
    + d1.OTHER_B2C_Makeup
    + d1.OTHER_B2C_Glam
    + d1.OTHER_B2C_other
, 0) AS OTHER_B2C_all,
-- COALESCE(
--       d1.PURPLLE_Fragrances
--     + d1.PURPLLE_Midnight
--     + d1.PURPLLE_Cover_up
--     + d1.PURPLLE_princess
--     + d1.PURPLLE_Sunscreen
--     + d1.PURPLLE_Nail_paint
--     + d1.PURPLLE_Matte_lipstick
--     + d1.PURPLLE_Kajal
--     + d1.PURPLLE_Everyday
--     + d1.PURPLLE_Frizz_free
--     + d1.PURPLLE_Lumi_glow
--     + d1.PURPLLE_Madness
--     + d1.PURPLLE_Matte_liquid
--     + d1.PURPLLE_Bollywood_filter
--     + d1.PURPLLE_Eyeliner
--     + d1.PURPLLE_Mascara
--     + d1.PURPLLE_Tip_tip
--     + d1.PURPLLE_Pro_hd
--     + d1.PURPLLE_Face_base
--     + d1.PURPLLE_Makeup
--     + d1.PURPLLE_Glam
--     + d1.PURPLLE_other
-- , 0) AS PURPLLE_all,
-- COALESCE(
--       d1.RELIANCE_Fragrances
--     + d1.RELIANCE_Midnight
--     + d1.RELIANCE_Cover_up
--     + d1.RELIANCE_princess
--     + d1.RELIANCE_Sunscreen
--     + d1.RELIANCE_Nail_paint
--     + d1.RELIANCE_Matte_lipstick
--     + d1.RELIANCE_Kajal
--     + d1.RELIANCE_Everyday
--     + d1.RELIANCE_Frizz_free
--     + d1.RELIANCE_Lumi_glow
--     + d1.RELIANCE_Madness
--     + d1.RELIANCE_Matte_liquid
--     + d1.RELIANCE_Bollywood_filter
--     + d1.RELIANCE_Eyeliner
--     + d1.RELIANCE_Mascara
--     + d1.RELIANCE_Tip_tip
--     + d1.RELIANCE_Pro_hd
--     + d1.RELIANCE_Face_base
--     + d1.RELIANCE_Makeup
--     + d1.RELIANCE_Glam
--     + d1.RELIANCE_other
-- , 0) AS RELIANCE_all,
COALESCE(
      d1.SWIGGY_Fragrances
    + d1.SWIGGY_Midnight
    + d1.SWIGGY_Cover_up
    + d1.SWIGGY_princess
    + d1.SWIGGY_Sunscreen
    + d1.SWIGGY_Nail_paint
    + d1.SWIGGY_Matte_lipstick
    + d1.SWIGGY_Kajal
    + d1.SWIGGY_Everyday
    + d1.SWIGGY_Frizz_free
    + d1.SWIGGY_Lumi_glow
    + d1.SWIGGY_Madness
    + d1.SWIGGY_Matte_liquid
    + d1.SWIGGY_Bollywood_filter
    + d1.SWIGGY_Eyeliner
    + d1.SWIGGY_Mascara
    + d1.SWIGGY_Tip_tip
    + d1.SWIGGY_Pro_hd
    + d1.SWIGGY_Face_base
    + d1.SWIGGY_Makeup
    + d1.SWIGGY_Glam
    + d1.SWIGGY_other
, 0) AS SWIGGY_all,
COALESCE(
      d1.WEBSITE_Fragrances
    + d1.WEBSITE_Midnight
    + d1.WEBSITE_Cover_up
    + d1.WEBSITE_princess
    + d1.WEBSITE_Sunscreen
    + d1.WEBSITE_Nail_paint
    + d1.WEBSITE_Matte_lipstick
    + d1.WEBSITE_Kajal
    + d1.WEBSITE_Everyday
    + d1.WEBSITE_Frizz_free
    + d1.WEBSITE_Lumi_glow
    + d1.WEBSITE_Madness
    + d1.WEBSITE_Matte_liquid
    + d1.WEBSITE_Bollywood_filter
    + d1.WEBSITE_Eyeliner
    + d1.WEBSITE_Mascara
    + d1.WEBSITE_Tip_tip
    + d1.WEBSITE_Pro_hd
    + d1.WEBSITE_Face_base
    + d1.WEBSITE_Makeup
    + d1.WEBSITE_Glam
    + d1.WEBSITE_other
, 0) AS WEBSITE_all,
COALESCE(
      d1.ZEPTO_Fragrances
    + d1.ZEPTO_Midnight
    + d1.ZEPTO_Cover_up
    + d1.ZEPTO_princess
    + d1.ZEPTO_Sunscreen
    + d1.ZEPTO_Nail_paint
    + d1.ZEPTO_Matte_lipstick
    + d1.ZEPTO_Kajal
    + d1.ZEPTO_Everyday
    + d1.ZEPTO_Frizz_free
    + d1.ZEPTO_Lumi_glow
    + d1.ZEPTO_Madness
    + d1.ZEPTO_Matte_liquid
    + d1.ZEPTO_Bollywood_filter
    + d1.ZEPTO_Eyeliner
    + d1.ZEPTO_Mascara
    + d1.ZEPTO_Tip_tip
    + d1.ZEPTO_Pro_hd
    + d1.ZEPTO_Face_base
    + d1.ZEPTO_Makeup
    + d1.ZEPTO_Glam
    + d1.ZEPTO_other
, 0) AS ZEPTO_all,






     COALESCE(d2.AMAZON_Fragrances_national, 0) AS AMAZON_Fragrances_national,
    COALESCE(d2.AMAZON_Midnight_national, 0) AS AMAZON_Midnight_national,
    COALESCE(d2.AMAZON_Cover_up_national, 0) AS AMAZON_Cover_up_national,
    COALESCE(d2.AMAZON_princess_national, 0) AS AMAZON_princess_national,
    COALESCE(d2.AMAZON_Sunscreen_national, 0) AS AMAZON_Sunscreen_national,
    COALESCE(d2.AMAZON_Nail_paint_national, 0) AS AMAZON_Nail_paint_national,
    COALESCE(d2.AMAZON_Matte_lipstick_national, 0) AS AMAZON_Matte_lipstick_national,
    COALESCE(d2.AMAZON_Kajal_national, 0) AS AMAZON_Kajal_national,
    COALESCE(d2.AMAZON_Everyday_national, 0) AS AMAZON_Everyday_national,
    COALESCE(d2.AMAZON_Frizz_free_national, 0) AS AMAZON_Frizz_free_national,
    COALESCE(d2.AMAZON_Lumi_glow_national, 0) AS AMAZON_Lumi_glow_national,
    COALESCE(d2.AMAZON_Madness_national, 0) AS AMAZON_Madness_national,
    COALESCE(d2.AMAZON_Matte_liquid_national, 0) AS AMAZON_Matte_liquid_national,
    COALESCE(d2.AMAZON_Bollywood_filter_national, 0) AS AMAZON_Bollywood_filter_national,
    COALESCE(d2.AMAZON_Eyeliner_national, 0) AS AMAZON_Eyeliner_national,
    COALESCE(d2.AMAZON_Mascara_national, 0) AS AMAZON_Mascara_national,
    COALESCE(d2.AMAZON_Tip_tip_national, 0) AS AMAZON_Tip_tip_national,
    COALESCE(d2.AMAZON_Pro_hd_national, 0) AS AMAZON_Pro_hd_national,
    COALESCE(d2.AMAZON_Face_base_national, 0) AS AMAZON_Face_base_national,
    COALESCE(d2.AMAZON_Makeup_national, 0) AS AMAZON_Makeup_national,
    COALESCE(d2.AMAZON_Glam_national, 0) AS AMAZON_Glam_national,

      COALESCE(
        d2.AMAZON_blush_national
      + d2.AMAZON_Body_mist_national
      + d2.AMAZON_Bollywood_national
      + d2.AMAZON_Brushes_national
      + d2.AMAZON_Color_fix_national
      + d2.AMAZON_Combo_national
      + d2.AMAZON_Combos_national
      + d2.AMAZON_Creme_national
      + d2.AMAZON_Everstay_national
      + d2.AMAZON_Everyday_face_bright_national
      + d2.AMAZON_Eye_stick_national
      + d2.AMAZON_Eyebrow_national
      + d2.AMAZON_Eyelashes_national
      + d2.AMAZON_Eyeshadow_national
      + d2.AMAZON_Fab_5_national
      + d2.AMAZON_Fab_bullet_national
      + d2.AMAZON_Face_cream_national
      + d2.AMAZON_Face_gloss_national
      + d2.AMAZON_Face_mist_national
      + d2.AMAZON_Fearless_national
      + d2.AMAZON_Glitterish_national
      + d2.AMAZON_H2O_Hydrating_national
      + d2.AMAZON_Highlighter_cream_national
      + d2.AMAZON_Lip_Drip_national
      + d2.AMAZON_Lip_Gloss_national
      + d2.AMAZON_Lip_liner_national
      + d2.AMAZON_Lipstick_national
      + d2.AMAZON_Liquid_Lipstick_national
      + d2.AMAZON_Look_Makeup_national
      + d2.AMAZON_Mask_national
      + d2.AMAZON_Matcha_national
      + d2.AMAZON_Tinted_moisturiser_national
      + d2.AMAZON_PALMONAS_national
      + d2.AMAZON_Pink_therapy_national
      + d2.AMAZON_Prime_matte_national
      + d2.AMAZON_Primer_national
      + d2.AMAZON_Pro_national
      + d2.AMAZON_See_me_shine_national
      + d2.AMAZON_Serum_national
      + d2.AMAZON_Shine_forever_national
      + d2.AMAZON_Shiner_national
      + d2.AMAZON_Sindoor_national
      + d2.AMAZON_Stay_forever_national
      + d2.AMAZON_Stay_with_me_national
      + d2.AMAZON_Sucker_national
      + d2.AMAZON_Toner_national
      + d2.AMAZON_Tools_and_accessories_national
      + d2.AMAZON_You_are_blushing_national
      + d2.AMAZON_You_are_glowing_national
      + d2.AMAZON_others_unmapped_national
  , 0) AS AMAZON_other_national,

  

    COALESCE(d2.BIGBASKET_Fragrances_national, 0) AS BIGBASKET_Fragrances_national,
    COALESCE(d2.BIGBASKET_Midnight_national, 0) AS BIGBASKET_Midnight_national,
    COALESCE(d2.BIGBASKET_Cover_up_national, 0) AS BIGBASKET_Cover_up_national,
    COALESCE(d2.BIGBASKET_princess_national, 0) AS BIGBASKET_princess_national,
    COALESCE(d2.BIGBASKET_Sunscreen_national, 0) AS BIGBASKET_Sunscreen_national,
    COALESCE(d2.BIGBASKET_Nail_paint_national, 0) AS BIGBASKET_Nail_paint_national,
    COALESCE(d2.BIGBASKET_Matte_lipstick_national, 0) AS BIGBASKET_Matte_lipstick_national,
    COALESCE(d2.BIGBASKET_Kajal_national, 0) AS BIGBASKET_Kajal_national,
    COALESCE(d2.BIGBASKET_Everyday_national, 0) AS BIGBASKET_Everyday_national,
    COALESCE(d2.BIGBASKET_Frizz_free_national, 0) AS BIGBASKET_Frizz_free_national,
    COALESCE(d2.BIGBASKET_Lumi_glow_national, 0) AS BIGBASKET_Lumi_glow_national,
    COALESCE(d2.BIGBASKET_Madness_national, 0) AS BIGBASKET_Madness_national,
    COALESCE(d2.BIGBASKET_Matte_liquid_national, 0) AS BIGBASKET_Matte_liquid_national,
    COALESCE(d2.BIGBASKET_Bollywood_filter_national, 0) AS BIGBASKET_Bollywood_filter_national,
    COALESCE(d2.BIGBASKET_Eyeliner_national, 0) AS BIGBASKET_Eyeliner_national,
    COALESCE(d2.BIGBASKET_Mascara_national, 0) AS BIGBASKET_Mascara_national,
    COALESCE(d2.BIGBASKET_Tip_tip_national, 0) AS BIGBASKET_Tip_tip_national,
    COALESCE(d2.BIGBASKET_Pro_hd_national, 0) AS BIGBASKET_Pro_hd_national,
    COALESCE(d2.BIGBASKET_Face_base_national, 0) AS BIGBASKET_Face_base_national,
    COALESCE(d2.BIGBASKET_Makeup_national, 0) AS BIGBASKET_Makeup_national,
    COALESCE(d2.BIGBASKET_Glam_national, 0) AS BIGBASKET_Glam_national,

      COALESCE(
        d2.BIGBASKET_blush_national
      + d2.BIGBASKET_Body_mist_national
      + d2.BIGBASKET_Bollywood_national
      + d2.BIGBASKET_Brushes_national
      + d2.BIGBASKET_Color_fix_national
      + d2.BIGBASKET_Combo_national
      + d2.BIGBASKET_Combos_national
      + d2.BIGBASKET_Creme_national
      + d2.BIGBASKET_Everstay_national
      + d2.BIGBASKET_Everyday_face_bright_national
      + d2.BIGBASKET_Eye_stick_national
      + d2.BIGBASKET_Eyebrow_national
      + d2.BIGBASKET_Eyelashes_national
      + d2.BIGBASKET_Eyeshadow_national
      + d2.BIGBASKET_Fab_5_national
      + d2.BIGBASKET_Fab_bullet_national
      + d2.BIGBASKET_Face_cream_national
      + d2.BIGBASKET_Face_gloss_national
      + d2.BIGBASKET_Face_mist_national
      + d2.BIGBASKET_Fearless_national
      + d2.BIGBASKET_Glitterish_national
      + d2.BIGBASKET_H2O_Hydrating_national
      + d2.BIGBASKET_Highlighter_cream_national
      + d2.BIGBASKET_Lip_Drip_national
      + d2.BIGBASKET_Lip_Gloss_national
      + d2.BIGBASKET_Lip_liner_national
      + d2.BIGBASKET_Lipstick_national
      + d2.BIGBASKET_Liquid_Lipstick_national
      + d2.BIGBASKET_Look_Makeup_national
      + d2.BIGBASKET_Mask_national
      + d2.BIGBASKET_Matcha_national
      + d2.BIGBASKET_Tinted_moisturiser_national
      + d2.BIGBASKET_PALMONAS_national
      + d2.BIGBASKET_Pink_therapy_national
      + d2.BIGBASKET_Prime_matte_national
      + d2.BIGBASKET_Primer_national
      + d2.BIGBASKET_Pro_national
      + d2.BIGBASKET_See_me_shine_national
      + d2.BIGBASKET_Serum_national
      + d2.BIGBASKET_Shine_forever_national
      + d2.BIGBASKET_Shiner_national
      + d2.BIGBASKET_Sindoor_national
      + d2.BIGBASKET_Stay_forever_national
      + d2.BIGBASKET_Stay_with_me_national
      + d2.BIGBASKET_Sucker_national
      + d2.BIGBASKET_Toner_national
      + d2.BIGBASKET_Tools_and_accessories_national
      + d2.BIGBASKET_You_are_blushing_national
      + d2.BIGBASKET_You_are_glowing_national
      + d2.BIGBASKET_others_unmapped_national
  , 0) AS BIGBASKET_other_national,

  

    COALESCE(d2.BLINKIT_Fragrances_national, 0) AS BLINKIT_Fragrances_national,
    COALESCE(d2.BLINKIT_Midnight_national, 0) AS BLINKIT_Midnight_national,
    COALESCE(d2.BLINKIT_Cover_up_national, 0) AS BLINKIT_Cover_up_national,
    COALESCE(d2.BLINKIT_princess_national, 0) AS BLINKIT_princess_national,
    COALESCE(d2.BLINKIT_Sunscreen_national, 0) AS BLINKIT_Sunscreen_national,
    COALESCE(d2.BLINKIT_Nail_paint_national, 0) AS BLINKIT_Nail_paint_national,
    COALESCE(d2.BLINKIT_Matte_lipstick_national, 0) AS BLINKIT_Matte_lipstick_national,
    COALESCE(d2.BLINKIT_Kajal_national, 0) AS BLINKIT_Kajal_national,
    COALESCE(d2.BLINKIT_Everyday_national, 0) AS BLINKIT_Everyday_national,
    COALESCE(d2.BLINKIT_Frizz_free_national, 0) AS BLINKIT_Frizz_free_national,
    COALESCE(d2.BLINKIT_Lumi_glow_national, 0) AS BLINKIT_Lumi_glow_national,
    COALESCE(d2.BLINKIT_Madness_national, 0) AS BLINKIT_Madness_national,
    COALESCE(d2.BLINKIT_Matte_liquid_national, 0) AS BLINKIT_Matte_liquid_national,
    COALESCE(d2.BLINKIT_Bollywood_filter_national, 0) AS BLINKIT_Bollywood_filter_national,
    COALESCE(d2.BLINKIT_Eyeliner_national, 0) AS BLINKIT_Eyeliner_national,
    COALESCE(d2.BLINKIT_Mascara_national, 0) AS BLINKIT_Mascara_national,
    COALESCE(d2.BLINKIT_Tip_tip_national, 0) AS BLINKIT_Tip_tip_national,
    COALESCE(d2.BLINKIT_Pro_hd_national, 0) AS BLINKIT_Pro_hd_national,
    COALESCE(d2.BLINKIT_Face_base_national, 0) AS BLINKIT_Face_base_national,
    COALESCE(d2.BLINKIT_Makeup_national, 0) AS BLINKIT_Makeup_national,
    COALESCE(d2.BLINKIT_Glam_national, 0) AS BLINKIT_Glam_national,

      COALESCE(
        d2.BLINKIT_blush_national
      + d2.BLINKIT_Body_mist_national
      + d2.BLINKIT_Bollywood_national
      + d2.BLINKIT_Brushes_national
      + d2.BLINKIT_Color_fix_national
      + d2.BLINKIT_Combo_national
      + d2.BLINKIT_Combos_national
      + d2.BLINKIT_Creme_national
      + d2.BLINKIT_Everstay_national
      + d2.BLINKIT_Everyday_face_bright_national
      + d2.BLINKIT_Eye_stick_national
      + d2.BLINKIT_Eyebrow_national
      + d2.BLINKIT_Eyelashes_national
      + d2.BLINKIT_Eyeshadow_national
      + d2.BLINKIT_Fab_5_national
      + d2.BLINKIT_Fab_bullet_national
      + d2.BLINKIT_Face_cream_national
      + d2.BLINKIT_Face_gloss_national
      + d2.BLINKIT_Face_mist_national
      + d2.BLINKIT_Fearless_national
      + d2.BLINKIT_Glitterish_national
      + d2.BLINKIT_H2O_Hydrating_national
      + d2.BLINKIT_Highlighter_cream_national
      + d2.BLINKIT_Lip_Drip_national
      + d2.BLINKIT_Lip_Gloss_national
      + d2.BLINKIT_Lip_liner_national
      + d2.BLINKIT_Lipstick_national
      + d2.BLINKIT_Liquid_Lipstick_national
      + d2.BLINKIT_Look_Makeup_national
      + d2.BLINKIT_Mask_national
      + d2.BLINKIT_Matcha_national
      + d2.BLINKIT_Tinted_moisturiser_national
      + d2.BLINKIT_PALMONAS_national
      + d2.BLINKIT_Pink_therapy_national
      + d2.BLINKIT_Prime_matte_national
      + d2.BLINKIT_Primer_national
      + d2.BLINKIT_Pro_national
      + d2.BLINKIT_See_me_shine_national
      + d2.BLINKIT_Serum_national
      + d2.BLINKIT_Shine_forever_national
      + d2.BLINKIT_Shiner_national
      + d2.BLINKIT_Sindoor_national
      + d2.BLINKIT_Stay_forever_national
      + d2.BLINKIT_Stay_with_me_national
      + d2.BLINKIT_Sucker_national
      + d2.BLINKIT_Toner_national
      + d2.BLINKIT_Tools_and_accessories_national
      + d2.BLINKIT_You_are_blushing_national
      + d2.BLINKIT_You_are_glowing_national
      + d2.BLINKIT_others_unmapped_national
  , 0) AS BLINKIT_other_national,

  

    COALESCE(d2.FLIPKART_Fragrances_national, 0) AS FLIPKART_Fragrances_national,
    COALESCE(d2.FLIPKART_Midnight_national, 0) AS FLIPKART_Midnight_national,
    COALESCE(d2.FLIPKART_Cover_up_national, 0) AS FLIPKART_Cover_up_national,
    COALESCE(d2.FLIPKART_princess_national, 0) AS FLIPKART_princess_national,
    COALESCE(d2.FLIPKART_Sunscreen_national, 0) AS FLIPKART_Sunscreen_national,
    COALESCE(d2.FLIPKART_Nail_paint_national, 0) AS FLIPKART_Nail_paint_national,
    COALESCE(d2.FLIPKART_Matte_lipstick_national, 0) AS FLIPKART_Matte_lipstick_national,
    COALESCE(d2.FLIPKART_Kajal_national, 0) AS FLIPKART_Kajal_national,
    COALESCE(d2.FLIPKART_Everyday_national, 0) AS FLIPKART_Everyday_national,
    COALESCE(d2.FLIPKART_Frizz_free_national, 0) AS FLIPKART_Frizz_free_national,
    COALESCE(d2.FLIPKART_Lumi_glow_national, 0) AS FLIPKART_Lumi_glow_national,
    COALESCE(d2.FLIPKART_Madness_national, 0) AS FLIPKART_Madness_national,
    COALESCE(d2.FLIPKART_Matte_liquid_national, 0) AS FLIPKART_Matte_liquid_national,
    COALESCE(d2.FLIPKART_Bollywood_filter_national, 0) AS FLIPKART_Bollywood_filter_national,
    COALESCE(d2.FLIPKART_Eyeliner_national, 0) AS FLIPKART_Eyeliner_national,
    COALESCE(d2.FLIPKART_Mascara_national, 0) AS FLIPKART_Mascara_national,
    COALESCE(d2.FLIPKART_Tip_tip_national, 0) AS FLIPKART_Tip_tip_national,
    COALESCE(d2.FLIPKART_Pro_hd_national, 0) AS FLIPKART_Pro_hd_national,
    COALESCE(d2.FLIPKART_Face_base_national, 0) AS FLIPKART_Face_base_national,
    COALESCE(d2.FLIPKART_Makeup_national, 0) AS FLIPKART_Makeup_national,
    COALESCE(d2.FLIPKART_Glam_national, 0) AS FLIPKART_Glam_national,

      COALESCE(
        d2.FLIPKART_blush_national
      + d2.FLIPKART_Body_mist_national
      + d2.FLIPKART_Bollywood_national
      + d2.FLIPKART_Brushes_national
      + d2.FLIPKART_Color_fix_national
      + d2.FLIPKART_Combo_national
      + d2.FLIPKART_Combos_national
      + d2.FLIPKART_Creme_national
      + d2.FLIPKART_Everstay_national
      + d2.FLIPKART_Everyday_face_bright_national
      + d2.FLIPKART_Eye_stick_national
      + d2.FLIPKART_Eyebrow_national
      + d2.FLIPKART_Eyelashes_national
      + d2.FLIPKART_Eyeshadow_national
      + d2.FLIPKART_Fab_5_national
      + d2.FLIPKART_Fab_bullet_national
      + d2.FLIPKART_Face_cream_national
      + d2.FLIPKART_Face_gloss_national
      + d2.FLIPKART_Face_mist_national
      + d2.FLIPKART_Fearless_national
      + d2.FLIPKART_Glitterish_national
      + d2.FLIPKART_H2O_Hydrating_national
      + d2.FLIPKART_Highlighter_cream_national
      + d2.FLIPKART_Lip_Drip_national
      + d2.FLIPKART_Lip_Gloss_national
      + d2.FLIPKART_Lip_liner_national
      + d2.FLIPKART_Lipstick_national
      + d2.FLIPKART_Liquid_Lipstick_national
      + d2.FLIPKART_Look_Makeup_national
      + d2.FLIPKART_Mask_national
      + d2.FLIPKART_Matcha_national
      + d2.FLIPKART_Tinted_moisturiser_national
      + d2.FLIPKART_PALMONAS_national
      + d2.FLIPKART_Pink_therapy_national
      + d2.FLIPKART_Prime_matte_national
      + d2.FLIPKART_Primer_national
      + d2.FLIPKART_Pro_national
      + d2.FLIPKART_See_me_shine_national
      + d2.FLIPKART_Serum_national
      + d2.FLIPKART_Shine_forever_national
      + d2.FLIPKART_Shiner_national
      + d2.FLIPKART_Sindoor_national
      + d2.FLIPKART_Stay_forever_national
      + d2.FLIPKART_Stay_with_me_national
      + d2.FLIPKART_Sucker_national
      + d2.FLIPKART_Toner_national
      + d2.FLIPKART_Tools_and_accessories_national
      + d2.FLIPKART_You_are_blushing_national
      + d2.FLIPKART_You_are_glowing_national
      + d2.FLIPKART_others_unmapped_national
  , 0) AS FLIPKART_other_national,

  

    COALESCE(d2.MEESHO_Fragrances_national, 0) AS MEESHO_Fragrances_national,
    COALESCE(d2.MEESHO_Midnight_national, 0) AS MEESHO_Midnight_national,
    COALESCE(d2.MEESHO_Cover_up_national, 0) AS MEESHO_Cover_up_national,
    COALESCE(d2.MEESHO_princess_national, 0) AS MEESHO_princess_national,
    COALESCE(d2.MEESHO_Sunscreen_national, 0) AS MEESHO_Sunscreen_national,
    COALESCE(d2.MEESHO_Nail_paint_national, 0) AS MEESHO_Nail_paint_national,
    COALESCE(d2.MEESHO_Matte_lipstick_national, 0) AS MEESHO_Matte_lipstick_national,
    COALESCE(d2.MEESHO_Kajal_national, 0) AS MEESHO_Kajal_national,
    COALESCE(d2.MEESHO_Everyday_national, 0) AS MEESHO_Everyday_national,
    COALESCE(d2.MEESHO_Frizz_free_national, 0) AS MEESHO_Frizz_free_national,
    COALESCE(d2.MEESHO_Lumi_glow_national, 0) AS MEESHO_Lumi_glow_national,
    COALESCE(d2.MEESHO_Madness_national, 0) AS MEESHO_Madness_national,
    COALESCE(d2.MEESHO_Matte_liquid_national, 0) AS MEESHO_Matte_liquid_national,
    COALESCE(d2.MEESHO_Bollywood_filter_national, 0) AS MEESHO_Bollywood_filter_national,
    COALESCE(d2.MEESHO_Eyeliner_national, 0) AS MEESHO_Eyeliner_national,
    COALESCE(d2.MEESHO_Mascara_national, 0) AS MEESHO_Mascara_national,
    COALESCE(d2.MEESHO_Tip_tip_national, 0) AS MEESHO_Tip_tip_national,
    COALESCE(d2.MEESHO_Pro_hd_national, 0) AS MEESHO_Pro_hd_national,
    COALESCE(d2.MEESHO_Face_base_national, 0) AS MEESHO_Face_base_national,
    COALESCE(d2.MEESHO_Makeup_national, 0) AS MEESHO_Makeup_national,
    COALESCE(d2.MEESHO_Glam_national, 0) AS MEESHO_Glam_national,

      COALESCE(
        d2.MEESHO_blush_national
      + d2.MEESHO_Body_mist_national
      + d2.MEESHO_Bollywood_national
      + d2.MEESHO_Brushes_national
      + d2.MEESHO_Color_fix_national
      + d2.MEESHO_Combo_national
      + d2.MEESHO_Combos_national
      + d2.MEESHO_Creme_national
      + d2.MEESHO_Everstay_national
      + d2.MEESHO_Everyday_face_bright_national
      + d2.MEESHO_Eye_stick_national
      + d2.MEESHO_Eyebrow_national
      + d2.MEESHO_Eyelashes_national
      + d2.MEESHO_Eyeshadow_national
      + d2.MEESHO_Fab_5_national
      + d2.MEESHO_Fab_bullet_national
      + d2.MEESHO_Face_cream_national
      + d2.MEESHO_Face_gloss_national
      + d2.MEESHO_Face_mist_national
      + d2.MEESHO_Fearless_national
      + d2.MEESHO_Glitterish_national
      + d2.MEESHO_H2O_Hydrating_national
      + d2.MEESHO_Highlighter_cream_national
      + d2.MEESHO_Lip_Drip_national
      + d2.MEESHO_Lip_Gloss_national
      + d2.MEESHO_Lip_liner_national
      + d2.MEESHO_Lipstick_national
      + d2.MEESHO_Liquid_Lipstick_national
      + d2.MEESHO_Look_Makeup_national
      + d2.MEESHO_Mask_national
      + d2.MEESHO_Matcha_national
      + d2.MEESHO_Tinted_moisturiser_national
      + d2.MEESHO_PALMONAS_national
      + d2.MEESHO_Pink_therapy_national
      + d2.MEESHO_Prime_matte_national
      + d2.MEESHO_Primer_national
      + d2.MEESHO_Pro_national
      + d2.MEESHO_See_me_shine_national
      + d2.MEESHO_Serum_national
      + d2.MEESHO_Shine_forever_national
      + d2.MEESHO_Shiner_national
      + d2.MEESHO_Sindoor_national
      + d2.MEESHO_Stay_forever_national
      + d2.MEESHO_Stay_with_me_national
      + d2.MEESHO_Sucker_national
      + d2.MEESHO_Toner_national
      + d2.MEESHO_Tools_and_accessories_national
      + d2.MEESHO_You_are_blushing_national
      + d2.MEESHO_You_are_glowing_national
      + d2.MEESHO_others_unmapped_national
  , 0) AS MEESHO_other_national,

  

    COALESCE(d2.MYNTRA_Fragrances_national, 0) AS MYNTRA_Fragrances_national,
    COALESCE(d2.MYNTRA_Midnight_national, 0) AS MYNTRA_Midnight_national,
    COALESCE(d2.MYNTRA_Cover_up_national, 0) AS MYNTRA_Cover_up_national,
    COALESCE(d2.MYNTRA_princess_national, 0) AS MYNTRA_princess_national,
    COALESCE(d2.MYNTRA_Sunscreen_national, 0) AS MYNTRA_Sunscreen_national,
    COALESCE(d2.MYNTRA_Nail_paint_national, 0) AS MYNTRA_Nail_paint_national,
    COALESCE(d2.MYNTRA_Matte_lipstick_national, 0) AS MYNTRA_Matte_lipstick_national,
    COALESCE(d2.MYNTRA_Kajal_national, 0) AS MYNTRA_Kajal_national,
    COALESCE(d2.MYNTRA_Everyday_national, 0) AS MYNTRA_Everyday_national,
    COALESCE(d2.MYNTRA_Frizz_free_national, 0) AS MYNTRA_Frizz_free_national,
    COALESCE(d2.MYNTRA_Lumi_glow_national, 0) AS MYNTRA_Lumi_glow_national,
    COALESCE(d2.MYNTRA_Madness_national, 0) AS MYNTRA_Madness_national,
    COALESCE(d2.MYNTRA_Matte_liquid_national, 0) AS MYNTRA_Matte_liquid_national,
    COALESCE(d2.MYNTRA_Bollywood_filter_national, 0) AS MYNTRA_Bollywood_filter_national,
    COALESCE(d2.MYNTRA_Eyeliner_national, 0) AS MYNTRA_Eyeliner_national,
    COALESCE(d2.MYNTRA_Mascara_national, 0) AS MYNTRA_Mascara_national,
    COALESCE(d2.MYNTRA_Tip_tip_national, 0) AS MYNTRA_Tip_tip_national,
    COALESCE(d2.MYNTRA_Pro_hd_national, 0) AS MYNTRA_Pro_hd_national,
    COALESCE(d2.MYNTRA_Face_base_national, 0) AS MYNTRA_Face_base_national,
    COALESCE(d2.MYNTRA_Makeup_national, 0) AS MYNTRA_Makeup_national,
    COALESCE(d2.MYNTRA_Glam_national, 0) AS MYNTRA_Glam_national,

      COALESCE(
        d2.MYNTRA_blush_national
      + d2.MYNTRA_Body_mist_national
      + d2.MYNTRA_Bollywood_national
      + d2.MYNTRA_Brushes_national
      + d2.MYNTRA_Color_fix_national
      + d2.MYNTRA_Combo_national
      + d2.MYNTRA_Combos_national
      + d2.MYNTRA_Creme_national
      + d2.MYNTRA_Everstay_national
      + d2.MYNTRA_Everyday_face_bright_national
      + d2.MYNTRA_Eye_stick_national
      + d2.MYNTRA_Eyebrow_national
      + d2.MYNTRA_Eyelashes_national
      + d2.MYNTRA_Eyeshadow_national
      + d2.MYNTRA_Fab_5_national
      + d2.MYNTRA_Fab_bullet_national
      + d2.MYNTRA_Face_cream_national
      + d2.MYNTRA_Face_gloss_national
      + d2.MYNTRA_Face_mist_national
      + d2.MYNTRA_Fearless_national
      + d2.MYNTRA_Glitterish_national
      + d2.MYNTRA_H2O_Hydrating_national
      + d2.MYNTRA_Highlighter_cream_national
      + d2.MYNTRA_Lip_Drip_national
      + d2.MYNTRA_Lip_Gloss_national
      + d2.MYNTRA_Lip_liner_national
      + d2.MYNTRA_Lipstick_national
      + d2.MYNTRA_Liquid_Lipstick_national
      + d2.MYNTRA_Look_Makeup_national
      + d2.MYNTRA_Mask_national
      + d2.MYNTRA_Matcha_national
      + d2.MYNTRA_Tinted_moisturiser_national
      + d2.MYNTRA_PALMONAS_national
      + d2.MYNTRA_Pink_therapy_national
      + d2.MYNTRA_Prime_matte_national
      + d2.MYNTRA_Primer_national
      + d2.MYNTRA_Pro_national
      + d2.MYNTRA_See_me_shine_national
      + d2.MYNTRA_Serum_national
      + d2.MYNTRA_Shine_forever_national
      + d2.MYNTRA_Shiner_national
      + d2.MYNTRA_Sindoor_national
      + d2.MYNTRA_Stay_forever_national
      + d2.MYNTRA_Stay_with_me_national
      + d2.MYNTRA_Sucker_national
      + d2.MYNTRA_Toner_national
      + d2.MYNTRA_Tools_and_accessories_national
      + d2.MYNTRA_You_are_blushing_national
      + d2.MYNTRA_You_are_glowing_national
      + d2.MYNTRA_others_unmapped_national
  , 0) AS MYNTRA_other_national,

  

    COALESCE(d2.NYKAA_Fragrances_national, 0) AS NYKAA_Fragrances_national,
    COALESCE(d2.NYKAA_Midnight_national, 0) AS NYKAA_Midnight_national,
    COALESCE(d2.NYKAA_Cover_up_national, 0) AS NYKAA_Cover_up_national,
    COALESCE(d2.NYKAA_princess_national, 0) AS NYKAA_princess_national,
    COALESCE(d2.NYKAA_Sunscreen_national, 0) AS NYKAA_Sunscreen_national,
    COALESCE(d2.NYKAA_Nail_paint_national, 0) AS NYKAA_Nail_paint_national,
    COALESCE(d2.NYKAA_Matte_lipstick_national, 0) AS NYKAA_Matte_lipstick_national,
    COALESCE(d2.NYKAA_Kajal_national, 0) AS NYKAA_Kajal_national,
    COALESCE(d2.NYKAA_Everyday_national, 0) AS NYKAA_Everyday_national,
    COALESCE(d2.NYKAA_Frizz_free_national, 0) AS NYKAA_Frizz_free_national,
    COALESCE(d2.NYKAA_Lumi_glow_national, 0) AS NYKAA_Lumi_glow_national,
    COALESCE(d2.NYKAA_Madness_national, 0) AS NYKAA_Madness_national,
    COALESCE(d2.NYKAA_Matte_liquid_national, 0) AS NYKAA_Matte_liquid_national,
    COALESCE(d2.NYKAA_Bollywood_filter_national, 0) AS NYKAA_Bollywood_filter_national,
    COALESCE(d2.NYKAA_Eyeliner_national, 0) AS NYKAA_Eyeliner_national,
    COALESCE(d2.NYKAA_Mascara_national, 0) AS NYKAA_Mascara_national,
    COALESCE(d2.NYKAA_Tip_tip_national, 0) AS NYKAA_Tip_tip_national,
    COALESCE(d2.NYKAA_Pro_hd_national, 0) AS NYKAA_Pro_hd_national,
    COALESCE(d2.NYKAA_Face_base_national, 0) AS NYKAA_Face_base_national,
    COALESCE(d2.NYKAA_Makeup_national, 0) AS NYKAA_Makeup_national,
    COALESCE(d2.NYKAA_Glam_national, 0) AS NYKAA_Glam_national,

      COALESCE(
        d2.NYKAA_blush_national
      + d2.NYKAA_Body_mist_national
      + d2.NYKAA_Bollywood_national
      + d2.NYKAA_Brushes_national
      + d2.NYKAA_Color_fix_national
      + d2.NYKAA_Combo_national
      + d2.NYKAA_Combos_national
      + d2.NYKAA_Creme_national
      + d2.NYKAA_Everstay_national
      + d2.NYKAA_Everyday_face_bright_national
      + d2.NYKAA_Eye_stick_national
      + d2.NYKAA_Eyebrow_national
      + d2.NYKAA_Eyelashes_national
      + d2.NYKAA_Eyeshadow_national
      + d2.NYKAA_Fab_5_national
      + d2.NYKAA_Fab_bullet_national
      + d2.NYKAA_Face_cream_national
      + d2.NYKAA_Face_gloss_national
      + d2.NYKAA_Face_mist_national
      + d2.NYKAA_Fearless_national
      + d2.NYKAA_Glitterish_national
      + d2.NYKAA_H2O_Hydrating_national
      + d2.NYKAA_Highlighter_cream_national
      + d2.NYKAA_Lip_Drip_national
      + d2.NYKAA_Lip_Gloss_national
      + d2.NYKAA_Lip_liner_national
      + d2.NYKAA_Lipstick_national
      + d2.NYKAA_Liquid_Lipstick_national
      + d2.NYKAA_Look_Makeup_national
      + d2.NYKAA_Mask_national
      + d2.NYKAA_Matcha_national
      + d2.NYKAA_Tinted_moisturiser_national
      + d2.NYKAA_PALMONAS_national
      + d2.NYKAA_Pink_therapy_national
      + d2.NYKAA_Prime_matte_national
      + d2.NYKAA_Primer_national
      + d2.NYKAA_Pro_national
      + d2.NYKAA_See_me_shine_national
      + d2.NYKAA_Serum_national
      + d2.NYKAA_Shine_forever_national
      + d2.NYKAA_Shiner_national
      + d2.NYKAA_Sindoor_national
      + d2.NYKAA_Stay_forever_national
      + d2.NYKAA_Stay_with_me_national
      + d2.NYKAA_Sucker_national
      + d2.NYKAA_Toner_national
      + d2.NYKAA_Tools_and_accessories_national
      + d2.NYKAA_You_are_blushing_national
      + d2.NYKAA_You_are_glowing_national
      + d2.NYKAA_others_unmapped_national
  , 0) AS NYKAA_other_national,

  

    COALESCE(d2.OTHER_B2C_Fragrances_national, 0) AS OTHER_B2C_Fragrances_national,
    COALESCE(d2.OTHER_B2C_Midnight_national, 0) AS OTHER_B2C_Midnight_national,
    COALESCE(d2.OTHER_B2C_Cover_up_national, 0) AS OTHER_B2C_Cover_up_national,
    COALESCE(d2.OTHER_B2C_princess_national, 0) AS OTHER_B2C_princess_national,
    COALESCE(d2.OTHER_B2C_Sunscreen_national, 0) AS OTHER_B2C_Sunscreen_national,
    COALESCE(d2.OTHER_B2C_Nail_paint_national, 0) AS OTHER_B2C_Nail_paint_national,
    COALESCE(d2.OTHER_B2C_Matte_lipstick_national, 0) AS OTHER_B2C_Matte_lipstick_national,
    COALESCE(d2.OTHER_B2C_Kajal_national, 0) AS OTHER_B2C_Kajal_national,
    COALESCE(d2.OTHER_B2C_Everyday_national, 0) AS OTHER_B2C_Everyday_national,
    COALESCE(d2.OTHER_B2C_Frizz_free_national, 0) AS OTHER_B2C_Frizz_free_national,
    COALESCE(d2.OTHER_B2C_Lumi_glow_national, 0) AS OTHER_B2C_Lumi_glow_national,
    COALESCE(d2.OTHER_B2C_Madness_national, 0) AS OTHER_B2C_Madness_national,
    COALESCE(d2.OTHER_B2C_Matte_liquid_national, 0) AS OTHER_B2C_Matte_liquid_national,
    COALESCE(d2.OTHER_B2C_Bollywood_filter_national, 0) AS OTHER_B2C_Bollywood_filter_national,
    COALESCE(d2.OTHER_B2C_Eyeliner_national, 0) AS OTHER_B2C_Eyeliner_national,
    COALESCE(d2.OTHER_B2C_Mascara_national, 0) AS OTHER_B2C_Mascara_national,
    COALESCE(d2.OTHER_B2C_Tip_tip_national, 0) AS OTHER_B2C_Tip_tip_national,
    COALESCE(d2.OTHER_B2C_Pro_hd_national, 0) AS OTHER_B2C_Pro_hd_national,
    COALESCE(d2.OTHER_B2C_Face_base_national, 0) AS OTHER_B2C_Face_base_national,
    COALESCE(d2.OTHER_B2C_Makeup_national, 0) AS OTHER_B2C_Makeup_national,
    COALESCE(d2.OTHER_B2C_Glam_national, 0) AS OTHER_B2C_Glam_national,

      COALESCE(
        d2.OTHER_B2C_blush_national
      + d2.OTHER_B2C_Body_mist_national
      + d2.OTHER_B2C_Bollywood_national
      + d2.OTHER_B2C_Brushes_national
      + d2.OTHER_B2C_Color_fix_national
      + d2.OTHER_B2C_Combo_national
      + d2.OTHER_B2C_Combos_national
      + d2.OTHER_B2C_Creme_national
      + d2.OTHER_B2C_Everstay_national
      + d2.OTHER_B2C_Everyday_face_bright_national
      + d2.OTHER_B2C_Eye_stick_national
      + d2.OTHER_B2C_Eyebrow_national
      + d2.OTHER_B2C_Eyelashes_national
      + d2.OTHER_B2C_Eyeshadow_national
      + d2.OTHER_B2C_Fab_5_national
      + d2.OTHER_B2C_Fab_bullet_national
      + d2.OTHER_B2C_Face_cream_national
      + d2.OTHER_B2C_Face_gloss_national
      + d2.OTHER_B2C_Face_mist_national
      + d2.OTHER_B2C_Fearless_national
      + d2.OTHER_B2C_Glitterish_national
      + d2.OTHER_B2C_H2O_Hydrating_national
      + d2.OTHER_B2C_Highlighter_cream_national
      + d2.OTHER_B2C_Lip_Drip_national
      + d2.OTHER_B2C_Lip_Gloss_national
      + d2.OTHER_B2C_Lip_liner_national
      + d2.OTHER_B2C_Lipstick_national
      + d2.OTHER_B2C_Liquid_Lipstick_national
      + d2.OTHER_B2C_Look_Makeup_national
      + d2.OTHER_B2C_Mask_national
      + d2.OTHER_B2C_Matcha_national
      + d2.OTHER_B2C_Tinted_moisturiser_national
      + d2.OTHER_B2C_PALMONAS_national
      + d2.OTHER_B2C_Pink_therapy_national
      + d2.OTHER_B2C_Prime_matte_national
      + d2.OTHER_B2C_Primer_national
      + d2.OTHER_B2C_Pro_national
      + d2.OTHER_B2C_See_me_shine_national
      + d2.OTHER_B2C_Serum_national
      + d2.OTHER_B2C_Shine_forever_national
      + d2.OTHER_B2C_Shiner_national
      + d2.OTHER_B2C_Sindoor_national
      + d2.OTHER_B2C_Stay_forever_national
      + d2.OTHER_B2C_Stay_with_me_national
      + d2.OTHER_B2C_Sucker_national
      + d2.OTHER_B2C_Toner_national
      + d2.OTHER_B2C_Tools_and_accessories_national
      + d2.OTHER_B2C_You_are_blushing_national
      + d2.OTHER_B2C_You_are_glowing_national
      + d2.OTHER_B2C_others_unmapped_national
  , 0) AS OTHER_B2C_other_national,

  

    COALESCE(d2.PURPLLE_Fragrances_national, 0) AS PURPLLE_Fragrances_national,
    COALESCE(d2.PURPLLE_Midnight_national, 0) AS PURPLLE_Midnight_national,
    COALESCE(d2.PURPLLE_Cover_up_national, 0) AS PURPLLE_Cover_up_national,
    COALESCE(d2.PURPLLE_princess_national, 0) AS PURPLLE_princess_national,
    COALESCE(d2.PURPLLE_Sunscreen_national, 0) AS PURPLLE_Sunscreen_national,
    COALESCE(d2.PURPLLE_Nail_paint_national, 0) AS PURPLLE_Nail_paint_national,
    COALESCE(d2.PURPLLE_Matte_lipstick_national, 0) AS PURPLLE_Matte_lipstick_national,
    COALESCE(d2.PURPLLE_Kajal_national, 0) AS PURPLLE_Kajal_national,
    COALESCE(d2.PURPLLE_Everyday_national, 0) AS PURPLLE_Everyday_national,
    COALESCE(d2.PURPLLE_Frizz_free_national, 0) AS PURPLLE_Frizz_free_national,
    COALESCE(d2.PURPLLE_Lumi_glow_national, 0) AS PURPLLE_Lumi_glow_national,
    COALESCE(d2.PURPLLE_Madness_national, 0) AS PURPLLE_Madness_national,
    COALESCE(d2.PURPLLE_Matte_liquid_national, 0) AS PURPLLE_Matte_liquid_national,
    COALESCE(d2.PURPLLE_Bollywood_filter_national, 0) AS PURPLLE_Bollywood_filter_national,
    COALESCE(d2.PURPLLE_Eyeliner_national, 0) AS PURPLLE_Eyeliner_national,
    COALESCE(d2.PURPLLE_Mascara_national, 0) AS PURPLLE_Mascara_national,
    COALESCE(d2.PURPLLE_Tip_tip_national, 0) AS PURPLLE_Tip_tip_national,
    COALESCE(d2.PURPLLE_Pro_hd_national, 0) AS PURPLLE_Pro_hd_national,
    COALESCE(d2.PURPLLE_Face_base_national, 0) AS PURPLLE_Face_base_national,
    COALESCE(d2.PURPLLE_Makeup_national, 0) AS PURPLLE_Makeup_national,
    COALESCE(d2.PURPLLE_Glam_national, 0) AS PURPLLE_Glam_national,

      COALESCE(
        d2.PURPLLE_blush_national
      + d2.PURPLLE_Body_mist_national
      + d2.PURPLLE_Bollywood_national
      + d2.PURPLLE_Brushes_national
      + d2.PURPLLE_Color_fix_national
      + d2.PURPLLE_Combo_national
      + d2.PURPLLE_Combos_national
      + d2.PURPLLE_Creme_national
      + d2.PURPLLE_Everstay_national
      + d2.PURPLLE_Everyday_face_bright_national
      + d2.PURPLLE_Eye_stick_national
      + d2.PURPLLE_Eyebrow_national
      + d2.PURPLLE_Eyelashes_national
      + d2.PURPLLE_Eyeshadow_national
      + d2.PURPLLE_Fab_5_national
      + d2.PURPLLE_Fab_bullet_national
      + d2.PURPLLE_Face_cream_national
      + d2.PURPLLE_Face_gloss_national
      + d2.PURPLLE_Face_mist_national
      + d2.PURPLLE_Fearless_national
      + d2.PURPLLE_Glitterish_national
      + d2.PURPLLE_H2O_Hydrating_national
      + d2.PURPLLE_Highlighter_cream_national
      + d2.PURPLLE_Lip_Drip_national
      + d2.PURPLLE_Lip_Gloss_national
      + d2.PURPLLE_Lip_liner_national
      + d2.PURPLLE_Lipstick_national
      + d2.PURPLLE_Liquid_Lipstick_national
      + d2.PURPLLE_Look_Makeup_national
      + d2.PURPLLE_Mask_national
      + d2.PURPLLE_Matcha_national
      + d2.PURPLLE_Tinted_moisturiser_national
      + d2.PURPLLE_PALMONAS_national
      + d2.PURPLLE_Pink_therapy_national
      + d2.PURPLLE_Prime_matte_national
      + d2.PURPLLE_Primer_national
      + d2.PURPLLE_Pro_national
      + d2.PURPLLE_See_me_shine_national
      + d2.PURPLLE_Serum_national
      + d2.PURPLLE_Shine_forever_national
      + d2.PURPLLE_Shiner_national
      + d2.PURPLLE_Sindoor_national
      + d2.PURPLLE_Stay_forever_national
      + d2.PURPLLE_Stay_with_me_national
      + d2.PURPLLE_Sucker_national
      + d2.PURPLLE_Toner_national
      + d2.PURPLLE_Tools_and_accessories_national
      + d2.PURPLLE_You_are_blushing_national
      + d2.PURPLLE_You_are_glowing_national
      + d2.PURPLLE_others_unmapped_national
  , 0) AS PURPLLE_other_national,

  

    COALESCE(d2.RELIANCE_Fragrances_national, 0) AS RELIANCE_Fragrances_national,
    COALESCE(d2.RELIANCE_Midnight_national, 0) AS RELIANCE_Midnight_national,
    COALESCE(d2.RELIANCE_Cover_up_national, 0) AS RELIANCE_Cover_up_national,
    COALESCE(d2.RELIANCE_princess_national, 0) AS RELIANCE_princess_national,
    COALESCE(d2.RELIANCE_Sunscreen_national, 0) AS RELIANCE_Sunscreen_national,
    COALESCE(d2.RELIANCE_Nail_paint_national, 0) AS RELIANCE_Nail_paint_national,
    COALESCE(d2.RELIANCE_Matte_lipstick_national, 0) AS RELIANCE_Matte_lipstick_national,
    COALESCE(d2.RELIANCE_Kajal_national, 0) AS RELIANCE_Kajal_national,
    COALESCE(d2.RELIANCE_Everyday_national, 0) AS RELIANCE_Everyday_national,
    COALESCE(d2.RELIANCE_Frizz_free_national, 0) AS RELIANCE_Frizz_free_national,
    COALESCE(d2.RELIANCE_Lumi_glow_national, 0) AS RELIANCE_Lumi_glow_national,
    COALESCE(d2.RELIANCE_Madness_national, 0) AS RELIANCE_Madness_national,
    COALESCE(d2.RELIANCE_Matte_liquid_national, 0) AS RELIANCE_Matte_liquid_national,
    COALESCE(d2.RELIANCE_Bollywood_filter_national, 0) AS RELIANCE_Bollywood_filter_national,
    COALESCE(d2.RELIANCE_Eyeliner_national, 0) AS RELIANCE_Eyeliner_national,
    COALESCE(d2.RELIANCE_Mascara_national, 0) AS RELIANCE_Mascara_national,
    COALESCE(d2.RELIANCE_Tip_tip_national, 0) AS RELIANCE_Tip_tip_national,
    COALESCE(d2.RELIANCE_Pro_hd_national, 0) AS RELIANCE_Pro_hd_national,
    COALESCE(d2.RELIANCE_Face_base_national, 0) AS RELIANCE_Face_base_national,
    COALESCE(d2.RELIANCE_Makeup_national, 0) AS RELIANCE_Makeup_national,
    COALESCE(d2.RELIANCE_Glam_national, 0) AS RELIANCE_Glam_national,

      COALESCE(
        d2.RELIANCE_blush_national
      + d2.RELIANCE_Body_mist_national
      + d2.RELIANCE_Bollywood_national
      + d2.RELIANCE_Brushes_national
      + d2.RELIANCE_Color_fix_national
      + d2.RELIANCE_Combo_national
      + d2.RELIANCE_Combos_national
      + d2.RELIANCE_Creme_national
      + d2.RELIANCE_Everstay_national
      + d2.RELIANCE_Everyday_face_bright_national
      + d2.RELIANCE_Eye_stick_national
      + d2.RELIANCE_Eyebrow_national
      + d2.RELIANCE_Eyelashes_national
      + d2.RELIANCE_Eyeshadow_national
      + d2.RELIANCE_Fab_5_national
      + d2.RELIANCE_Fab_bullet_national
      + d2.RELIANCE_Face_cream_national
      + d2.RELIANCE_Face_gloss_national
      + d2.RELIANCE_Face_mist_national
      + d2.RELIANCE_Fearless_national
      + d2.RELIANCE_Glitterish_national
      + d2.RELIANCE_H2O_Hydrating_national
      + d2.RELIANCE_Highlighter_cream_national
      + d2.RELIANCE_Lip_Drip_national
      + d2.RELIANCE_Lip_Gloss_national
      + d2.RELIANCE_Lip_liner_national
      + d2.RELIANCE_Lipstick_national
      + d2.RELIANCE_Liquid_Lipstick_national
      + d2.RELIANCE_Look_Makeup_national
      + d2.RELIANCE_Mask_national
      + d2.RELIANCE_Matcha_national
      + d2.RELIANCE_Tinted_moisturiser_national
      + d2.RELIANCE_PALMONAS_national
      + d2.RELIANCE_Pink_therapy_national
      + d2.RELIANCE_Prime_matte_national
      + d2.RELIANCE_Primer_national
      + d2.RELIANCE_Pro_national
      + d2.RELIANCE_See_me_shine_national
      + d2.RELIANCE_Serum_national
      + d2.RELIANCE_Shine_forever_national
      + d2.RELIANCE_Shiner_national
      + d2.RELIANCE_Sindoor_national
      + d2.RELIANCE_Stay_forever_national
      + d2.RELIANCE_Stay_with_me_national
      + d2.RELIANCE_Sucker_national
      + d2.RELIANCE_Toner_national
      + d2.RELIANCE_Tools_and_accessories_national
      + d2.RELIANCE_You_are_blushing_national
      + d2.RELIANCE_You_are_glowing_national
      + d2.RELIANCE_others_unmapped_national
  , 0) AS RELIANCE_other_national,

  

    COALESCE(d2.SWIGGY_Fragrances_national, 0) AS SWIGGY_Fragrances_national,
    COALESCE(d2.SWIGGY_Midnight_national, 0) AS SWIGGY_Midnight_national,
    COALESCE(d2.SWIGGY_Cover_up_national, 0) AS SWIGGY_Cover_up_national,
    COALESCE(d2.SWIGGY_princess_national, 0) AS SWIGGY_princess_national,
    COALESCE(d2.SWIGGY_Sunscreen_national, 0) AS SWIGGY_Sunscreen_national,
    COALESCE(d2.SWIGGY_Nail_paint_national, 0) AS SWIGGY_Nail_paint_national,
    COALESCE(d2.SWIGGY_Matte_lipstick_national, 0) AS SWIGGY_Matte_lipstick_national,
    COALESCE(d2.SWIGGY_Kajal_national, 0) AS SWIGGY_Kajal_national,
    COALESCE(d2.SWIGGY_Everyday_national, 0) AS SWIGGY_Everyday_national,
    COALESCE(d2.SWIGGY_Frizz_free_national, 0) AS SWIGGY_Frizz_free_national,
    COALESCE(d2.SWIGGY_Lumi_glow_national, 0) AS SWIGGY_Lumi_glow_national,
    COALESCE(d2.SWIGGY_Madness_national, 0) AS SWIGGY_Madness_national,
    COALESCE(d2.SWIGGY_Matte_liquid_national, 0) AS SWIGGY_Matte_liquid_national,
    COALESCE(d2.SWIGGY_Bollywood_filter_national, 0) AS SWIGGY_Bollywood_filter_national,
    COALESCE(d2.SWIGGY_Eyeliner_national, 0) AS SWIGGY_Eyeliner_national,
    COALESCE(d2.SWIGGY_Mascara_national, 0) AS SWIGGY_Mascara_national,
    COALESCE(d2.SWIGGY_Tip_tip_national, 0) AS SWIGGY_Tip_tip_national,
    COALESCE(d2.SWIGGY_Pro_hd_national, 0) AS SWIGGY_Pro_hd_national,
    COALESCE(d2.SWIGGY_Face_base_national, 0) AS SWIGGY_Face_base_national,
    COALESCE(d2.SWIGGY_Makeup_national, 0) AS SWIGGY_Makeup_national,
    COALESCE(d2.SWIGGY_Glam_national, 0) AS SWIGGY_Glam_national,

      COALESCE(
        d2.SWIGGY_blush_national
      + d2.SWIGGY_Body_mist_national
      + d2.SWIGGY_Bollywood_national
      + d2.SWIGGY_Brushes_national
      + d2.SWIGGY_Color_fix_national
      + d2.SWIGGY_Combo_national
      + d2.SWIGGY_Combos_national
      + d2.SWIGGY_Creme_national
      + d2.SWIGGY_Everstay_national
      + d2.SWIGGY_Everyday_face_bright_national
      + d2.SWIGGY_Eye_stick_national
      + d2.SWIGGY_Eyebrow_national
      + d2.SWIGGY_Eyelashes_national
      + d2.SWIGGY_Eyeshadow_national
      + d2.SWIGGY_Fab_5_national
      + d2.SWIGGY_Fab_bullet_national
      + d2.SWIGGY_Face_cream_national
      + d2.SWIGGY_Face_gloss_national
      + d2.SWIGGY_Face_mist_national
      + d2.SWIGGY_Fearless_national
      + d2.SWIGGY_Glitterish_national
      + d2.SWIGGY_H2O_Hydrating_national
      + d2.SWIGGY_Highlighter_cream_national
      + d2.SWIGGY_Lip_Drip_national
      + d2.SWIGGY_Lip_Gloss_national
      + d2.SWIGGY_Lip_liner_national
      + d2.SWIGGY_Lipstick_national
      + d2.SWIGGY_Liquid_Lipstick_national
      + d2.SWIGGY_Look_Makeup_national
      + d2.SWIGGY_Mask_national
      + d2.SWIGGY_Matcha_national
      + d2.SWIGGY_Tinted_moisturiser_national
      + d2.SWIGGY_PALMONAS_national
      + d2.SWIGGY_Pink_therapy_national
      + d2.SWIGGY_Prime_matte_national
      + d2.SWIGGY_Primer_national
      + d2.SWIGGY_Pro_national
      + d2.SWIGGY_See_me_shine_national
      + d2.SWIGGY_Serum_national
      + d2.SWIGGY_Shine_forever_national
      + d2.SWIGGY_Shiner_national
      + d2.SWIGGY_Sindoor_national
      + d2.SWIGGY_Stay_forever_national
      + d2.SWIGGY_Stay_with_me_national
      + d2.SWIGGY_Sucker_national
      + d2.SWIGGY_Toner_national
      + d2.SWIGGY_Tools_and_accessories_national
      + d2.SWIGGY_You_are_blushing_national
      + d2.SWIGGY_You_are_glowing_national
      + d2.SWIGGY_others_unmapped_national
  , 0) AS SWIGGY_other_national,

  

    COALESCE(d2.WEBSITE_Fragrances_national, 0) AS WEBSITE_Fragrances_national,
    COALESCE(d2.WEBSITE_Midnight_national, 0) AS WEBSITE_Midnight_national,
    COALESCE(d2.WEBSITE_Cover_up_national, 0) AS WEBSITE_Cover_up_national,
    COALESCE(d2.WEBSITE_princess_national, 0) AS WEBSITE_princess_national,
    COALESCE(d2.WEBSITE_Sunscreen_national, 0) AS WEBSITE_Sunscreen_national,
    COALESCE(d2.WEBSITE_Nail_paint_national, 0) AS WEBSITE_Nail_paint_national,
    COALESCE(d2.WEBSITE_Matte_lipstick_national, 0) AS WEBSITE_Matte_lipstick_national,
    COALESCE(d2.WEBSITE_Kajal_national, 0) AS WEBSITE_Kajal_national,
    COALESCE(d2.WEBSITE_Everyday_national, 0) AS WEBSITE_Everyday_national,
    COALESCE(d2.WEBSITE_Frizz_free_national, 0) AS WEBSITE_Frizz_free_national,
    COALESCE(d2.WEBSITE_Lumi_glow_national, 0) AS WEBSITE_Lumi_glow_national,
    COALESCE(d2.WEBSITE_Madness_national, 0) AS WEBSITE_Madness_national,
    COALESCE(d2.WEBSITE_Matte_liquid_national, 0) AS WEBSITE_Matte_liquid_national,
    COALESCE(d2.WEBSITE_Bollywood_filter_national, 0) AS WEBSITE_Bollywood_filter_national,
    COALESCE(d2.WEBSITE_Eyeliner_national, 0) AS WEBSITE_Eyeliner_national,
    COALESCE(d2.WEBSITE_Mascara_national, 0) AS WEBSITE_Mascara_national,
    COALESCE(d2.WEBSITE_Tip_tip_national, 0) AS WEBSITE_Tip_tip_national,
    COALESCE(d2.WEBSITE_Pro_hd_national, 0) AS WEBSITE_Pro_hd_national,
    COALESCE(d2.WEBSITE_Face_base_national, 0) AS WEBSITE_Face_base_national,
    COALESCE(d2.WEBSITE_Makeup_national, 0) AS WEBSITE_Makeup_national,
    COALESCE(d2.WEBSITE_Glam_national, 0) AS WEBSITE_Glam_national,

      COALESCE(
        d2.WEBSITE_blush_national
      + d2.WEBSITE_Body_mist_national
      + d2.WEBSITE_Bollywood_national
      + d2.WEBSITE_Brushes_national
      + d2.WEBSITE_Color_fix_national
      + d2.WEBSITE_Combo_national
      + d2.WEBSITE_Combos_national
      + d2.WEBSITE_Creme_national
      + d2.WEBSITE_Everstay_national
      + d2.WEBSITE_Everyday_face_bright_national
      + d2.WEBSITE_Eye_stick_national
      + d2.WEBSITE_Eyebrow_national
      + d2.WEBSITE_Eyelashes_national
      + d2.WEBSITE_Eyeshadow_national
      + d2.WEBSITE_Fab_5_national
      + d2.WEBSITE_Fab_bullet_national
      + d2.WEBSITE_Face_cream_national
      + d2.WEBSITE_Face_gloss_national
      + d2.WEBSITE_Face_mist_national
      + d2.WEBSITE_Fearless_national
      + d2.WEBSITE_Glitterish_national
      + d2.WEBSITE_H2O_Hydrating_national
      + d2.WEBSITE_Highlighter_cream_national
      + d2.WEBSITE_Lip_Drip_national
      + d2.WEBSITE_Lip_Gloss_national
      + d2.WEBSITE_Lip_liner_national
      + d2.WEBSITE_Lipstick_national
      + d2.WEBSITE_Liquid_Lipstick_national
      + d2.WEBSITE_Look_Makeup_national
      + d2.WEBSITE_Mask_national
      + d2.WEBSITE_Matcha_national
      + d2.WEBSITE_Tinted_moisturiser_national
      + d2.WEBSITE_PALMONAS_national
      + d2.WEBSITE_Pink_therapy_national
      + d2.WEBSITE_Prime_matte_national
      + d2.WEBSITE_Primer_national
      + d2.WEBSITE_Pro_national
      + d2.WEBSITE_See_me_shine_national
      + d2.WEBSITE_Serum_national
      + d2.WEBSITE_Shine_forever_national
      + d2.WEBSITE_Shiner_national
      + d2.WEBSITE_Sindoor_national
      + d2.WEBSITE_Stay_forever_national
      + d2.WEBSITE_Stay_with_me_national
      + d2.WEBSITE_Sucker_national
      + d2.WEBSITE_Toner_national
      + d2.WEBSITE_Tools_and_accessories_national
      + d2.WEBSITE_You_are_blushing_national
      + d2.WEBSITE_You_are_glowing_national
      + d2.WEBSITE_others_unmapped_national
  , 0) AS WEBSITE_other_national,

  

    COALESCE(d2.ZEPTO_Fragrances_national, 0) AS ZEPTO_Fragrances_national,
    COALESCE(d2.ZEPTO_Midnight_national, 0) AS ZEPTO_Midnight_national,
    COALESCE(d2.ZEPTO_Cover_up_national, 0) AS ZEPTO_Cover_up_national,
    COALESCE(d2.ZEPTO_princess_national, 0) AS ZEPTO_princess_national,
    COALESCE(d2.ZEPTO_Sunscreen_national, 0) AS ZEPTO_Sunscreen_national,
    COALESCE(d2.ZEPTO_Nail_paint_national, 0) AS ZEPTO_Nail_paint_national,
    COALESCE(d2.ZEPTO_Matte_lipstick_national, 0) AS ZEPTO_Matte_lipstick_national,
    COALESCE(d2.ZEPTO_Kajal_national, 0) AS ZEPTO_Kajal_national,
    COALESCE(d2.ZEPTO_Everyday_national, 0) AS ZEPTO_Everyday_national,
    COALESCE(d2.ZEPTO_Frizz_free_national, 0) AS ZEPTO_Frizz_free_national,
    COALESCE(d2.ZEPTO_Lumi_glow_national, 0) AS ZEPTO_Lumi_glow_national,
    COALESCE(d2.ZEPTO_Madness_national, 0) AS ZEPTO_Madness_national,
    COALESCE(d2.ZEPTO_Matte_liquid_national, 0) AS ZEPTO_Matte_liquid_national,
    COALESCE(d2.ZEPTO_Bollywood_filter_national, 0) AS ZEPTO_Bollywood_filter_national,
    COALESCE(d2.ZEPTO_Eyeliner_national, 0) AS ZEPTO_Eyeliner_national,
    COALESCE(d2.ZEPTO_Mascara_national, 0) AS ZEPTO_Mascara_national,
    COALESCE(d2.ZEPTO_Tip_tip_national, 0) AS ZEPTO_Tip_tip_national,
    COALESCE(d2.ZEPTO_Pro_hd_national, 0) AS ZEPTO_Pro_hd_national,
    COALESCE(d2.ZEPTO_Face_base_national, 0) AS ZEPTO_Face_base_national,
    COALESCE(d2.ZEPTO_Makeup_national, 0) AS ZEPTO_Makeup_national,
    COALESCE(d2.ZEPTO_Glam_national, 0) AS ZEPTO_Glam_national,

      COALESCE(
        d2.ZEPTO_blush_national
      + d2.ZEPTO_Body_mist_national
      + d2.ZEPTO_Bollywood_national
      + d2.ZEPTO_Brushes_national
      + d2.ZEPTO_Color_fix_national
      + d2.ZEPTO_Combo_national
      + d2.ZEPTO_Combos_national
      + d2.ZEPTO_Creme_national
      + d2.ZEPTO_Everstay_national
      + d2.ZEPTO_Everyday_face_bright_national
      + d2.ZEPTO_Eye_stick_national
      + d2.ZEPTO_Eyebrow_national
      + d2.ZEPTO_Eyelashes_national
      + d2.ZEPTO_Eyeshadow_national
      + d2.ZEPTO_Fab_5_national
      + d2.ZEPTO_Fab_bullet_national
      + d2.ZEPTO_Face_cream_national
      + d2.ZEPTO_Face_gloss_national
      + d2.ZEPTO_Face_mist_national
      + d2.ZEPTO_Fearless_national
      + d2.ZEPTO_Glitterish_national
      + d2.ZEPTO_H2O_Hydrating_national
      + d2.ZEPTO_Highlighter_cream_national
      + d2.ZEPTO_Lip_Drip_national
      + d2.ZEPTO_Lip_Gloss_national
      + d2.ZEPTO_Lip_liner_national
      + d2.ZEPTO_Lipstick_national
      + d2.ZEPTO_Liquid_Lipstick_national
      + d2.ZEPTO_Look_Makeup_national
      + d2.ZEPTO_Mask_national
      + d2.ZEPTO_Matcha_national
      + d2.ZEPTO_Tinted_moisturiser_national
      + d2.ZEPTO_PALMONAS_national
      + d2.ZEPTO_Pink_therapy_national
      + d2.ZEPTO_Prime_matte_national
      + d2.ZEPTO_Primer_national
      + d2.ZEPTO_Pro_national
      + d2.ZEPTO_See_me_shine_national
      + d2.ZEPTO_Serum_national
      + d2.ZEPTO_Shine_forever_national
      + d2.ZEPTO_Shiner_national
      + d2.ZEPTO_Sindoor_national
      + d2.ZEPTO_Stay_forever_national
      + d2.ZEPTO_Stay_with_me_national
      + d2.ZEPTO_Sucker_national
      + d2.ZEPTO_Toner_national
      + d2.ZEPTO_Tools_and_accessories_national
      + d2.ZEPTO_You_are_blushing_national
      + d2.ZEPTO_You_are_glowing_national
      + d2.ZEPTO_others_unmapped_national
  , 0) AS ZEPTO_other_national,

  COALESCE(
      d2.AMAZON_Fragrances_national
    + d2.AMAZON_Midnight_national
    + d2.AMAZON_Cover_up_national
    + d2.AMAZON_princess_national
    + d2.AMAZON_Sunscreen_national
    + d2.AMAZON_Nail_paint_national
    + d2.AMAZON_Matte_lipstick_national
    + d2.AMAZON_Kajal_national
    + d2.AMAZON_Everyday_national
    + d2.AMAZON_Frizz_free_national
    + d2.AMAZON_Lumi_glow_national
    + d2.AMAZON_Madness_national
    + d2.AMAZON_Matte_liquid_national
    + d2.AMAZON_Bollywood_filter_national
    + d2.AMAZON_Eyeliner_national
    + d2.AMAZON_Mascara_national
    + d2.AMAZON_Tip_tip_national
    + d2.AMAZON_Pro_hd_national
    + d2.AMAZON_Face_base_national
    + d2.AMAZON_Makeup_national
    + d2.AMAZON_Glam_national

    + d2.AMAZON_blush_national
    + d2.AMAZON_Body_mist_national
    + d2.AMAZON_Bollywood_national
    + d2.AMAZON_Brushes_national
    + d2.AMAZON_Color_fix_national
    + d2.AMAZON_Combo_national
    + d2.AMAZON_Combos_national
    + d2.AMAZON_Creme_national
    + d2.AMAZON_Everstay_national
    + d2.AMAZON_Everyday_face_bright_national
    + d2.AMAZON_Eye_stick_national
    + d2.AMAZON_Eyebrow_national
    + d2.AMAZON_Eyelashes_national
    + d2.AMAZON_Eyeshadow_national
    + d2.AMAZON_Fab_5_national
    + d2.AMAZON_Fab_bullet_national
    + d2.AMAZON_Face_cream_national
    + d2.AMAZON_Face_gloss_national
    + d2.AMAZON_Face_mist_national
    + d2.AMAZON_Fearless_national
    + d2.AMAZON_Glitterish_national
    + d2.AMAZON_H2O_Hydrating_national
    + d2.AMAZON_Highlighter_cream_national
    + d2.AMAZON_Lip_Drip_national
    + d2.AMAZON_Lip_Gloss_national
    + d2.AMAZON_Lip_liner_national
    + d2.AMAZON_Lipstick_national
    + d2.AMAZON_Liquid_Lipstick_national
    + d2.AMAZON_Look_Makeup_national
    + d2.AMAZON_Mask_national
    + d2.AMAZON_Matcha_national
    + d2.AMAZON_Tinted_moisturiser_national
    + d2.AMAZON_PALMONAS_national
    + d2.AMAZON_Pink_therapy_national
    + d2.AMAZON_Prime_matte_national
    + d2.AMAZON_Primer_national
    + d2.AMAZON_Pro_national
    + d2.AMAZON_See_me_shine_national
    + d2.AMAZON_Serum_national
    + d2.AMAZON_Shine_forever_national
    + d2.AMAZON_Shiner_national
    + d2.AMAZON_Sindoor_national
    + d2.AMAZON_Stay_forever_national
    + d2.AMAZON_Stay_with_me_national
    + d2.AMAZON_Sucker_national
    + d2.AMAZON_Toner_national
    + d2.AMAZON_Tools_and_accessories_national
    + d2.AMAZON_You_are_blushing_national
    + d2.AMAZON_You_are_glowing_national
    + d2.AMAZON_others_unmapped_national
,0) AS AMAZON_all_national,

COALESCE(
    d2.BIGBASKET_Fragrances_national +
    d2.BIGBASKET_Midnight_national +
    d2.BIGBASKET_Cover_up_national +
    d2.BIGBASKET_princess_national +
    d2.BIGBASKET_Sunscreen_national +
    d2.BIGBASKET_Nail_paint_national +
    d2.BIGBASKET_Matte_lipstick_national +
    d2.BIGBASKET_Kajal_national +
    d2.BIGBASKET_Everyday_national +
    d2.BIGBASKET_Frizz_free_national +
    d2.BIGBASKET_Lumi_glow_national +
    d2.BIGBASKET_Madness_national +
    d2.BIGBASKET_Matte_liquid_national +
    d2.BIGBASKET_Bollywood_filter_national +
    d2.BIGBASKET_Eyeliner_national +
    d2.BIGBASKET_Mascara_national +
    d2.BIGBASKET_Tip_tip_national +
    d2.BIGBASKET_Pro_hd_national +
    d2.BIGBASKET_Face_base_national +
    d2.BIGBASKET_Makeup_national +
    d2.BIGBASKET_Glam_national +

    d2.BIGBASKET_blush_national +
    d2.BIGBASKET_Body_mist_national +
    d2.BIGBASKET_Bollywood_national +
    d2.BIGBASKET_Brushes_national +
    d2.BIGBASKET_Color_fix_national +
    d2.BIGBASKET_Combo_national +
    d2.BIGBASKET_Combos_national +
    d2.BIGBASKET_Creme_national +
    d2.BIGBASKET_Everstay_national +
    d2.BIGBASKET_Everyday_face_bright_national +
    d2.BIGBASKET_Eye_stick_national +
    d2.BIGBASKET_Eyebrow_national +
    d2.BIGBASKET_Eyelashes_national +
    d2.BIGBASKET_Eyeshadow_national +
    d2.BIGBASKET_Fab_5_national +
    d2.BIGBASKET_Fab_bullet_national +
    d2.BIGBASKET_Face_cream_national +
    d2.BIGBASKET_Face_gloss_national +
    d2.BIGBASKET_Face_mist_national +
    d2.BIGBASKET_Fearless_national +
    d2.BIGBASKET_Glitterish_national +
    d2.BIGBASKET_H2O_Hydrating_national +
    d2.BIGBASKET_Highlighter_cream_national +
    d2.BIGBASKET_Lip_Drip_national +
    d2.BIGBASKET_Lip_Gloss_national +
    d2.BIGBASKET_Lip_liner_national +
    d2.BIGBASKET_Lipstick_national +
    d2.BIGBASKET_Liquid_Lipstick_national +
    d2.BIGBASKET_Look_Makeup_national +
    d2.BIGBASKET_Mask_national +
    d2.BIGBASKET_Matcha_national +
    d2.BIGBASKET_Tinted_moisturiser_national +
    d2.BIGBASKET_PALMONAS_national +
    d2.BIGBASKET_Pink_therapy_national +
    d2.BIGBASKET_Prime_matte_national +
    d2.BIGBASKET_Primer_national +
    d2.BIGBASKET_Pro_national +
    d2.BIGBASKET_See_me_shine_national +
    d2.BIGBASKET_Serum_national +
    d2.BIGBASKET_Shine_forever_national +
    d2.BIGBASKET_Shiner_national +
    d2.BIGBASKET_Sindoor_national +
    d2.BIGBASKET_Stay_forever_national +
    d2.BIGBASKET_Stay_with_me_national +
    d2.BIGBASKET_Sucker_national +
    d2.BIGBASKET_Toner_national +
    d2.BIGBASKET_Tools_and_accessories_national +
    d2.BIGBASKET_You_are_blushing_national +
    d2.BIGBASKET_You_are_glowing_national +
    d2.BIGBASKET_others_unmapped_national
,0) AS BIGBASKET_all_national,

COALESCE(
    d2.BLINKIT_Fragrances_national +
    d2.BLINKIT_Midnight_national +
    d2.BLINKIT_Cover_up_national +
    d2.BLINKIT_princess_national +
    d2.BLINKIT_Sunscreen_national +
    d2.BLINKIT_Nail_paint_national +
    d2.BLINKIT_Matte_lipstick_national +
    d2.BLINKIT_Kajal_national +
    d2.BLINKIT_Everyday_national +
    d2.BLINKIT_Frizz_free_national +
    d2.BLINKIT_Lumi_glow_national +
    d2.BLINKIT_Madness_national +
    d2.BLINKIT_Matte_liquid_national +
    d2.BLINKIT_Bollywood_filter_national +
    d2.BLINKIT_Eyeliner_national +
    d2.BLINKIT_Mascara_national +
    d2.BLINKIT_Tip_tip_national +
    d2.BLINKIT_Pro_hd_national +
    d2.BLINKIT_Face_base_national +
    d2.BLINKIT_Makeup_national +
    d2.BLINKIT_Glam_national +

    d2.BLINKIT_blush_national +
    d2.BLINKIT_Body_mist_national +
    d2.BLINKIT_Bollywood_national +
    d2.BLINKIT_Brushes_national +
    d2.BLINKIT_Color_fix_national +
    d2.BLINKIT_Combo_national +
    d2.BLINKIT_Combos_national +
    d2.BLINKIT_Creme_national +
    d2.BLINKIT_Everstay_national +
    d2.BLINKIT_Everyday_face_bright_national +
    d2.BLINKIT_Eye_stick_national +
    d2.BLINKIT_Eyebrow_national +
    d2.BLINKIT_Eyelashes_national +
    d2.BLINKIT_Eyeshadow_national +
    d2.BLINKIT_Fab_5_national +
    d2.BLINKIT_Fab_bullet_national +
    d2.BLINKIT_Face_cream_national +
    d2.BLINKIT_Face_gloss_national +
    d2.BLINKIT_Face_mist_national +
    d2.BLINKIT_Fearless_national +
    d2.BLINKIT_Glitterish_national +
    d2.BLINKIT_H2O_Hydrating_national +
    d2.BLINKIT_Highlighter_cream_national +
    d2.BLINKIT_Lip_Drip_national +
    d2.BLINKIT_Lip_Gloss_national +
    d2.BLINKIT_Lip_liner_national +
    d2.BLINKIT_Lipstick_national +
    d2.BLINKIT_Liquid_Lipstick_national +
    d2.BLINKIT_Look_Makeup_national +
    d2.BLINKIT_Mask_national +
    d2.BLINKIT_Matcha_national +
    d2.BLINKIT_Tinted_moisturiser_national +
    d2.BLINKIT_PALMONAS_national +
    d2.BLINKIT_Pink_therapy_national +
    d2.BLINKIT_Prime_matte_national +
    d2.BLINKIT_Primer_national +
    d2.BLINKIT_Pro_national +
    d2.BLINKIT_See_me_shine_national +
    d2.BLINKIT_Serum_national +
    d2.BLINKIT_Shine_forever_national +
    d2.BLINKIT_Shiner_national +
    d2.BLINKIT_Sindoor_national +
    d2.BLINKIT_Stay_forever_national +
    d2.BLINKIT_Stay_with_me_national +
    d2.BLINKIT_Sucker_national +
    d2.BLINKIT_Toner_national +
    d2.BLINKIT_Tools_and_accessories_national +
    d2.BLINKIT_You_are_blushing_national +
    d2.BLINKIT_You_are_glowing_national +
    d2.BLINKIT_others_unmapped_national
,0) AS BLINKIT_all_national,

COALESCE(
    d2.FLIPKART_Fragrances_national +
    d2.FLIPKART_Midnight_national +
    d2.FLIPKART_Cover_up_national +
    d2.FLIPKART_princess_national +
    d2.FLIPKART_Sunscreen_national +
    d2.FLIPKART_Nail_paint_national +
    d2.FLIPKART_Matte_lipstick_national +
    d2.FLIPKART_Kajal_national +
    d2.FLIPKART_Everyday_national +
    d2.FLIPKART_Frizz_free_national +
    d2.FLIPKART_Lumi_glow_national +
    d2.FLIPKART_Madness_national +
    d2.FLIPKART_Matte_liquid_national +
    d2.FLIPKART_Bollywood_filter_national +
    d2.FLIPKART_Eyeliner_national +
    d2.FLIPKART_Mascara_national +
    d2.FLIPKART_Tip_tip_national +
    d2.FLIPKART_Pro_hd_national +
    d2.FLIPKART_Face_base_national +
    d2.FLIPKART_Makeup_national +
    d2.FLIPKART_Glam_national +

    d2.FLIPKART_blush_national +
    d2.FLIPKART_Body_mist_national +
    d2.FLIPKART_Bollywood_national +
    d2.FLIPKART_Brushes_national +
    d2.FLIPKART_Color_fix_national +
    d2.FLIPKART_Combo_national +
    d2.FLIPKART_Combos_national +
    d2.FLIPKART_Creme_national +
    d2.FLIPKART_Everstay_national +
    d2.FLIPKART_Everyday_face_bright_national +
    d2.FLIPKART_Eye_stick_national +
    d2.FLIPKART_Eyebrow_national +
    d2.FLIPKART_Eyelashes_national +
    d2.FLIPKART_Eyeshadow_national +
    d2.FLIPKART_Fab_5_national +
    d2.FLIPKART_Fab_bullet_national +
    d2.FLIPKART_Face_cream_national +
    d2.FLIPKART_Face_gloss_national +
    d2.FLIPKART_Face_mist_national +
    d2.FLIPKART_Fearless_national +
    d2.FLIPKART_Glitterish_national +
    d2.FLIPKART_H2O_Hydrating_national +
    d2.FLIPKART_Highlighter_cream_national +
    d2.FLIPKART_Lip_Drip_national +
    d2.FLIPKART_Lip_Gloss_national +
    d2.FLIPKART_Lip_liner_national +
    d2.FLIPKART_Lipstick_national +
    d2.FLIPKART_Liquid_Lipstick_national +
    d2.FLIPKART_Look_Makeup_national +
    d2.FLIPKART_Mask_national +
    d2.FLIPKART_Matcha_national +
    d2.FLIPKART_Tinted_moisturiser_national +
    d2.FLIPKART_PALMONAS_national +
    d2.FLIPKART_Pink_therapy_national +
    d2.FLIPKART_Prime_matte_national +
    d2.FLIPKART_Primer_national +
    d2.FLIPKART_Pro_national +
    d2.FLIPKART_See_me_shine_national +
    d2.FLIPKART_Serum_national +
    d2.FLIPKART_Shine_forever_national +
    d2.FLIPKART_Shiner_national +
    d2.FLIPKART_Sindoor_national +
    d2.FLIPKART_Stay_forever_national +
    d2.FLIPKART_Stay_with_me_national +
    d2.FLIPKART_Sucker_national +
    d2.FLIPKART_Toner_national +
    d2.FLIPKART_Tools_and_accessories_national +
    d2.FLIPKART_You_are_blushing_national +
    d2.FLIPKART_You_are_glowing_national +
    d2.FLIPKART_others_unmapped_national
,0) AS FLIPKART_all_national,

COALESCE(
    d2.MEESHO_Fragrances_national +
    d2.MEESHO_Midnight_national +
    d2.MEESHO_Cover_up_national +
    d2.MEESHO_princess_national +
    d2.MEESHO_Sunscreen_national +
    d2.MEESHO_Nail_paint_national +
    d2.MEESHO_Matte_lipstick_national +
    d2.MEESHO_Kajal_national +
    d2.MEESHO_Everyday_national +
    d2.MEESHO_Frizz_free_national +
    d2.MEESHO_Lumi_glow_national +
    d2.MEESHO_Madness_national +
    d2.MEESHO_Matte_liquid_national +
    d2.MEESHO_Bollywood_filter_national +
    d2.MEESHO_Eyeliner_national +
    d2.MEESHO_Mascara_national +
    d2.MEESHO_Tip_tip_national +
    d2.MEESHO_Pro_hd_national +
    d2.MEESHO_Face_base_national +
    d2.MEESHO_Makeup_national +
    d2.MEESHO_Glam_national +

    d2.MEESHO_blush_national +
    d2.MEESHO_Body_mist_national +
    d2.MEESHO_Bollywood_national +
    d2.MEESHO_Brushes_national +
    d2.MEESHO_Color_fix_national +
    d2.MEESHO_Combo_national +
    d2.MEESHO_Combos_national +
    d2.MEESHO_Creme_national +
    d2.MEESHO_Everstay_national +
    d2.MEESHO_Everyday_face_bright_national +
    d2.MEESHO_Eye_stick_national +
    d2.MEESHO_Eyebrow_national +
    d2.MEESHO_Eyelashes_national +
    d2.MEESHO_Eyeshadow_national +
    d2.MEESHO_Fab_5_national +
    d2.MEESHO_Fab_bullet_national +
    d2.MEESHO_Face_cream_national +
    d2.MEESHO_Face_gloss_national +
    d2.MEESHO_Face_mist_national +
    d2.MEESHO_Fearless_national +
    d2.MEESHO_Glitterish_national +
    d2.MEESHO_H2O_Hydrating_national +
    d2.MEESHO_Highlighter_cream_national +
    d2.MEESHO_Lip_Drip_national +
    d2.MEESHO_Lip_Gloss_national +
    d2.MEESHO_Lip_liner_national +
    d2.MEESHO_Lipstick_national +
    d2.MEESHO_Liquid_Lipstick_national +
    d2.MEESHO_Look_Makeup_national +
    d2.MEESHO_Mask_national +
    d2.MEESHO_Matcha_national +
    d2.MEESHO_Tinted_moisturiser_national +
    d2.MEESHO_PALMONAS_national +
    d2.MEESHO_Pink_therapy_national +
    d2.MEESHO_Prime_matte_national +
    d2.MEESHO_Primer_national +
    d2.MEESHO_Pro_national +
    d2.MEESHO_See_me_shine_national +
    d2.MEESHO_Serum_national +
    d2.MEESHO_Shine_forever_national +
    d2.MEESHO_Shiner_national +
    d2.MEESHO_Sindoor_national +
    d2.MEESHO_Stay_forever_national +
    d2.MEESHO_Stay_with_me_national +
    d2.MEESHO_Sucker_national +
    d2.MEESHO_Toner_national +
    d2.MEESHO_Tools_and_accessories_national +
    d2.MEESHO_You_are_blushing_national +
    d2.MEESHO_You_are_glowing_national +
    d2.MEESHO_others_unmapped_national
,0) AS MEESHO_all_national,

COALESCE(
    d2.MYNTRA_Fragrances_national +
    d2.MYNTRA_Midnight_national +
    d2.MYNTRA_Cover_up_national +
    d2.MYNTRA_princess_national +
    d2.MYNTRA_Sunscreen_national +
    d2.MYNTRA_Nail_paint_national +
    d2.MYNTRA_Matte_lipstick_national +
    d2.MYNTRA_Kajal_national +
    d2.MYNTRA_Everyday_national +
    d2.MYNTRA_Frizz_free_national +
    d2.MYNTRA_Lumi_glow_national +
    d2.MYNTRA_Madness_national +
    d2.MYNTRA_Matte_liquid_national +
    d2.MYNTRA_Bollywood_filter_national +
    d2.MYNTRA_Eyeliner_national +
    d2.MYNTRA_Mascara_national +
    d2.MYNTRA_Tip_tip_national +
    d2.MYNTRA_Pro_hd_national +
    d2.MYNTRA_Face_base_national +
    d2.MYNTRA_Makeup_national +
    d2.MYNTRA_Glam_national +

    d2.MYNTRA_blush_national +
    d2.MYNTRA_Body_mist_national +
    d2.MYNTRA_Bollywood_national +
    d2.MYNTRA_Brushes_national +
    d2.MYNTRA_Color_fix_national +
    d2.MYNTRA_Combo_national +
    d2.MYNTRA_Combos_national +
    d2.MYNTRA_Creme_national +
    d2.MYNTRA_Everstay_national +
    d2.MYNTRA_Everyday_face_bright_national +
    d2.MYNTRA_Eye_stick_national +
    d2.MYNTRA_Eyebrow_national +
    d2.MYNTRA_Eyelashes_national +
    d2.MYNTRA_Eyeshadow_national +
    d2.MYNTRA_Fab_5_national +
    d2.MYNTRA_Fab_bullet_national +
    d2.MYNTRA_Face_cream_national +
    d2.MYNTRA_Face_gloss_national +
    d2.MYNTRA_Face_mist_national +
    d2.MYNTRA_Fearless_national +
    d2.MYNTRA_Glitterish_national +
    d2.MYNTRA_H2O_Hydrating_national +
    d2.MYNTRA_Highlighter_cream_national +
    d2.MYNTRA_Lip_Drip_national +
    d2.MYNTRA_Lip_Gloss_national +
    d2.MYNTRA_Lip_liner_national +
    d2.MYNTRA_Lipstick_national +
    d2.MYNTRA_Liquid_Lipstick_national +
    d2.MYNTRA_Look_Makeup_national +
    d2.MYNTRA_Mask_national +
    d2.MYNTRA_Matcha_national +
    d2.MYNTRA_Tinted_moisturiser_national +
    d2.MYNTRA_PALMONAS_national +
    d2.MYNTRA_Pink_therapy_national +
    d2.MYNTRA_Prime_matte_national +
    d2.MYNTRA_Primer_national +
    d2.MYNTRA_Pro_national +
    d2.MYNTRA_See_me_shine_national +
    d2.MYNTRA_Serum_national +
    d2.MYNTRA_Shine_forever_national +
    d2.MYNTRA_Shiner_national +
    d2.MYNTRA_Sindoor_national +
    d2.MYNTRA_Stay_forever_national +
    d2.MYNTRA_Stay_with_me_national +
    d2.MYNTRA_Sucker_national +
    d2.MYNTRA_Toner_national +
    d2.MYNTRA_Tools_and_accessories_national +
    d2.MYNTRA_You_are_blushing_national +
    d2.MYNTRA_You_are_glowing_national +
    d2.MYNTRA_others_unmapped_national
,0) AS MYNTRA_all_national,

COALESCE(
    d2.NYKAA_Fragrances_national +
    d2.NYKAA_Midnight_national +
    d2.NYKAA_Cover_up_national +
    d2.NYKAA_princess_national +
    d2.NYKAA_Sunscreen_national +
    d2.NYKAA_Nail_paint_national +
    d2.NYKAA_Matte_lipstick_national +
    d2.NYKAA_Kajal_national +
    d2.NYKAA_Everyday_national +
    d2.NYKAA_Frizz_free_national +
    d2.NYKAA_Lumi_glow_national +
    d2.NYKAA_Madness_national +
    d2.NYKAA_Matte_liquid_national +
    d2.NYKAA_Bollywood_filter_national +
    d2.NYKAA_Eyeliner_national +
    d2.NYKAA_Mascara_national +
    d2.NYKAA_Tip_tip_national +
    d2.NYKAA_Pro_hd_national +
    d2.NYKAA_Face_base_national +
    d2.NYKAA_Makeup_national +
    d2.NYKAA_Glam_national +

    d2.NYKAA_blush_national +
    d2.NYKAA_Body_mist_national +
    d2.NYKAA_Bollywood_national +
    d2.NYKAA_Brushes_national +
    d2.NYKAA_Color_fix_national +
    d2.NYKAA_Combo_national +
    d2.NYKAA_Combos_national +
    d2.NYKAA_Creme_national +
    d2.NYKAA_Everstay_national +
    d2.NYKAA_Everyday_face_bright_national +
    d2.NYKAA_Eye_stick_national +
    d2.NYKAA_Eyebrow_national +
    d2.NYKAA_Eyelashes_national +
    d2.NYKAA_Eyeshadow_national +
    d2.NYKAA_Fab_5_national +
    d2.NYKAA_Fab_bullet_national +
    d2.NYKAA_Face_cream_national +
    d2.NYKAA_Face_gloss_national +
    d2.NYKAA_Face_mist_national +
    d2.NYKAA_Fearless_national +
    d2.NYKAA_Glitterish_national +
    d2.NYKAA_H2O_Hydrating_national +
    d2.NYKAA_Highlighter_cream_national +
    d2.NYKAA_Lip_Drip_national +
    d2.NYKAA_Lip_Gloss_national +
    d2.NYKAA_Lip_liner_national +
    d2.NYKAA_Lipstick_national +
    d2.NYKAA_Liquid_Lipstick_national +
    d2.NYKAA_Look_Makeup_national +
    d2.NYKAA_Mask_national +
    d2.NYKAA_Matcha_national +
    d2.NYKAA_Tinted_moisturiser_national +
    d2.NYKAA_PALMONAS_national +
    d2.NYKAA_Pink_therapy_national +
    d2.NYKAA_Prime_matte_national +
    d2.NYKAA_Primer_national +
    d2.NYKAA_Pro_national +
    d2.NYKAA_See_me_shine_national +
    d2.NYKAA_Serum_national +
    d2.NYKAA_Shine_forever_national +
    d2.NYKAA_Shiner_national +
    d2.NYKAA_Sindoor_national +
    d2.NYKAA_Stay_forever_national +
    d2.NYKAA_Stay_with_me_national +
    d2.NYKAA_Sucker_national +
    d2.NYKAA_Toner_national +
    d2.NYKAA_Tools_and_accessories_national +
    d2.NYKAA_You_are_blushing_national +
    d2.NYKAA_You_are_glowing_national +
    d2.NYKAA_others_unmapped_national
,0) AS NYKAA_all_national,

COALESCE(
    d2.OTHER_B2C_Fragrances_national +
    d2.OTHER_B2C_Midnight_national +
    d2.OTHER_B2C_Cover_up_national +
    d2.OTHER_B2C_princess_national +
    d2.OTHER_B2C_Sunscreen_national +
    d2.OTHER_B2C_Nail_paint_national +
    d2.OTHER_B2C_Matte_lipstick_national +
    d2.OTHER_B2C_Kajal_national +
    d2.OTHER_B2C_Everyday_national +
    d2.OTHER_B2C_Frizz_free_national +
    d2.OTHER_B2C_Lumi_glow_national +
    d2.OTHER_B2C_Madness_national +
    d2.OTHER_B2C_Matte_liquid_national +
    d2.OTHER_B2C_Bollywood_filter_national +
    d2.OTHER_B2C_Eyeliner_national +
    d2.OTHER_B2C_Mascara_national +
    d2.OTHER_B2C_Tip_tip_national +
    d2.OTHER_B2C_Pro_hd_national +
    d2.OTHER_B2C_Face_base_national +
    d2.OTHER_B2C_Makeup_national +
    d2.OTHER_B2C_Glam_national +

    d2.OTHER_B2C_blush_national +
    d2.OTHER_B2C_Body_mist_national +
    d2.OTHER_B2C_Bollywood_national +
    d2.OTHER_B2C_Brushes_national +
    d2.OTHER_B2C_Color_fix_national +
    d2.OTHER_B2C_Combo_national +
    d2.OTHER_B2C_Combos_national +
    d2.OTHER_B2C_Creme_national +
    d2.OTHER_B2C_Everstay_national +
    d2.OTHER_B2C_Everyday_face_bright_national +
    d2.OTHER_B2C_Eye_stick_national +
    d2.OTHER_B2C_Eyebrow_national +
    d2.OTHER_B2C_Eyelashes_national +
    d2.OTHER_B2C_Eyeshadow_national +
    d2.OTHER_B2C_Fab_5_national +
    d2.OTHER_B2C_Fab_bullet_national +
    d2.OTHER_B2C_Face_cream_national +
    d2.OTHER_B2C_Face_gloss_national +
    d2.OTHER_B2C_Face_mist_national +
    d2.OTHER_B2C_Fearless_national +
    d2.OTHER_B2C_Glitterish_national +
    d2.OTHER_B2C_H2O_Hydrating_national +
    d2.OTHER_B2C_Highlighter_cream_national +
    d2.OTHER_B2C_Lip_Drip_national +
    d2.OTHER_B2C_Lip_Gloss_national +
    d2.OTHER_B2C_Lip_liner_national +
    d2.OTHER_B2C_Lipstick_national +
    d2.OTHER_B2C_Liquid_Lipstick_national +
    d2.OTHER_B2C_Look_Makeup_national +
    d2.OTHER_B2C_Mask_national +
    d2.OTHER_B2C_Matcha_national +
    d2.OTHER_B2C_Tinted_moisturiser_national +
    d2.OTHER_B2C_PALMONAS_national +
    d2.OTHER_B2C_Pink_therapy_national +
    d2.OTHER_B2C_Prime_matte_national +
    d2.OTHER_B2C_Primer_national +
    d2.OTHER_B2C_Pro_national +
    d2.OTHER_B2C_See_me_shine_national +
    d2.OTHER_B2C_Serum_national +
    d2.OTHER_B2C_Shine_forever_national +
    d2.OTHER_B2C_Shiner_national +
    d2.OTHER_B2C_Sindoor_national +
    d2.OTHER_B2C_Stay_forever_national +
    d2.OTHER_B2C_Stay_with_me_national +
    d2.OTHER_B2C_Sucker_national +
    d2.OTHER_B2C_Toner_national +
    d2.OTHER_B2C_Tools_and_accessories_national +
    d2.OTHER_B2C_You_are_blushing_national +
    d2.OTHER_B2C_You_are_glowing_national +
    d2.OTHER_B2C_others_unmapped_national
,0) AS OTHER_B2C_all_national,

COALESCE(
    d2.PURPLLE_Fragrances_national +
    d2.PURPLLE_Midnight_national +
    d2.PURPLLE_Cover_up_national +
    d2.PURPLLE_princess_national +
    d2.PURPLLE_Sunscreen_national +
    d2.PURPLLE_Nail_paint_national +
    d2.PURPLLE_Matte_lipstick_national +
    d2.PURPLLE_Kajal_national +
    d2.PURPLLE_Everyday_national +
    d2.PURPLLE_Frizz_free_national +
    d2.PURPLLE_Lumi_glow_national +
    d2.PURPLLE_Madness_national +
    d2.PURPLLE_Matte_liquid_national +
    d2.PURPLLE_Bollywood_filter_national +
    d2.PURPLLE_Eyeliner_national +
    d2.PURPLLE_Mascara_national +
    d2.PURPLLE_Tip_tip_national +
    d2.PURPLLE_Pro_hd_national +
    d2.PURPLLE_Face_base_national +
    d2.PURPLLE_Makeup_national +
    d2.PURPLLE_Glam_national +

    d2.PURPLLE_blush_national +
    d2.PURPLLE_Body_mist_national +
    d2.PURPLLE_Bollywood_national +
    d2.PURPLLE_Brushes_national +
    d2.PURPLLE_Color_fix_national +
    d2.PURPLLE_Combo_national +
    d2.PURPLLE_Combos_national +
    d2.PURPLLE_Creme_national +
    d2.PURPLLE_Everstay_national +
    d2.PURPLLE_Everyday_face_bright_national +
    d2.PURPLLE_Eye_stick_national +
    d2.PURPLLE_Eyebrow_national +
    d2.PURPLLE_Eyelashes_national +
    d2.PURPLLE_Eyeshadow_national +
    d2.PURPLLE_Fab_5_national +
    d2.PURPLLE_Fab_bullet_national +
    d2.PURPLLE_Face_cream_national +
    d2.PURPLLE_Face_gloss_national +
    d2.PURPLLE_Face_mist_national +
    d2.PURPLLE_Fearless_national +
    d2.PURPLLE_Glitterish_national +
    d2.PURPLLE_H2O_Hydrating_national +
    d2.PURPLLE_Highlighter_cream_national +
    d2.PURPLLE_Lip_Drip_national +
    d2.PURPLLE_Lip_Gloss_national +
    d2.PURPLLE_Lip_liner_national +
    d2.PURPLLE_Lipstick_national +
    d2.PURPLLE_Liquid_Lipstick_national +
    d2.PURPLLE_Look_Makeup_national +
    d2.PURPLLE_Mask_national +
    d2.PURPLLE_Matcha_national +
    d2.PURPLLE_Tinted_moisturiser_national +
    d2.PURPLLE_PALMONAS_national +
    d2.PURPLLE_Pink_therapy_national +
    d2.PURPLLE_Prime_matte_national +
    d2.PURPLLE_Primer_national +
    d2.PURPLLE_Pro_national +
    d2.PURPLLE_See_me_shine_national +
    d2.PURPLLE_Serum_national +
    d2.PURPLLE_Shine_forever_national +
    d2.PURPLLE_Shiner_national +
    d2.PURPLLE_Sindoor_national +
    d2.PURPLLE_Stay_forever_national +
    d2.PURPLLE_Stay_with_me_national +
    d2.PURPLLE_Sucker_national +
    d2.PURPLLE_Toner_national +
    d2.PURPLLE_Tools_and_accessories_national +
    d2.PURPLLE_You_are_blushing_national +
    d2.PURPLLE_You_are_glowing_national +
    d2.PURPLLE_others_unmapped_national
,0) AS PURPLLE_all_national,

COALESCE(
    d2.RELIANCE_Fragrances_national +
    d2.RELIANCE_Midnight_national +
    d2.RELIANCE_Cover_up_national +
    d2.RELIANCE_princess_national +
    d2.RELIANCE_Sunscreen_national +
    d2.RELIANCE_Nail_paint_national +
    d2.RELIANCE_Matte_lipstick_national +
    d2.RELIANCE_Kajal_national +
    d2.RELIANCE_Everyday_national +
    d2.RELIANCE_Frizz_free_national +
    d2.RELIANCE_Lumi_glow_national +
    d2.RELIANCE_Madness_national +
    d2.RELIANCE_Matte_liquid_national +
    d2.RELIANCE_Bollywood_filter_national +
    d2.RELIANCE_Eyeliner_national +
    d2.RELIANCE_Mascara_national +
    d2.RELIANCE_Tip_tip_national +
    d2.RELIANCE_Pro_hd_national +
    d2.RELIANCE_Face_base_national +
    d2.RELIANCE_Makeup_national +
    d2.RELIANCE_Glam_national +

    d2.RELIANCE_blush_national +
    d2.RELIANCE_Body_mist_national +
    d2.RELIANCE_Bollywood_national +
    d2.RELIANCE_Brushes_national +
    d2.RELIANCE_Color_fix_national +
    d2.RELIANCE_Combo_national +
    d2.RELIANCE_Combos_national +
    d2.RELIANCE_Creme_national +
    d2.RELIANCE_Everstay_national +
    d2.RELIANCE_Everyday_face_bright_national +
    d2.RELIANCE_Eye_stick_national +
    d2.RELIANCE_Eyebrow_national +
    d2.RELIANCE_Eyelashes_national +
    d2.RELIANCE_Eyeshadow_national +
    d2.RELIANCE_Fab_5_national +
    d2.RELIANCE_Fab_bullet_national +
    d2.RELIANCE_Face_cream_national +
    d2.RELIANCE_Face_gloss_national +
    d2.RELIANCE_Face_mist_national +
    d2.RELIANCE_Fearless_national +
    d2.RELIANCE_Glitterish_national +
    d2.RELIANCE_H2O_Hydrating_national +
    d2.RELIANCE_Highlighter_cream_national +
    d2.RELIANCE_Lip_Drip_national +
    d2.RELIANCE_Lip_Gloss_national +
    d2.RELIANCE_Lip_liner_national +
    d2.RELIANCE_Lipstick_national +
    d2.RELIANCE_Liquid_Lipstick_national +
    d2.RELIANCE_Look_Makeup_national +
    d2.RELIANCE_Mask_national +
    d2.RELIANCE_Matcha_national +
    d2.RELIANCE_Tinted_moisturiser_national +
    d2.RELIANCE_PALMONAS_national +
    d2.RELIANCE_Pink_therapy_national +
    d2.RELIANCE_Prime_matte_national +
    d2.RELIANCE_Primer_national +
    d2.RELIANCE_Pro_national +
    d2.RELIANCE_See_me_shine_national +
    d2.RELIANCE_Serum_national +
    d2.RELIANCE_Shine_forever_national +
    d2.RELIANCE_Shiner_national +
    d2.RELIANCE_Sindoor_national +
    d2.RELIANCE_Stay_forever_national +
    d2.RELIANCE_Stay_with_me_national +
    d2.RELIANCE_Sucker_national +
    d2.RELIANCE_Toner_national +
    d2.RELIANCE_Tools_and_accessories_national +
    d2.RELIANCE_You_are_blushing_national +
    d2.RELIANCE_You_are_glowing_national +
    d2.RELIANCE_others_unmapped_national
,0) AS RELIANCE_all_national,

COALESCE(
    d2.SWIGGY_Fragrances_national +
    d2.SWIGGY_Midnight_national +
    d2.SWIGGY_Cover_up_national +
    d2.SWIGGY_princess_national +
    d2.SWIGGY_Sunscreen_national +
    d2.SWIGGY_Nail_paint_national +
    d2.SWIGGY_Matte_lipstick_national +
    d2.SWIGGY_Kajal_national +
    d2.SWIGGY_Everyday_national +
    d2.SWIGGY_Frizz_free_national +
    d2.SWIGGY_Lumi_glow_national +
    d2.SWIGGY_Madness_national +
    d2.SWIGGY_Matte_liquid_national +
    d2.SWIGGY_Bollywood_filter_national +
    d2.SWIGGY_Eyeliner_national +
    d2.SWIGGY_Mascara_national +
    d2.SWIGGY_Tip_tip_national +
    d2.SWIGGY_Pro_hd_national +
    d2.SWIGGY_Face_base_national +
    d2.SWIGGY_Makeup_national +
    d2.SWIGGY_Glam_national +

    d2.SWIGGY_blush_national +
    d2.SWIGGY_Body_mist_national +
    d2.SWIGGY_Bollywood_national +
    d2.SWIGGY_Brushes_national +
    d2.SWIGGY_Color_fix_national +
    d2.SWIGGY_Combo_national +
    d2.SWIGGY_Combos_national +
    d2.SWIGGY_Creme_national +
    d2.SWIGGY_Everstay_national +
    d2.SWIGGY_Everyday_face_bright_national +
    d2.SWIGGY_Eye_stick_national +
    d2.SWIGGY_Eyebrow_national +
    d2.SWIGGY_Eyelashes_national +
    d2.SWIGGY_Eyeshadow_national +
    d2.SWIGGY_Fab_5_national +
    d2.SWIGGY_Fab_bullet_national +
    d2.SWIGGY_Face_cream_national +
    d2.SWIGGY_Face_gloss_national +
    d2.SWIGGY_Face_mist_national +
    d2.SWIGGY_Fearless_national +
    d2.SWIGGY_Glitterish_national +
    d2.SWIGGY_H2O_Hydrating_national +
    d2.SWIGGY_Highlighter_cream_national +
    d2.SWIGGY_Lip_Drip_national +
    d2.SWIGGY_Lip_Gloss_national +
    d2.SWIGGY_Lip_liner_national +
    d2.SWIGGY_Lipstick_national +
    d2.SWIGGY_Liquid_Lipstick_national +
    d2.SWIGGY_Look_Makeup_national +
    d2.SWIGGY_Mask_national +
    d2.SWIGGY_Matcha_national +
    d2.SWIGGY_Tinted_moisturiser_national +
    d2.SWIGGY_PALMONAS_national +
    d2.SWIGGY_Pink_therapy_national +
    d2.SWIGGY_Prime_matte_national +
    d2.SWIGGY_Primer_national +
    d2.SWIGGY_Pro_national +
    d2.SWIGGY_See_me_shine_national +
    d2.SWIGGY_Serum_national +
    d2.SWIGGY_Shine_forever_national +
    d2.SWIGGY_Shiner_national +
    d2.SWIGGY_Sindoor_national +
    d2.SWIGGY_Stay_forever_national +
    d2.SWIGGY_Stay_with_me_national +
    d2.SWIGGY_Sucker_national +
    d2.SWIGGY_Toner_national +
    d2.SWIGGY_Tools_and_accessories_national +
    d2.SWIGGY_You_are_blushing_national +
    d2.SWIGGY_You_are_glowing_national +
    d2.SWIGGY_others_unmapped_national
,0) AS SWIGGY_all_national,

COALESCE(
    d2.WEBSITE_Fragrances_national +
    d2.WEBSITE_Midnight_national +
    d2.WEBSITE_Cover_up_national +
    d2.WEBSITE_princess_national +
    d2.WEBSITE_Sunscreen_national +
    d2.WEBSITE_Nail_paint_national +
    d2.WEBSITE_Matte_lipstick_national +
    d2.WEBSITE_Kajal_national +
    d2.WEBSITE_Everyday_national +
    d2.WEBSITE_Frizz_free_national +
    d2.WEBSITE_Lumi_glow_national +
    d2.WEBSITE_Madness_national +
    d2.WEBSITE_Matte_liquid_national +
    d2.WEBSITE_Bollywood_filter_national +
    d2.WEBSITE_Eyeliner_national +
    d2.WEBSITE_Mascara_national +
    d2.WEBSITE_Tip_tip_national +
    d2.WEBSITE_Pro_hd_national +
    d2.WEBSITE_Face_base_national +
    d2.WEBSITE_Makeup_national +
    d2.WEBSITE_Glam_national +

    d2.WEBSITE_blush_national +
    d2.WEBSITE_Body_mist_national +
    d2.WEBSITE_Bollywood_national +
    d2.WEBSITE_Brushes_national +
    d2.WEBSITE_Color_fix_national +
    d2.WEBSITE_Combo_national +
    d2.WEBSITE_Combos_national +
    d2.WEBSITE_Creme_national +
    d2.WEBSITE_Everstay_national +
    d2.WEBSITE_Everyday_face_bright_national +
    d2.WEBSITE_Eye_stick_national +
    d2.WEBSITE_Eyebrow_national +
    d2.WEBSITE_Eyelashes_national +
    d2.WEBSITE_Eyeshadow_national +
    d2.WEBSITE_Fab_5_national +
    d2.WEBSITE_Fab_bullet_national +
    d2.WEBSITE_Face_cream_national +
    d2.WEBSITE_Face_gloss_national +
    d2.WEBSITE_Face_mist_national +
    d2.WEBSITE_Fearless_national +
    d2.WEBSITE_Glitterish_national +
    d2.WEBSITE_H2O_Hydrating_national +
    d2.WEBSITE_Highlighter_cream_national +
    d2.WEBSITE_Lip_Drip_national +
    d2.WEBSITE_Lip_Gloss_national +
    d2.WEBSITE_Lip_liner_national +
    d2.WEBSITE_Lipstick_national +
    d2.WEBSITE_Liquid_Lipstick_national +
    d2.WEBSITE_Look_Makeup_national +
    d2.WEBSITE_Mask_national +
    d2.WEBSITE_Matcha_national +
    d2.WEBSITE_Tinted_moisturiser_national +
    d2.WEBSITE_PALMONAS_national +
    d2.WEBSITE_Pink_therapy_national +
    d2.WEBSITE_Prime_matte_national +
    d2.WEBSITE_Primer_national +
    d2.WEBSITE_Pro_national +
    d2.WEBSITE_See_me_shine_national +
    d2.WEBSITE_Serum_national +
    d2.WEBSITE_Shine_forever_national +
    d2.WEBSITE_Shiner_national +
    d2.WEBSITE_Sindoor_national +
    d2.WEBSITE_Stay_forever_national +
    d2.WEBSITE_Stay_with_me_national +
    d2.WEBSITE_Sucker_national +
    d2.WEBSITE_Toner_national +
    d2.WEBSITE_Tools_and_accessories_national +
    d2.WEBSITE_You_are_blushing_national +
    d2.WEBSITE_You_are_glowing_national +
    d2.WEBSITE_others_unmapped_national
,0) AS WEBSITE_all_national,

COALESCE(
    d2.ZEPTO_Fragrances_national +
    d2.ZEPTO_Midnight_national +
    d2.ZEPTO_Cover_up_national +
    d2.ZEPTO_princess_national +
    d2.ZEPTO_Sunscreen_national +
    d2.ZEPTO_Nail_paint_national +
    d2.ZEPTO_Matte_lipstick_national +
    d2.ZEPTO_Kajal_national +
    d2.ZEPTO_Everyday_national +
    d2.ZEPTO_Frizz_free_national +
    d2.ZEPTO_Lumi_glow_national +
    d2.ZEPTO_Madness_national +
    d2.ZEPTO_Matte_liquid_national +
    d2.ZEPTO_Bollywood_filter_national +
    d2.ZEPTO_Eyeliner_national +
    d2.ZEPTO_Mascara_national +
    d2.ZEPTO_Tip_tip_national +
    d2.ZEPTO_Pro_hd_national +
    d2.ZEPTO_Face_base_national +
    d2.ZEPTO_Makeup_national +
    d2.ZEPTO_Glam_national +

    d2.ZEPTO_blush_national +
    d2.ZEPTO_Body_mist_national +
    d2.ZEPTO_Bollywood_national +
    d2.ZEPTO_Brushes_national +
    d2.ZEPTO_Color_fix_national +
    d2.ZEPTO_Combo_national +
    d2.ZEPTO_Combos_national +
    d2.ZEPTO_Creme_national +
    d2.ZEPTO_Everstay_national +
    d2.ZEPTO_Everyday_face_bright_national +
    d2.ZEPTO_Eye_stick_national +
    d2.ZEPTO_Eyebrow_national +
    d2.ZEPTO_Eyelashes_national +
    d2.ZEPTO_Eyeshadow_national +
    d2.ZEPTO_Fab_5_national +
    d2.ZEPTO_Fab_bullet_national +
    d2.ZEPTO_Face_cream_national +
    d2.ZEPTO_Face_gloss_national +
    d2.ZEPTO_Face_mist_national +
    d2.ZEPTO_Fearless_national +
    d2.ZEPTO_Glitterish_national +
    d2.ZEPTO_H2O_Hydrating_national +
    d2.ZEPTO_Highlighter_cream_national +
    d2.ZEPTO_Lip_Drip_national +
    d2.ZEPTO_Lip_Gloss_national +
    d2.ZEPTO_Lip_liner_national +
    d2.ZEPTO_Lipstick_national +
    d2.ZEPTO_Liquid_Lipstick_national +
    d2.ZEPTO_Look_Makeup_national +
    d2.ZEPTO_Mask_national +
    d2.ZEPTO_Matcha_national +
    d2.ZEPTO_Tinted_moisturiser_national +
    d2.ZEPTO_PALMONAS_national +
    d2.ZEPTO_Pink_therapy_national +
    d2.ZEPTO_Prime_matte_national +
    d2.ZEPTO_Primer_national +
    d2.ZEPTO_Pro_national +
    d2.ZEPTO_See_me_shine_national +
    d2.ZEPTO_Serum_national +
    d2.ZEPTO_Shine_forever_national +
    d2.ZEPTO_Shiner_national +
    d2.ZEPTO_Sindoor_national +
    d2.ZEPTO_Stay_forever_national +
    d2.ZEPTO_Stay_with_me_national +
    d2.ZEPTO_Sucker_national +
    d2.ZEPTO_Toner_national +
    d2.ZEPTO_Tools_and_accessories_national +
    d2.ZEPTO_You_are_blushing_national +
    d2.ZEPTO_You_are_glowing_national +
    d2.ZEPTO_others_unmapped_national
,0) AS ZEPTO_all_national

  FROM step14 d1
  FULL OUTER JOIN DS_ALL_MP_nogeo d2
    ON d1.date = d2."Date"
)


select * from step15
order by region,date;
