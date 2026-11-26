
-- KPI 03: Monthly Signups

SELECT
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    COUNT(DISTINCT user_id) AS monthly_signups
FROM dbo.users_clean
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date)
ORDER BY
    signup_year,
    signup_month;
