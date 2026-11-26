
-- Step 8: Overall Churn Summary Report

SELECT
    COUNT(*) AS total_subscriptions,

    SUM(
        CASE
            WHEN subscription_status = 'active'
            THEN 1 ELSE 0
        END
    ) AS active_subscriptions,

    SUM(
        CASE
            WHEN subscription_status = 'cancelled'
            THEN 1 ELSE 0
        END
    ) AS cancelled_subscriptions,

    SUM(
        CASE
            WHEN subscription_status = 'free'
            THEN 1 ELSE 0
        END
    ) AS free_subscriptions,

    ROUND(
        SUM(
            CASE
                WHEN subscription_status = 'cancelled'
                THEN 1.0 ELSE 0
            END
        ) * 100.0 /
        NULLIF(
            SUM(
                CASE
                    WHEN subscription_status IN ('active', 'cancelled')
                    THEN 1 ELSE 0
                END
            ),
            0
        ),
        2
    ) AS subscription_churn_rate

FROM dbo.subscriptions_clean;
