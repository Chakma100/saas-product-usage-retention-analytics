
-- Funnel Analysis 02: User Funnel Stages

WITH user_stages AS (
    SELECT
        u.user_id,

        1 AS signup_stage,

        MAX(CASE
            WHEN e.event_type = 'login' THEN 1
            ELSE 0
        END) AS login_stage,

        MAX(CASE
            WHEN e.event_type = 'feature_used' THEN 1
            ELSE 0
        END) AS feature_usage_stage,

        MAX(CASE
            WHEN e.event_type = 'report_export' THEN 1
            ELSE 0
        END) AS activation_stage

    FROM dbo.users_clean u
    LEFT JOIN dbo.events_clean e
        ON u.user_id = e.user_id
    GROUP BY u.user_id
)

SELECT
    user_id,
    signup_stage,
    login_stage,
    feature_usage_stage,
    activation_stage
FROM user_stages
ORDER BY user_id;
