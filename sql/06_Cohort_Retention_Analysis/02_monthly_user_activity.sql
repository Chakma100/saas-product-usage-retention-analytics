
-- Cohort Analysis 02: Monthly User Activity

SELECT DISTINCT
    user_id,
    DATEFROMPARTS(
        YEAR(event_timestamp),
        MONTH(event_timestamp),
        1
    ) AS activity_month
FROM dbo.events_clean
ORDER BY
    user_id,
    activity_month;
