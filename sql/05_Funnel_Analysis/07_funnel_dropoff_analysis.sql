
-- Funnel Analysis 07: Funnel Drop-off Analysis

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
),
funnel_counts AS (
    SELECT
        COUNT(*) AS signup_users,
        SUM(login_stage) AS login_users,
        SUM(feature_stage) AS feature_users,
        SUM(activation_stage) AS activated_users
    FROM user_funnel
),
stages AS (
    SELECT
        1 AS stage_order,
        'Signup to Login' AS funnel_stage,
        signup_users AS users_entering,
        login_users AS users_continuing
    FROM funnel_counts

    UNION ALL

    SELECT
        2,
        'Login to Feature Usage',
        login_users,
        feature_users
    FROM funnel_counts

    UNION ALL

    SELECT
        3,
        'Feature Usage to Activation',
        feature_users,
        activated_users
    FROM funnel_counts
)
SELECT
    funnel_stage,
    users_entering,
    users_continuing,
    users_entering - users_continuing AS users_dropped_off,
    ROUND(
        (users_entering - users_continuing) * 100.0
        / NULLIF(users_entering, 0),
        2
    ) AS dropoff_percentage
FROM stages
ORDER BY stage_order;
