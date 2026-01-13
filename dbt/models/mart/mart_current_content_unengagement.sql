SELECT
    m.id,
    m.created_time,
    m.user_id,
    m.media_type,
    m.media_product_type,
    CASE
        WHEN u.unengagements IS NULL THEN 0
        ELSE u.unengagements
    END AS unengagements
FROM {{ ref('stg_media_history') }} m
LEFT JOIN {{ ref('int_unengagement') }} u ON m.id = u.id
ORDER BY m.created_time DESC