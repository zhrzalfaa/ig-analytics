--Mengambil data engangement
WITH engagement_history AS (
    SELECT
        id,
        timestamp,
        like_count,
        comment_count,
        reel_likes,
        reel_comments,
        video_photo_saved,
        carousel_album_saved,
        reel_saved,
        video_photo_shares,
        carousel_album_shares,
        story_shares,
        reel_shares,
        LAG(like_count) OVER (PARTITION BY id ORDER BY timestamp) AS prev_like_count,
        LAG(comment_count) OVER (PARTITION BY id ORDER BY timestamp) AS prev_comment_count,
        LAG(video_photo_saved) OVER (PARTITION BY id ORDER BY timestamp) AS prev_video_photo_saved,
        LAG(carousel_album_saved) OVER (PARTITION BY id ORDER BY timestamp) AS prev_carousel_album_saved,
        LAG(reel_saved) OVER (PARTITION BY id ORDER BY timestamp) AS prev_reel_saved,
        LAG(video_photo_shares) OVER (PARTITION BY id ORDER BY timestamp) AS prev_video_photo_shares,
        LAG(carousel_album_shares) OVER (PARTITION BY id ORDER BY timestamp) AS prev_carousel_album_shares,
        LAG(story_shares) OVER (PARTITION BY id ORDER BY timestamp) AS prev_story_shares,
        LAG(reel_shares) OVER (PARTITION BY id ORDER BY timestamp) AS prev_reel_shares
    FROM {{ ref('stg_media_insights') }}
),

--Menghitung penurunan engagemnt

calc_decreases AS (
    SELECT
        id,
        timestamp,

        CASE
            WHEN prev_like_count IS NOT NULL AND like_count < prev_like_count
            THEN prev_like_count - like_count
            ELSE 0
        END AS unlikes,

        CASE
            WHEN prev_comment_count IS NOT NULL AND comment_count < prev_comment_count
            THEN prev_comment_count - comment_count
            ELSE 0
        END AS uncomments,

        CASE
            WHEN prev_video_photo_saved IS NOT NULL AND video_photo_saved < prev_video_photo_saved
            THEN prev_video_photo_saved - video_photo_saved
            ELSE 0
        END AS unsave_video_photo,

        CASE
            WHEN prev_carousel_album_saved IS NOT NULL AND carousel_album_saved < prev_carousel_album_saved
            THEN prev_carousel_album_saved - carousel_album_saved
            ELSE 0
        END AS unsave_carousel,

        CASE
            WHEN prev_reel_saved IS NOT NULL AND reel_saved < prev_reel_saved
            THEN prev_reel_saved - reel_saved
            ELSE 0
        END AS unsave_reel,

        CASE
            WHEN prev_video_photo_shares IS NOT NULL AND video_photo_shares < prev_video_photo_shares
            THEN prev_video_photo_shares - video_photo_shares
            ELSE 0
        END AS unshare_video_photo,

        CASE
            WHEN prev_carousel_album_shares IS NOT NULL AND carousel_album_shares < prev_carousel_album_shares
            THEN prev_carousel_album_shares - carousel_album_shares
            ELSE 0
        END AS unshare_carousel,

        CASE
            WHEN prev_story_shares IS NOT NULL AND story_shares < prev_story_shares
            THEN prev_story_shares - story_shares
            ELSE 0
        END AS unshare_story,

        CASE
            WHEN prev_reel_shares IS NOT NULL AND reel_shares < prev_reel_shares
            THEN prev_reel_shares - reel_shares
            ELSE 0
        END AS unshare_reel
    FROM engagement_history
)

-- Menghitung total penurunan engagement

SELECT
    id,
    SUM(
        unlikes + uncomments + unsave_video_photo + unsave_carousel + unsave_reel + unshare_video_photo + unshare_carousel + unshare_story + unshare_reel
    ) AS unengagements
FROM calc_decreases
GROUP BY id
