
USE SaaSProductAnalytics;
GO

-- Phase 6: Revenue & Subscription Analysis
-- Step 1: Subscription Plan Distribution

SELECT
    plan_type,

    COUNT(DISTINCT user_id) AS total_users,

    ROUND(
        COUNT(DISTINCT user_id) * 100.0 /
        NULLIF(
            (SELECT COUNT(DISTINCT user_id)
             FROM dbo.subscriptions_clean),
            0
        ),
        2
    ) AS user_percentage

FROM dbo.subscriptions_clean

GROUP BY
    plan_type

ORDER BY
    total_users DESC;
GO
