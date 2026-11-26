
-- Cohort Analysis 06: D1, D7, D14 and D30 Retention

WITH user_activity AS (
    SELECT DISTINCT
        user_id,
        CAST(event_timestamp AS DATE) AS activity_date
    FROM dbo.events_clean
),
retention_flags AS (
    SELECT
        u.user_id,
        CAST(u.signup_date AS DATE) AS signup_date,

        MAX(CASE
            WHEN a.activity_date = DATEADD(
                DAY, 1, CAST(u.signup_date AS DATE)
            ) THEN 1 ELSE 0
        END) AS d1_retained,

        MAX(CASE
            WHEN a.activity_date = DATEADD(
                DAY, 7, CAST(u.signup_date AS DATE)
            ) THEN 1 ELSE 0
        END) AS d7_retained,

        MAX(CASE
            WHEN a.activity_date = DATEADD(
                DAY, 14, CAST(u.signup_date AS DATE)
            ) THEN 1 ELSE 0
        END) AS d14_retained,

        MAX(CASE
            WHEN a.activity_date = DATEADD(
                DAY, 30, CAST(u.signup_date AS DATE)
            ) THEN 1 ELSE 0
        END) AS d30_retained

    FROM dbo.users_clean u
    LEFT JOIN user_activity a
        ON u.user_id = a.user_id
    GROUP BY
        u.user_id,
        CAST(u.signup_date AS DATE)
)
SELECT
    COUNT(*) AS total_users,

    SUM(d1_retained) AS d1_users,
    ROUND(
        SUM(d1_retained) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS d1_retention_pct,

    SUM(d7_retained) AS d7_users,
    ROUND(
        SUM(d7_retained) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS d7_retention_pct,

    SUM(d14_retained) AS d14_users,
    ROUND(
        SUM(d14_retained) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS d14_retention_pct,

    SUM(d30_retained) AS d30_users,
    ROUND(
        SUM(d30_retained) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS d30_retention_pct

FROM retention_flags;
