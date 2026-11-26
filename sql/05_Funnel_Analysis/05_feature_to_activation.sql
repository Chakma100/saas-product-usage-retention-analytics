
-- Funnel Analysis 05: Feature Usage-to-Activation Conversion

WITH first_events AS (
    SELECT
        user_id,
        MIN(CASE
            WHEN event_type = 'feature_used'
            THEN event_timestamp
        END) AS first_feature_usage_date,
        MIN(CASE
            WHEN event_type = 'report_export'
            THEN event_timestamp
        END) AS first_report_export_date
    FROM dbo.events_clean
    GROUP BY user_id
),
funnel AS (
    SELECT *
    FROM first_events
    WHERE first_feature_usage_date IS NOT NULL
)
SELECT
    COUNT(*) AS users_used_feature,
    SUM(CASE
        WHEN first_report_export_date >= first_feature_usage_date
        THEN 1 ELSE 0
    END) AS activated_users,
    ROUND(
        SUM(CASE
            WHEN first_report_export_date >= first_feature_usage_date
            THEN 1.0 ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS feature_to_activation_conversion_pct
FROM funnel;
