create table ds_meta_adset_geo_level as (
    WITH base AS (
        SELECT 
            campaign_date as "Date",
            "actions_app_custom_event.fb_mobile_activate_app" AS app_custom_event_activate_app, 
            "actions_app_custom_event.fb_mobile_add_to_cart" AS app_custom_event_add_to_cart, 
            "actions_app_custom_event.fb_mobile_add_to_wishlist" AS app_custom_event_add_to_wishlist, 
            "actions_app_custom_event.fb_mobile_initiated_checkout" AS app_custom_event_initiated_checkout, 
            "actions_app_custom_event.fb_mobile_purchase" AS app_custom_event_purchase, 
            "actions_app_custom_event.other" AS app_custom_event_other, 
            "actions_comment" AS actions_comment, 
            "actions_like" AS actions_like, 
            "actions_link_click" AS actions_link_click, 
            "actions_mobile_app_install" AS actions_mobile_app_install,  
            "actions_omni_activate_app" AS actions_omni_activate_app, 
            "actions_omni_custom" AS actions_omni_custom, 
            "actions_onsite_conversion.lead_grouped" AS onsite_conv_lead_grouped, 
            "actions_onsite_conversion.messaging_conversation_replied_7d" AS onsite_conv_messaging_conversation_replied_7d, 
            "actions_onsite_conversion.messaging_first_reply" AS onsite_conv_messaging_first_reply, 
            "actions_onsite_conversion.post_net_comment" AS onsite_conv_post_net_comment, 
            "actions_onsite_conversion.post_net_like" AS onsite_conv_post_net_like, 
            "actions_onsite_conversion.post_net_save" AS onsite_conv_post_net_save, 
            "actions_onsite_conversion.post_save" AS onsite_conv_post_save, 
            "actions_onsite_conversion.total_messaging_connection" AS onsite_conv_total_messaging_connection, 
            "actions_page_engagement" AS actions_page_engagement, 
            "actions_post" AS actions_post, 
            "actions_post_engagement" AS actions_post_engagement, 
            "actions_post_interaction_net" AS actions_post_interaction_net, 
            "actions_post_reaction" AS actions_post_reaction, 
            "actions_video_view" AS actions_video_view, 
            "clicks" AS clicks, 
            "impressions" AS impressions, 
            "inline_link_clicks" AS inline_link_clicks, 
            "inline_post_engagement" AS inline_post_engagement, 
            "outbound_clicks_outbound_click" AS outbound_clicks_outbound_click, 
            "reach" AS reach, 
            "spend" AS spend, 

            mes."optimization_goal" AS optimization_goal, 
  
            "attribution_setting" AS attribution_setting, 

            CASE
                WHEN actions_video_view IS NULL OR actions_video_view <= 0 THEN 1
                ELSE 0
            END AS is_static_ad,

            CASE
                WHEN actions_video_view > 0 THEN 1
                ELSE 0
            END AS is_video_ad,

            dims.bid_strategy,
            dims.targeting_age_range,
            dims.targeting_genders,

            cmpdims.buying_type,
            cmpdims.smart_promotion_type,

            CASE
                WHEN TRY_CAST(dims.daily_budget AS INT) IS NULL
                     OR TRY_CAST(dims.daily_budget AS INT) <= 0                              THEN 'not_set'
                WHEN TRY_CAST(dims.daily_budget AS INT) BETWEEN 1 AND 2500000                THEN '1'
                WHEN TRY_CAST(dims.daily_budget AS INT) BETWEEN 3000000 AND 5000000          THEN '2'
                WHEN TRY_CAST(dims.daily_budget AS INT) BETWEEN 7000000 AND 10000000         THEN '3'
                WHEN TRY_CAST(dims.daily_budget AS INT) > 10000000                           THEN '4'
                ELSE NULL
            END AS daily_budget_bucket,


            CASE
                WHEN region = 'Karnataka' THEN 'Karnataka'
                WHEN region IN ('Uttarakhand', 'Uttar Pradesh', 'Delhi', 'Haryana') THEN 'Delhi_UP_H'
                WHEN region IN ('Chandigarh', 'Punjab region', 'Jammu and Kashmir', 'Himachal Pradesh') THEN 'PB_HP_JK'
                WHEN region IN ('Tamil Nadu', 'Puducherry') THEN 'Tamil_Nadu'
                WHEN region IN ('Gujarat', 'Dadra and Nagar Haveli') THEN 'Gujarat'
                WHEN region = 'West Bengal' THEN 'West_Bengal'
                WHEN region = 'Rajasthan' THEN 'Rajasthan'
                WHEN region = 'Kerala' THEN 'Kerala'
                WHEN region = 'Odisha' THEN 'Odisha'
                WHEN region IN ('Goa', 'Maharashtra') THEN 'Maha'
                WHEN region IN ('Telangana', 'Andhra Pradesh') THEN 'APT'
                WHEN region IN ('Bihar', 'Jharkhand') THEN 'BiharJ'
                WHEN region IN ('Chhattisgarh', 'Madhya Pradesh') THEN 'MP'
                WHEN region IN (
                    'Assam',
                    'Meghalaya',
                    'Tripura',
                    'Arunachal Pradesh',
                    'Manipur',
                    'Sikkim',
                    'Nagaland',
                    'Mizoram'
                ) THEN 'NE'
                ELSE 'other'
            END AS "Geo"
            -- CASE 
            --     when ad_name ilike '%byob%' then 'byob'
	        --     when ad_name ilike '%rosemary%' then 'rosemary'
	        --     when ad_name ilike '%acv%' then 'acv'
	        --     when ad_name ilike '%pineapple%' then 'pineapple'
	        --     when ad_name ilike '%jamun%'or ad_name ilike '%active%' then 'jamun'
	        --     when ad_name ilike '%pomegranate%' then 'pomegranate'
	        --     when ad_name ilike '%glutathione%' or ad_name ilike '%gluta%' then 'glutathione'
	        --     when ad_name ilike '%weightloss%' then 'weightloss'
	        --     when ad_name ilike '%jamun%' or ad_name ilike '%acnemark%' then 'jamun_acne'
	        --     when ad_name ilike '%guava%' then 'guava'
	        --     when ad_name ilike '%hibiscus%' then 'hibiscus'
	        --     when ad_name ilike '%neem%' then 'neem'
	        --     when ad_name ilike '%watermelon%' then 'watermelon'
	        --     when ad_name ilike '%peache%' then 'peache_lemon'
	        --     when ad_name ilike '%other%' then 'others'
	        --     when ad_name ilike '%brand%' then 'brand'
	        --     else 'other_unmapped'
            -- END AS ad_category
    FROM plix_ad_geo mes
    LEFT JOIN plix_adset_dims dims
    ON mes.adset_id = dims.adset_id
    LEFT JOIN plix_cmp_dims cmpdims
    ON mes.campaign_id = cmpdims.campaign_id
    WHERE campaign_date BETWEEN '2025-12-01' AND '2026-02-28'
    )
    SELECT 
        "Date",
        "Geo",

        COALESCE(SUM(app_custom_event_activate_app) FILTER (WHERE attribution_setting = '1d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ACTIVATE_APP_1d_click_1d_ev",
        COALESCE(SUM(app_custom_event_add_to_cart) FILTER (WHERE attribution_setting = '1d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_CART_1d_click_1d_ev",
        COALESCE(SUM(app_custom_event_add_to_wishlist) FILTER (WHERE attribution_setting = '1d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_WISHLIST_1d_click_1d_ev",
        COALESCE(SUM(app_custom_event_initiated_checkout) FILTER (WHERE attribution_setting = '1d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_INITIATED_CHECKOUT_1d_click_1d_ev",
        COALESCE(SUM(app_custom_event_purchase) FILTER (WHERE attribution_setting = '1d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_PURCHASE_1d_click_1d_ev",
        COALESCE(SUM(app_custom_event_other) FILTER (WHERE attribution_setting = '1d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_OTHER_1d_click_1d_ev",

        COALESCE(SUM(actions_mobile_app_install) FILTER (WHERE attribution_setting = '1d_click'), 0) AS "GRP_META_MD_ACTIONS_MOBILE_APP_INSTALL_1d_click",
        COALESCE(SUM(app_custom_event_activate_app) FILTER (WHERE attribution_setting = '1d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ACTIVATE_APP_1d_click",
        COALESCE(SUM(app_custom_event_add_to_cart) FILTER (WHERE attribution_setting = '1d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_CART_1d_click",
        COALESCE(SUM(app_custom_event_add_to_wishlist) FILTER (WHERE attribution_setting = '1d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_WISHLIST_1d_click",
        COALESCE(SUM(app_custom_event_initiated_checkout) FILTER (WHERE attribution_setting = '1d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_INITIATED_CHECKOUT_1d_click",
        COALESCE(SUM(app_custom_event_purchase) FILTER (WHERE attribution_setting = '1d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_PURCHASE_1d_click",
        COALESCE(SUM(app_custom_event_other) FILTER (WHERE attribution_setting = '1d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_OTHER_1d_click",

        COALESCE(SUM(actions_mobile_app_install) FILTER (WHERE attribution_setting = '1d_view_7d_click'), 0) AS "GRP_META_MD_ACTIONS_MOBILE_APP_INSTALL_1d_view_7d_click",
        COALESCE(SUM(app_custom_event_activate_app) FILTER (WHERE attribution_setting = '1d_view_7d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ACTIVATE_APP_1d_view_7d_click",
        COALESCE(SUM(app_custom_event_add_to_cart) FILTER (WHERE attribution_setting = '1d_view_7d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_CART_1d_view_7d_click",
        COALESCE(SUM(app_custom_event_add_to_wishlist) FILTER (WHERE attribution_setting = '1d_view_7d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_WISHLIST_1d_view_7d_click",
        COALESCE(SUM(app_custom_event_initiated_checkout) FILTER (WHERE attribution_setting = '1d_view_7d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_INITIATED_CHECKOUT_1d_view_7d_click",
        COALESCE(SUM(app_custom_event_purchase) FILTER (WHERE attribution_setting = '1d_view_7d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_PURCHASE_1d_view_7d_click",
        COALESCE(SUM(app_custom_event_other) FILTER (WHERE attribution_setting = '1d_view_7d_click'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_OTHER_1d_view_7d_click",

        COALESCE(SUM(actions_mobile_app_install) FILTER (WHERE attribution_setting = '1d_view_7d_click_1d_ev'), 0) AS "GRP_META_MD_ACTIONS_MOBILE_APP_INSTALL_1d_view_7d_click_1d_ev",
        COALESCE(SUM(app_custom_event_activate_app) FILTER (WHERE attribution_setting = '1d_view_7d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ACTIVATE_APP_1d_view_7d_click_1d_ev",
        COALESCE(SUM(app_custom_event_add_to_cart) FILTER (WHERE attribution_setting = '1d_view_7d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_CART_1d_view_7d_click_1d_ev",
        COALESCE(SUM(app_custom_event_add_to_wishlist) FILTER (WHERE attribution_setting = '1d_view_7d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_WISHLIST_1d_view_7d_click_1d_ev",
        COALESCE(SUM(app_custom_event_initiated_checkout) FILTER (WHERE attribution_setting = '1d_view_7d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_INITIATED_CHECKOUT_1d_view_7d_click_1d_ev",
        COALESCE(SUM(app_custom_event_purchase) FILTER (WHERE attribution_setting = '1d_view_7d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_PURCHASE_1d_view_7d_click_1d_ev",
        COALESCE(SUM(app_custom_event_other) FILTER (WHERE attribution_setting = '1d_view_7d_click_1d_ev'), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_OTHER_1d_view_7d_click_1d_ev",

        COALESCE(SUM(actions_mobile_app_install) FILTER (WHERE attribution_setting is null), 0) AS "GRP_META_MD_ACTIONS_MOBILE_APP_INSTALL_Other_Att_Setting",
        COALESCE(SUM(app_custom_event_activate_app) FILTER (WHERE attribution_setting is null), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ACTIVATE_APP_Other_Att_Setting",
        COALESCE(SUM(app_custom_event_add_to_cart) FILTER (WHERE attribution_setting is null), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_CART_Other_Att_Setting",
        COALESCE(SUM(app_custom_event_add_to_wishlist) FILTER (WHERE attribution_setting is null), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_WISHLIST_Other_Att_Setting",
        COALESCE(SUM(app_custom_event_initiated_checkout) FILTER (WHERE attribution_setting is null), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_INITIATED_CHECKOUT_Other_Att_Setting",
        COALESCE(SUM(app_custom_event_purchase) FILTER (WHERE attribution_setting is null), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_PURCHASE_Other_Att_Setting",
        COALESCE(SUM(app_custom_event_other) FILTER (WHERE attribution_setting is null), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_OTHER_Other_Att_Setting",

        COALESCE(SUM(spend) FILTER (WHERE optimization_goal = 'OFFSITE_CONVERSIONS'), 0) AS "GRP_META_MD_SPEND_OFFSITE_CONVERSIONS",
        COALESCE(SUM(spend) FILTER (WHERE optimization_goal = 'RETURN_ON_AD_SPEND'), 0) AS "GRP_META_MD_SPEND_RETURN_ON_AD_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE optimization_goal = 'REACH'), 0) AS "GRP_META_MD_SPEND_REACH",
        COALESCE(SUM(spend) FILTER (WHERE optimization_goal = 'POST_ENGAGEMENT'), 0) AS "GRP_META_MD_SPEND_POST_ENGAGEMENT",

        COALESCE(SUM(spend) FILTER (WHERE is_static_ad = 1), 0) AS "GRP_META_MD_SPEND_STATIC_ADS",
        COALESCE(SUM(reach) FILTER (WHERE is_static_ad = 1), 0) AS "GRP_META_MD_REACH_STATIC_ADS",
        COALESCE(SUM(impressions) FILTER (WHERE is_static_ad = 1), 0) AS "GRP_META_MD_IMPRESSIONS_STATIC_ADS",

        COALESCE(SUM(spend) FILTER (WHERE is_video_ad = 1), 0) AS "GRP_META_MD_SPEND_VIDEO_ADS",
        COALESCE(SUM(reach) FILTER (WHERE is_video_ad = 1), 0) AS "GRP_META_MD_REACH_VIDEO_ADS",
        COALESCE(SUM(impressions) FILTER (WHERE is_video_ad = 1), 0) AS "GRP_META_MD_IMPRESSIONS_VIDEO_ADS",

        COALESCE(SUM(spend) FILTER (WHERE bid_strategy = 'COST_CAP'), 0) AS "GRP_META_MD_BID_STATERGY_COST_CAP_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE bid_strategy = 'LOWEST_COST_WITH_BID_CAP'), 0) AS "GRP_META_MD_BID_STATERGY_LOWEST_COST_WITH_BID_CAP_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE bid_strategy = 'LOWEST_COST_WITHOUT_CAP'), 0) AS "GRP_META_MD_BID_STATERGY_LOWEST_COST_WITHOUT_CAP_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE bid_strategy = 'TARGET_COST'), 0) AS "GRP_META_MD_BID_STATERGY_TARGET_COST_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE bid_strategy is null or trim(bid_strategy) = ''), 0) AS "GRP_META_MD_BID_STATERGY_OTHER_SPEND",

        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '18,55'), 0) AS "GRP_META_MD_TARGETING_AGE_18_55_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '18,65'), 0) AS "GRP_META_MD_TARGETING_AGE_18_65_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '19,65'), 0) AS "GRP_META_MD_TARGETING_AGE_19_65_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '20,40'), 0) AS "GRP_META_MD_TARGETING_AGE_20_40_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '20,54'), 0) AS "GRP_META_MD_TARGETING_AGE_20_54_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '22,40'), 0) AS "GRP_META_MD_TARGETING_AGE_22_40_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '24,65'), 0) AS "GRP_META_MD_TARGETING_AGE_24_65_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '25,50'), 0) AS "GRP_META_MD_TARGETING_AGE_25_50_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '25,55'), 0) AS "GRP_META_MD_TARGETING_AGE_25_55_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '25,65'), 0) AS "GRP_META_MD_TARGETING_AGE_25_65_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '28,40'), 0) AS "GRP_META_MD_TARGETING_AGE_28_40_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '28,48'), 0) AS "GRP_META_MD_TARGETING_AGE_28_48_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_age_range = '30,45'), 0) AS "GRP_META_MD_TARGETING_AGE_30_45_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE trim(targeting_age_range) = '' or targeting_age_range is null), 0) AS "GRP_META_MD_TARGETING_AGE_NOT_SET_SPEND",

        COALESCE(SUM(spend) FILTER (WHERE targeting_genders = '0'), 0) AS "GRP_META_MD_GENDER_0_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_genders = '1'), 0) AS "GRP_META_MD_GENDER_1_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE targeting_genders = '2'), 0) AS "GRP_META_MD_GENDER_2_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE trim(targeting_genders) = ''), 0) AS "GRP_META_MD_GENDER_NOT_SET_SPEND",

        COALESCE(SUM(spend) FILTER (WHERE daily_budget_bucket = '1'), 0) AS "GRP_META_MD_DAILY_BUDGET_0_3M_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE daily_budget_bucket = '2'), 0) AS "GRP_META_MD_DAILY_BUDGET_3M_5M_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE daily_budget_bucket = '3'), 0) AS "GRP_META_MD_DAILY_BUDGET_5M_10M_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE daily_budget_bucket = '4'), 0) AS "GRP_META_MD_DAILY_BUDGET_10M_ABOVE_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE daily_budget_bucket = 'not_set'), 0) AS "GRP_META_MD_DAILY_BUDGET_NOT_SET_SPEND",

        COALESCE(SUM(spend) FILTER (WHERE buying_type = 'AUCTION'), 0) AS "GRP_META_MD_BUYING_TYPE_AUCTION_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE buying_type = 'RESERVED'), 0) AS "GRP_META_MD_BUYING_TYPE_RESERVED_SPEND",

        COALESCE(SUM(spend) FILTER (WHERE smart_promotion_type = 'AUTOMATED_SHOPPING_ADS'), 0) AS "GRP_META_MD_SMART_PROMOTION_TYPE_AUTOMATED_SHOPPING_ADS_SPEND",
        COALESCE(SUM(spend) FILTER (WHERE smart_promotion_type = 'GUIDED_CREATION'), 0) AS "GRP_META_MD_SMART_PROMOTION_TYPE_GUIDED_CREATION_SPEND",


        COALESCE(SUM(app_custom_event_activate_app), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ACTIVATE_APP",
        COALESCE(SUM(app_custom_event_add_to_cart), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_CART",
        COALESCE(SUM(app_custom_event_add_to_wishlist), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_ADD_TO_WISHLIST",
        COALESCE(SUM(app_custom_event_initiated_checkout), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_INITIATED_CHECKOUT",
        COALESCE(SUM(app_custom_event_purchase), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_PURCHASE",
        COALESCE(SUM(app_custom_event_other), 0) AS "GRP_META_MD_APP_CUSTOM_EVENT_OTHER",
        COALESCE(SUM(actions_comment), 0) AS "GRP_META_MD_ACTIONS_COMMENT",
        COALESCE(SUM(actions_like), 0) AS "GRP_META_MD_ACTIONS_LIKE",
        COALESCE(SUM(actions_link_click), 0) AS "GRP_META_MD_ACTIONS_LINK_CLICK",
        COALESCE(SUM(actions_mobile_app_install), 0) AS "GRP_META_MD_ACTIONS_MOBILE_APP_INSTALL",
        COALESCE(SUM(actions_omni_activate_app), 0) AS "GRP_META_MD_ACTIONS_OMNI_ACTIVATE_APP",
        COALESCE(SUM(actions_omni_custom), 0) AS "GRP_META_MD_ACTIONS_OMNI_CUSTOM",
        COALESCE(SUM(onsite_conv_lead_grouped), 0) AS "GRP_META_MD_ONSITE_CONV_LEAD_GROUPED",
        COALESCE(SUM(onsite_conv_messaging_conversation_replied_7d), 0) AS "GRP_META_MD_ONSITE_CONV_MSG_CONV_REPLIED_7D",
        COALESCE(SUM(onsite_conv_messaging_first_reply), 0) AS "GRP_META_MD_ONSITE_CONV_MSG_FIRST_REPLY",
        COALESCE(SUM(onsite_conv_post_net_comment), 0) AS "GRP_META_MD_ONSITE_CONV_POST_NET_COMMENT",
        COALESCE(SUM(onsite_conv_post_net_like), 0) AS "GRP_META_MD_ONSITE_CONV_POST_NET_LIKE",
        COALESCE(SUM(onsite_conv_post_net_save), 0) AS "GRP_META_MD_ONSITE_CONV_POST_NET_SAVE",
        COALESCE(SUM(onsite_conv_post_save), 0) AS "GRP_META_MD_ONSITE_CONV_POST_SAVE",
        COALESCE(SUM(onsite_conv_total_messaging_connection), 0) AS "GRP_META_MD_ONSITE_CONV_TOTAL_MSG_CONNECTION",
        COALESCE(SUM(actions_page_engagement), 0) AS "GRP_META_MD_ACTIONS_PAGE_ENGAGEMENT",
        COALESCE(SUM(actions_post), 0) AS "GRP_META_MD_ACTIONS_POST",
        COALESCE(SUM(actions_post_engagement), 0) AS "GRP_META_MD_ACTIONS_POST_ENGAGEMENT",
        COALESCE(SUM(actions_post_interaction_net), 0) AS "GRP_META_MD_ACTIONS_POST_INTERACTION_NET",
        COALESCE(SUM(actions_post_reaction), 0) AS "GRP_META_MD_ACTIONS_POST_REACTION",
        COALESCE(SUM(actions_video_view), 0) AS "GRP_META_MD_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(clicks), 0) AS "GRP_META_MD_CLICKS",
        COALESCE(SUM(impressions), 0) AS "GRP_META_MD_IMPRESSIONS",
        COALESCE(SUM(inline_link_clicks), 0) AS "GRP_META_MD_INLINE_LINK_CLICKS",
        COALESCE(SUM(inline_post_engagement), 0) AS "GRP_META_MD_INLINE_POST_ENGAGEMENT",
        COALESCE(SUM(outbound_clicks_outbound_click), 0) AS "GRP_META_MD_OUTBOUND_CLICKS",
        COALESCE(SUM(reach), 0) AS "GRP_META_MD_REACH",
        COALESCE(SUM(spend), 0) AS "GRP_META_MD_SPEND",



        COALESCE(SUM(spend), 0)/NULLIF(SUM(clicks), 0) AS "GRP_META_MD_CPC",
        COALESCE(SUM(spend), 0)*1000/NULLIF(SUM(impressions), 0) AS "GRP_META_MD_CPM",
        COALESCE(SUM(spend), 0)/NULLIF(SUM(app_custom_event_purchase), 0) AS "GRP_META_MD_CPP",
        COALESCE(SUM(clicks), 0)*100/NULLIF(SUM(impressions), 0) AS "GRP_META_MD_CTR"


    FROM BASE
    WHERE "Geo" <> 'other'
    GROUP BY "Date", "Geo"
    ORDER BY "Date", "Geo"
);


create table ds_meta_AD_NOGEO as (
    WITH base AS (
        SELECT 
        campaign_date as "Date",
        "conv_val_offsite_conv_fb_pixel_custom_first_time_purchase" AS convs_offsite_first_time_purchase_value, 
        "conv_val_offsite_conv_fb_pixel_custom_repeat_purchase" AS convs_offsite_repeat_purchase_value, 
        "convs_offsite_conv_fb_pixel_custom_first_time_purchase" AS convs_offsite_first_time_purchase, 
        "convs_offsite_conv_fb_pixel_custom_repeat_purchase" AS convs_offsite_repeat_purchase, 
        "instagram_profile_visits" AS instagram_profile_visits, 
        "spend" AS spend, 
        "social_spend" AS social_spend, 
        "video_p25_watched_actions_video_view" AS video_p25_sec_watched_actions_video_view, 
        "video_30_sec_watched_actions_video_view" AS video_p30_sec_watched_actions_video_view, 
        "video_p50_watched_actions_video_view" AS video_p50_sec_watched_actions_video_view, 
        "video_p75_watched_actions_video_view" AS video_p75_sec_watched_actions_video_view, 
        "video_p100_watched_actions_video_view" AS video_p100_sec_watched_actions_video_view, 
        "video_p95_watched_actions_video_view" AS video_p95_sec_watched_actions_video_view, 
        "video_avg_time_watched_actions_video_view" AS video_avg_time_sec_watched_actions_video_view, 
        "video_play_actions_video_view" AS video_play_actions_video_view, 

        IS_STATIC_AD, 
        IS_VIDEO_AD,

        "results_action" AS results_action,
        "results_value" AS results_value, 
        -- CASE 
        --     when ad_name ilike '%byob%' then 'byob'
	    --     when ad_name ilike '%rosemary%' then 'rosemary'
	    --     when ad_name ilike '%acv%' then 'acv'
	    --     when ad_name ilike '%pineapple%' then 'pineapple'
	    --     when ad_name ilike '%jamun%'or ad_name ilike '%active%' then 'jamun'
	    --     when ad_name ilike '%pomegranate%' then 'pomegranate'
	    --     when ad_name ilike '%glutathione%' or ad_name ilike '%gluta%' then 'glutathione'
	    --     when ad_name ilike '%weightloss%' then 'weightloss'
	    --     when ad_name ilike '%jamun%' or ad_name ilike '%acnemark%' then 'jamun_acne'
	    --     when ad_name ilike '%guava%' then 'guava'
	    --     when ad_name ilike '%hibiscus%' then 'hibiscus'
	    --     when ad_name ilike '%neem%' then 'neem'
	    --     when ad_name ilike '%watermelon%' then 'watermelon'
	    --     when ad_name ilike '%peache%' then 'peache_lemon'
	    --     when ad_name ilike '%other%' then 'others'
	    --     when ad_name ilike '%brand%' then 'brand'
	    --     else 'other_unmapped'
        -- END AS ad_category
    FROM plix_ad_nogeo
    WHERE campaign_date BETWEEN '2025-12-01' AND '2026-02-28'
    )
    SELECT 
        "Date",


        COALESCE(SUM(convs_offsite_first_time_purchase_VALUE) FILTER (WHERE IS_STATIC_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_FIRST_TIME_PURCHASE_VALUE_STATIC_AD",
        COALESCE(SUM(convs_offsite_repeat_purchase_VALUE) FILTER (WHERE IS_STATIC_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_REPEAT_PURCHASE_VALUE_STATIC_AD",
        COALESCE(SUM(convs_offsite_first_time_purchase) FILTER (WHERE IS_STATIC_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_FIRST_TIME_PURCHASE_STATIC_AD",
        COALESCE(SUM(convs_offsite_repeat_purchase) FILTER (WHERE IS_STATIC_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_REPEAT_PURCHASE_STATIC_AD",
        COALESCE(SUM(instagram_profile_visits) FILTER (WHERE IS_STATIC_AD = 1), 0) AS "GRP_META_MD_INSTAGRAM_PROFILE_VISITS_STATIC_AD",
        COALESCE(SUM(results_value) FILTER (WHERE IS_STATIC_AD = 1), 0) AS "GRP_META_MD_RESULTS_VALUE_STATIC_AD",
        COALESCE(SUM(spend) FILTER (WHERE IS_STATIC_AD = 1), 0) AS "GRP_META_MD_SPEND_STATIC_AD",

        COALESCE(SUM(convs_offsite_first_time_purchase_VALUE) FILTER (WHERE IS_VIDEO_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_FIRST_TIME_PURCHASE_VALUE_VIDEO_AD",
        COALESCE(SUM(convs_offsite_repeat_purchase_VALUE) FILTER (WHERE IS_VIDEO_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_REPEAT_PURCHASE_VALUE_VIDEO_AD",
        COALESCE(SUM(convs_offsite_first_time_purchase) FILTER (WHERE IS_VIDEO_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_FIRST_TIME_PURCHASE_VIDEO_AD",
        COALESCE(SUM(convs_offsite_repeat_purchase) FILTER (WHERE IS_VIDEO_AD = 1), 0) AS "GRP_META_MD_CONVS_OFFSITE_REPEAT_PURCHASE_VIDEO_AD",
        COALESCE(SUM(instagram_profile_visits) FILTER (WHERE IS_VIDEO_AD = 1), 0) AS "GRP_META_MD_INSTAGRAM_PROFILE_VISITS_VIDEO_AD",
        COALESCE(SUM(results_value) FILTER (WHERE IS_VIDEO_AD = 1), 0) AS "GRP_META_MD_RESULTS_VALUE_VIDEO_AD",
        COALESCE(SUM(spend) FILTER (WHERE IS_VIDEO_AD = 1), 0) AS "GRP_META_MD_SPEND_VIDEO_AD",

        COALESCE(SUM(results_value) FILTER (WHERE results_action = 'offsite_conversion.fb_pixel_purchase'), 0) AS "GRP_META_MD_RESULTS_offsite_conversion_fb_pixel_purchase_VALUE",
        COALESCE(SUM(results_value) FILTER (WHERE results_action = 'offsite_conversion.fb_pixel_add_to_cart'), 0) AS "GRP_META_MD_RESULTS_offsite_conversion.fb_pixel_add_to_cart_VALUE",
        COALESCE(SUM(results_value) FILTER (WHERE results_action = 'purchase'), 0) AS "GRP_META_MD_RESULTS_purchase_VALUE",
        COALESCE(SUM(results_value) FILTER (WHERE results_action is null), 0) AS "GRP_META_MD_RESULTS_other_VALUE",

        COALESCE(SUM(video_p25_sec_watched_actions_video_view), 0) AS "GRP_META_MD_VIDEO_P25_SEC_WATCHED_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(video_p30_sec_watched_actions_video_view), 0) AS "GRP_META_MD_VIDEO_P30_SEC_WATCHED_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(video_p50_sec_watched_actions_video_view), 0) AS "GRP_META_MD_VIDEO_P50_SEC_WATCHED_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(video_p75_sec_watched_actions_video_view), 0) AS "GRP_META_MD_VIDEO_P75_SEC_WATCHED_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(video_p95_sec_watched_actions_video_view), 0) AS "GRP_META_MD_VIDEO_P95_SEC_WATCHED_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(video_p100_sec_watched_actions_video_view), 0) AS "GRP_META_MD_VIDEO_P100_SEC_WATCHED_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(video_avg_time_sec_watched_actions_video_view), 0) AS "GRP_META_MD_VIDEO_AVG_TIME_SEC_WATCHED_ACTIONS_VIDEO_VIEW",
        COALESCE(SUM(video_play_actions_video_view), 0) AS "GRP_META_MD_VIDEO_PLAY_ACTIONS_VIDEO_VIEW",

        COALESCE(SUM(convs_offsite_first_time_purchase_value), 0) AS "GRP_META_MD_CONVS_OFFSITE_FIRST_TIME_PURCHASE_VALUE",
        COALESCE(SUM(convs_offsite_repeat_purchase_value), 0) AS "GRP_META_MD_CONVS_OFFSITE_REPEAT_PURCHASE_VALUE",
        COALESCE(SUM(convs_offsite_first_time_purchase), 0) AS "GRP_META_MD_CONVS_OFFSITE_FIRST_TIME_PURCHASE",
        COALESCE(SUM(convs_offsite_repeat_purchase), 0) AS "GRP_META_MD_CONVS_OFFSITE_REPEAT_PURCHASE",
        COALESCE(SUM(instagram_profile_visits), 0) AS "GRP_META_MD_INSTAGRAM_PROFILE_VISITS",
        COALESCE(SUM(spend), 0) AS "GRP_META_MD_SPEND",

        COALESCE(SUM(convs_offsite_first_time_purchase_VALUE + convs_offsite_repeat_purchase_VALUE), 0)/NULLIF(SUM(spend), 0) AS "GRP_META_MD_roas_omni_purchase"

  FROM BASE
  GROUP BY "Date"
  ORDER BY "Date"
);

