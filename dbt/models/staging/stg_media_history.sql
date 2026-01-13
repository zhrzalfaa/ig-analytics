SELECT
    "USER_ID" AS user_id,
    "IS_STORY" AS is_story,
    "CAROUSEL_ALBUM_ID" AS carousel_album_id,
    "ID" AS id,
    "MEDIA_TYPE" AS media_type,
    "MEDIA_PRODUCT_TYPE" AS media_product_type,
    "CREATED_TIME" AS created_time
FROM {{ source('instagram_analytics', 'media_history') }}