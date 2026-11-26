
-- Step 2: Subscription Status Analysis

SELECT
    subscription_status,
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
GROUP BY subscription_status
ORDER BY total_users DESC;
