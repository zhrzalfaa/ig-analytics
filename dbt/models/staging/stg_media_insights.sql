SELECT
    "ID" AS id,
    "TIMESTAMP" AS timestamp,
    "LIKE_COUNT" AS like_count,
    "COMMENT_COUNT" AS comment_count,
    "REEL_LIKES" AS reel_likes,
    "REEL_COMMENTS" AS reel_comments,
    "VIDEO_PHOTO_SAVED" AS video_photo_saved,
    "CAROUSEL_ALBUM_SAVED" AS carousel_album_saved,
    "REEL_SAVED" AS reel_saved,
    "VIDEO_PHOTO_SHARES" AS video_photo_shares,
    "CAROUSEL_ALBUM_SHARES" AS carousel_album_shares,
    "STORY_SHARES" AS story_shares,
    "REEL_SHARES" AS reel_shares
FROM {{ source('instagram_analytics', 'media_insights') }}
WHERE "ID" IS NOT NULL
  AND "TIMESTAMP" IS NOT NULL
