
-- Cohort Analysis 03: Cohort Retention Counts

WITH user_cohorts AS (
    SELECT
        user_id,
        DATEFROMPARTS(
            YEAR(signup_date),
            MONTH(signup_date),
            1
        ) AS cohort_month
    FROM dbo.users_clean
),
monthly_activity AS (
    SELECT DISTINCT
        user_id,
        DATEFROMPARTS(
            YEAR(event_timestamp),
            MONTH(event_timestamp),
            1
        ) AS activity_month
    FROM dbo.events_clean
),
cohort_activity AS (
    SELECT
        c.cohort_month,
        DATEDIFF(
            MONTH,
            c.cohort_month,
            a.activity_month
        ) AS cohort_age_month,
        a.user_id
    FROM user_cohorts c
    INNER JOIN monthly_activity a
        ON c.user_id = a.user_id
    WHERE a.activity_month >= c.cohort_month
)
SELECT
    cohort_month,
    cohort_age_month,
    COUNT(DISTINCT user_id) AS retained_users
FROM cohort_activity
GROUP BY
    cohort_month,
    cohort_age_month
ORDER BY
    cohort_month,
    cohort_age_month;
