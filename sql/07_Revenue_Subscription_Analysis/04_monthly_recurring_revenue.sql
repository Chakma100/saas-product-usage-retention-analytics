

-- Monthly Recurring Revenue (MRR)

WITH month_calendar AS (
    SELECT DISTINCT
        DATEFROMPARTS(
            YEAR(subscription_start_date),
            MONTH(subscription_start_date),
            1
        ) AS month_start
    FROM dbo.subscriptions_clean
    WHERE subscription_start_date IS NOT NULL
),
monthly_mrr AS (
    SELECT
        m.month_start,

        SUM(
            CASE
                WHEN s.subscription_start_date <
                     DATEADD(MONTH, 1, m.month_start)
                 AND (
                     s.cancellation_date IS NULL
                     OR s.cancellation_date >=
                        DATEADD(MONTH, 1, m.month_start)
                 )
                 AND s.subscription_status = 'active'
                THEN s.monthly_price
                ELSE 0
            END
        ) AS mrr

    FROM month_calendar m
    CROSS JOIN dbo.subscriptions_clean s
    GROUP BY m.month_start
)

SELECT
    month_start,
    mrr
FROM monthly_mrr
ORDER BY month_start;
