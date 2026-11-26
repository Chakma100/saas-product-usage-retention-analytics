
-- Step 2: Monthly Subscription Cancellations

SELECT
    YEAR(cancellation_date) AS cancellation_year,

    MONTH(cancellation_date) AS cancellation_month,

    COUNT(DISTINCT subscription_id) AS cancelled_subscriptions

FROM dbo.subscriptions_clean

WHERE
    subscription_status = 'cancelled'
    AND cancellation_date IS NOT NULL

GROUP BY
    YEAR(cancellation_date),
    MONTH(cancellation_date)

ORDER BY
    cancellation_year,
    cancellation_month;
