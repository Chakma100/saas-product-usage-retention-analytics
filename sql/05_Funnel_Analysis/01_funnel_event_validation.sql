
-- Funnel Analysis 01: Validate Event Types

SELECT
    event_type,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.events_clean
GROUP BY event_type
ORDER BY total_events DESC;

