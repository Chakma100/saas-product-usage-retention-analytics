
-- Cohort Analysis 07: User Retention Segments

WITH latest_activity AS (
    SELECT
        user_id,
        MAX(CAST(event_timestamp AS DATE)) AS last_activity_date
    FROM dbo.events_clean
    GROUP BY user_id
),
dataset_date AS (
    SELECT
        MAX(CAST(event_timestamp AS DATE)) AS latest_dataset_date
    FROM dbo.events_clean
),
user_segments AS (
    SELECT
        u.user_id,
        CAST(u.signup_date AS DATE) AS signup_date,
        l.last_activity_date,
        d.latest_dataset_date,

        DATEDIFF(
            DAY,
            l.last_activity_date,
            d.latest_dataset_date
        ) AS days_since_last_activity,

        CASE
            WHEN l.last_activity_date IS NULL
                THEN 'Never Active'
            WHEN DATEDIFF(
                DAY,
                l.last_activity_date,
                d.latest_dataset_date
            ) <= 30
                THEN 'Active'
            WHEN DATEDIFF(
                DAY,
                l.last_activity_date,
                d.latest_dataset_date
            ) <= 60
                THEN 'At Risk'
            ELSE 'Inactive'
        END AS retention_segment

    FROM dbo.users_clean u
    LEFT JOIN latest_activity l
        ON u.user_id = l.user_id
    CROSS JOIN dataset_date d
)
SELECT
    retention_segment,
    COUNT(*) AS total_users,
    ROUND(
        COUNT(*) * 100.0 /
        NULLIF(SUM(COUNT(*)) OVER (), 0),
        2
    ) AS user_percentage
FROM user_segments
GROUP BY retention_segment
ORDER BY total_users DESC;
