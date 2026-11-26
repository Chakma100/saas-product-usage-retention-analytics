
-- KPI 07: DAU/MAU Stickiness

WITH daily_activity AS (
    SELECT
        CAST(event_timestamp AS DATE) AS activity_date,
        COUNT(DISTINCT user_id) AS dau
    FROM dbo.events_clean
    GROUP BY CAST(event_timestamp AS DATE)
),
monthly_activity AS (
    SELECT
        YEAR(event_timestamp) AS activity_year,
        MONTH(event_timestamp) AS activity_month,
        COUNT(DISTINCT user_id) AS mau
    FROM dbo.events_clean
    GROUP BY
        YEAR(event_timestamp),
        MONTH(event_timestamp)
),
average_daily_activity AS (
    SELECT
        YEAR(activity_date) AS activity_year,
        MONTH(activity_date) AS activity_month,
        AVG(CAST(dau AS DECIMAL(18,2))) AS avg_dau
    FROM daily_activity
    GROUP BY
        YEAR(activity_date),
        MONTH(activity_date)
)
SELECT
    m.activity_year,
    m.activity_month,
    a.avg_dau,
    m.mau,
    ROUND(
        a.avg_dau * 100.0 / NULLIF(m.mau, 0),
        2
    ) AS stickiness_percentage
FROM monthly_activity m
JOIN average_daily_activity a
    ON m.activity_year = a.activity_year
    AND m.activity_month = a.activity_month
ORDER BY
    m.activity_year,
    m.activity_month;