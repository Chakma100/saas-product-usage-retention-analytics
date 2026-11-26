
-- Step 7: User Inactivity Segmentation

WITH user_last_activity AS (
    SELECT
        u.user_id,

        MAX(e.event_timestamp) AS last_activity_date

    FROM dbo.users_clean u

    LEFT JOIN dbo.events_clean e
        ON u.user_id = e.user_id

    GROUP BY u.user_id
),

analysis_date AS (
    SELECT
        MAX(event_timestamp) AS reference_date
    FROM dbo.events_clean
)

SELECT
    a.user_id,

    a.last_activity_date,

    CASE
        WHEN a.last_activity_date IS NULL
            THEN 'Never Active'

        WHEN DATEDIFF(
            DAY,
            CAST(a.last_activity_date AS DATE),
            CAST(d.reference_date AS DATE)
        ) <= 30
            THEN 'Active'

        WHEN DATEDIFF(
            DAY,
            CAST(a.last_activity_date AS DATE),
            CAST(d.reference_date AS DATE)
        ) <= 60
            THEN 'At Risk'

        ELSE 'Inactive'
    END AS user_segment

FROM user_last_activity a

CROSS JOIN analysis_date d

ORDER BY user_segment, a.user_id;
