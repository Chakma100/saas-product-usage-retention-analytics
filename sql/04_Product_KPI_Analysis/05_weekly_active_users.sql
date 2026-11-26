
-- KPI 05: Weekly Active Users (WAU)
-- Weeks start on Monday.

SELECT
    DATEADD(
        DAY,
        -(DATEDIFF(DAY, '19000101',
            CAST(event_timestamp AS DATE)) % 7),
        CAST(event_timestamp AS DATE)
    ) AS week_start,
    COUNT(DISTINCT user_id) AS weekly_active_users
FROM dbo.events_clean
GROUP BY
    DATEADD(
        DAY,
        -(DATEDIFF(DAY, '19000101',
            CAST(event_timestamp AS DATE)) % 7),
        CAST(event_timestamp AS DATE)
    )
ORDER BY
    week_start;
