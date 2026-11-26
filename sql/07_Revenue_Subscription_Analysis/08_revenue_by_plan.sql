
-- Step 8: Revenue by Subscription Plan

WITH user_revenue AS (
    SELECT
        user_id,
        SUM(payment_amount) AS total_revenue,
        COUNT(payment_id) AS successful_payments
    FROM dbo.payments_clean
    WHERE LOWER(payment_status) = 'success'
    GROUP BY user_id
)

SELECT
    s.plan_type,

    COUNT(DISTINCT s.user_id) AS total_users,

    COUNT(DISTINCT r.user_id) AS paying_users,

    COALESCE(SUM(r.total_revenue), 0) AS total_revenue,

    COALESCE(SUM(r.successful_payments), 0)
        AS successful_payments

FROM dbo.subscriptions_clean s

LEFT JOIN user_revenue r
    ON s.user_id = r.user_id

GROUP BY s.plan_type

ORDER BY total_revenue DESC;
