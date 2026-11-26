
-- Step 5: Monthly Subscription Starts and Cancellations

WITH monthly_starts AS (
    SELECT
        DATEFROMPARTS(
            YEAR(subscription_start_date),
            MONTH(subscription_start_date),
            1
        ) AS month_start,

        COUNT(*) AS new_subscriptions

    FROM dbo.subscriptions_clean

    WHERE subscription_start_date IS NOT NULL

    GROUP BY
        YEAR(subscription_start_date),
        MONTH(subscription_start_date)
),

monthly_cancellations AS (
    SELECT
        DATEFROMPARTS(
            YEAR(cancellation_date),
            MONTH(cancellation_date),
            1
        ) AS month_start,

        COUNT(*) AS cancelled_subscriptions

    FROM dbo.subscriptions_clean

    WHERE cancellation_date IS NOT NULL

    GROUP BY
        YEAR(cancellation_date),
        MONTH(cancellation_date)
)

SELECT
    COALESCE(s.month_start, c.month_start) AS month_start,

    COALESCE(s.new_subscriptions, 0) AS new_subscriptions,

    COALESCE(c.cancelled_subscriptions, 0)
        AS cancelled_subscriptions

FROM monthly_starts s

FULL OUTER JOIN monthly_cancellations c
    ON s.month_start = c.month_start

ORDER BY month_start;
