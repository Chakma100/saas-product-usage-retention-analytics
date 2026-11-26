
-- Funnel Analysis 04: Login-to-Feature Usage Conversion

WITH first_events AS (
    SELECT
        user_id,
        MIN(CASE
            WHEN event_type = 'login'
            THEN event_timestamp
        END) AS first_login_date,
        MIN(CASE
            WHEN event_type = 'feature_used'
            THEN event_timestamp
        END) AS first_feature_usage_date
    FROM dbo.events_clean
    GROUP BY user_id
),
funnel AS (
    SELECT *
    FROM first_events
    WHERE first_login_date IS NOT NULL
)
SELECT
    COUNT(*) AS users_logged_in,
    SUM(CASE
        WHEN first_feature_usage_date >= first_login_date
        THEN 1 ELSE 0
    END) AS users_used_feature,
    ROUND(
        SUM(CASE
            WHEN first_feature_usage_date >= first_login_date
            THEN 1.0 ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS login_to_feature_conversion_pct
FROM funnel;

