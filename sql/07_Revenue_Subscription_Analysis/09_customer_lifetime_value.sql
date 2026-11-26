
-- Step 9: Historical Customer Revenue and Tenure

WITH user_revenue AS (
    SELECT
        user_id,
        SUM(payment_amount) AS total_revenue
    FROM dbo.payments_clean
    WHERE LOWER(payment_status) = 'success'
    GROUP BY user_id
),
customer_values AS (
    SELECT
        s.user_id,
        r.total_revenue,

        DATEDIFF(
            DAY,
            s.subscription_start_date,
            COALESCE(
                s.cancellation_date,
                CAST('2025-12-31' AS DATE)
            )
        ) AS subscription_tenure_days

    FROM dbo.subscriptions_clean s

    INNER JOIN user_revenue r
        ON s.user_id = r.user_id

    WHERE s.subscription_start_date IS NOT NULL
)

SELECT
    COUNT(*) AS paying_users,

    ROUND(
        AVG(CAST(total_revenue AS DECIMAL(18,2))),
        2
    ) AS average_observed_customer_revenue,

    ROUND(
        AVG(CAST(subscription_tenure_days AS DECIMAL(18,2))),
        2
    ) AS average_subscription_tenure_days

FROM customer_values

WHERE subscription_tenure_days >= 0;
