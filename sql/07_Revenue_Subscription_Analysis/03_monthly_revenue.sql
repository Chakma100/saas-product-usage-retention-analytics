
--  Monthly Revenue Analysis

SELECT
    YEAR(payment_date) AS revenue_year,
    MONTH(payment_date) AS revenue_month,

    COUNT(payment_id) AS successful_payments,

    SUM(payment_amount) AS monthly_revenue

FROM dbo.payments_clean

WHERE LOWER(payment_status) = 'success'

GROUP BY
    YEAR(payment_date),
    MONTH(payment_date)

ORDER BY
    revenue_year,
    revenue_month;
