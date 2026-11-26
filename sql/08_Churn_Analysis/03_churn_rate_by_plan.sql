
-- Step 3: Churn Rate by Subscription Plan

SELECT
    plan_type,

    COUNT(*) AS total_subscriptions,

    SUM(
        CASE
            WHEN subscription_status = 'cancelled'
            THEN 1
            ELSE 0
        END
    ) AS cancelled_subscriptions,

    ROUND(
        SUM(
            CASE
                WHEN subscription_status = 'cancelled'
                THEN 1.0
                ELSE 0
            END
        ) * 100.0 /
        NULLIF(
            SUM(
                CASE
                    WHEN subscription_status IN ('active', 'cancelled')
                    THEN 1
                    ELSE 0
                END
            ),
            0
        ),
        2
    ) AS churn_rate

FROM dbo.subscriptions_clean

GROUP BY plan_type

ORDER BY churn_rate DESC;
