
-- Step 6: Average Revenue Per Paying User (ARPU)

SELECT
    YEAR(payment_date) AS revenue_year,
    MONTH(payment_date) AS revenue_month,

    SUM(payment_amount) AS total_revenue,

    COUNT(DISTINCT user_id) AS paying_users,

    ROUND(
        SUM(payment_amount) /
        NULLIF(COUNT(DISTINCT user_id), 0),
        2
    ) AS arpu

FROM dbo.payments_clean

WHERE LOWER(payment_status) = 'success'

GROUP BY
    YEAR(payment_date),
    MONTH(payment_date)

ORDER BY
    revenue_year,
    revenue_month;
