SELECT
  Post_ID
  , Post_creation_date
  , entities.entity as entity
  , Post_message
  , Link_to_post
  , Post_image_URL
  , Post_impressions
  , Post_organic_impressions
  , Post_paid_impressions
  , Post_viral_impressions
  , Post_reach
  , Post_organic_reach
  , Post_paid_reach
  , Post_viral_reach
  , Comments_on_posts
  , Shares_on_posts
  , Post_link_clicks
  , (Post_reactions__like + Post_reactions__love + Post_reactions__wow + Post_reactions__haha + Post_reactions__sad + Post_reactions__angry + Post_reactions__thankful + Post_reactions__pride) as reactions
  , (Post_reactions__like + Post_reactions__love + Post_reactions__wow + Post_reactions__haha + Post_reactions__sad + Post_reactions__angry + Post_reactions__thankful + Post_reactions__pride + Comments_on_posts + Shares_on_posts + Post_link_clicks + Post_other_clicks) as engagements
  , SAFE_DIVIDE((Post_reactions__like + Post_reactions__love + Post_reactions__wow + Post_reactions__haha + Post_reactions__sad + Post_reactions__angry + Post_reactions__thankful + Post_reactions__pride + Comments_on_posts + Shares_on_posts + Post_link_clicks + Post_other_clicks),Post_impressions) as engagement_rate
  , SAFE_DIVIDE(Post_link_clicks,Post_impressions) as ctr
  , post_types.norm_type
  , CASE
    WHEN Post_paid_impressions >0 THEN 1
    ELSE 0
    END AS boosted
  , CASE
    WHEN Post_type LIKE '%share%' OR Post_message LIKE '%http%' THEN 1
    ELSE 0
    END AS is_link
  , DATE_TRUNC(Post_creation_date, month) as month
  , CONCAT(EXTRACT(YEAR FROM Post_creation_date),"Q",EXTRACT(QUARTER FROM Post_creation_date)) as quarter
  , FORMAT_DATE('%G-W%V', Post_creation_date) as week


FROM `sometracker.dataimports.fb_posts`

JOIN `dataimports.entities_native` as entities
ON CAST(Page_app_ID AS STRING) = entities.profile_id

JOIN dataimports.fb_post_types_native as post_types
ON Post_type = post_types.source_type
