
-- KPI 01: Total Registered Users

SELECT
    COUNT(DISTINCT user_id) AS total_registered_users
FROM dbo.users_clean;
