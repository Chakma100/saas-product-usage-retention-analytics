
-- Step 7: Payment Success Analysis

SELECT
    payment_status,

    COUNT(payment_id) AS total_payments,

    COUNT(DISTINCT user_id) AS unique_users,

    SUM(payment_amount) AS total_payment_amount,

    ROUND(
        COUNT(payment_id) * 100.0 /
        NULLIF(
            (SELECT COUNT(*)
             FROM dbo.payments_clean),
            0
        ),
        2
    ) AS payment_percentage

FROM dbo.payments_clean

GROUP BY payment_status

ORDER BY total_payments DESC;
