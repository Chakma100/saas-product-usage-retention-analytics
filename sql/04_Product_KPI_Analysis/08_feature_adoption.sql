
-- KPI 08: Feature Adoption Rate

WITH feature_users AS (
    SELECT
        feature_id,
        COUNT(DISTINCT user_id) AS users_using_feature
    FROM dbo.events_clean
    WHERE feature_id IS NOT NULL
    GROUP BY feature_id
),
total_users AS (
    SELECT
        COUNT(DISTINCT user_id) AS total_users
    FROM dbo.users_clean
)
SELECT
    f.feature_id,
    f.feature_name,
    COALESCE(
        fu.users_using_feature,
        0
    ) AS users_using_feature,
    tu.total_users,
    ROUND(
        COALESCE(fu.users_using_feature, 0) * 100.0
        / NULLIF(tu.total_users, 0),
        2
    ) AS adoption_percentage
FROM dbo.features_clean f
CROSS JOIN total_users tu
LEFT JOIN feature_users fu
    ON f.feature_id = fu.feature_id
ORDER BY
    adoption_percentage DESC;