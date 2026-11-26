
-- Cohort Analysis 05: Monthly Retention Summary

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
cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT user_id) AS cohort_size
    FROM user_cohorts
    GROUP BY cohort_month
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
retention AS (
    SELECT
        c.cohort_month,
        DATEDIFF(
            MONTH,
            c.cohort_month,
            a.activity_month
        ) AS retention_month,
        COUNT(DISTINCT a.user_id) AS retained_users
    FROM user_cohorts c
    INNER JOIN monthly_activity a
        ON c.user_id = a.user_id
    WHERE a.activity_month >= c.cohort_month
    GROUP BY
        c.cohort_month,
        DATEDIFF(
            MONTH,
            c.cohort_month,
            a.activity_month
        )
)
SELECT
    r.cohort_month,
    s.cohort_size,
    MAX(CASE
        WHEN r.retention_month = 0
        THEN r.retained_users
    END) AS month_0_users,
    MAX(CASE
        WHEN r.retention_month = 1
        THEN r.retained_users
    END) AS month_1_users,
    MAX(CASE
        WHEN r.retention_month = 2
        THEN r.retained_users
    END) AS month_2_users,
    MAX(CASE
        WHEN r.retention_month = 3
        THEN r.retained_users
    END) AS month_3_users,
    MAX(CASE
        WHEN r.retention_month = 0
        THEN ROUND(
            r.retained_users * 100.0 / NULLIF(s.cohort_size, 0),
            2
        )
    END) AS month_0_retention_pct,
    MAX(CASE
        WHEN r.retention_month = 1
        THEN ROUND(
            r.retained_users * 100.0 / NULLIF(s.cohort_size, 0),
            2
        )
    END) AS month_1_retention_pct,
    MAX(CASE
        WHEN r.retention_month = 2
        THEN ROUND(
            r.retained_users * 100.0 / NULLIF(s.cohort_size, 0),
            2
        )
    END) AS month_2_retention_pct,
    MAX(CASE
        WHEN r.retention_month = 3
        THEN ROUND(
            r.retained_users * 100.0 / NULLIF(s.cohort_size, 0),
            2
        )
    END) AS month_3_retention_pct
FROM retention r
INNER JOIN cohort_sizes s
    ON r.cohort_month = s.cohort_month
GROUP BY
    r.cohort_month,
    s.cohort_size
ORDER BY
    r.cohort_month;
