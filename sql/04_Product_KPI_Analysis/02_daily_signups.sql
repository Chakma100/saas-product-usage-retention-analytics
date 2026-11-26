
-- KPI 02: Daily Signups

SELECT
    CAST(signup_date AS DATE) AS signup_date,
    COUNT(DISTINCT user_id) AS daily_signups
FROM dbo.users_clean
GROUP BY
    CAST(signup_date AS DATE)
ORDER BY
    signup_date;
