
-- Funnel Analysis 06: Overall Funnel Conversion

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
        END) AS first_feature_usage_date,
        MIN(CASE
            WHEN event_type = 'report_export'
            THEN event_timestamp
        END) AS first_report_export_date
    FROM dbo.events_clean
    GROUP BY user_id
),
user_funnel AS (
    SELECT
        u.user_id,
        u.signup_date,
        e.first_login_date,
        e.first_feature_usage_date,
        e.first_report_export_date,

        CASE
            WHEN e.first_login_date >= u.signup_date
            THEN 1 ELSE 0
        END AS login_stage,

        CASE
            WHEN e.first_login_date >= u.signup_date
             AND e.first_feature_usage_date >= e.first_login_date
            THEN 1 ELSE 0
        END AS feature_stage,

        CASE
            WHEN e.first_login_date >= u.signup_date
             AND e.first_feature_usage_date >= e.first_login_date
             AND e.first_report_export_date >= e.first_feature_usage_date
            THEN 1 ELSE 0
        END AS activation_stage

    FROM dbo.users_clean u
    LEFT JOIN first_events e
        ON u.user_id = e.user_id
)
SELECT
    COUNT(*) AS signup_users,

    SUM(login_stage) AS login_users,

    SUM(feature_stage) AS feature_usage_users,

    SUM(activation_stage) AS activated_users,

    ROUND(
        SUM(login_stage) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS signup_to_login_pct,

    ROUND(
        SUM(feature_stage) * 100.0 / NULLIF(SUM(login_stage), 0),
        2
    ) AS login_to_feature_pct,

    ROUND(
        SUM(activation_stage) * 100.0 / NULLIF(SUM(feature_stage), 0),
        2
    ) AS feature_to_activation_pct,

    ROUND(
        SUM(activation_stage) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS overall_conversion_pct

FROM user_funnel;
