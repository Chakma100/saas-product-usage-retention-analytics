
-- Step 4: Subscription Tenure Analysis

SELECT
    plan_type,

    subscription_status,

    COUNT(*) AS total_subscriptions,

    ROUND(
        AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    subscription_start_date,
                    COALESCE(
                        cancellation_date,
                        CAST('2025-12-31' AS DATE)
                    )
                ) AS FLOAT
            )
        ),
        2
    ) AS average_tenure_days

FROM dbo.subscriptions_clean

WHERE subscription_start_date IS NOT NULL

GROUP BY
    plan_type,
    subscription_status

ORDER BY
    plan_type,
    subscription_status;
