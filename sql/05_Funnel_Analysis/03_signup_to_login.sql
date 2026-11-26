
-- Funnel Analysis 03: Signup-to-Login Conversion

WITH first_login AS (
    SELECT
        user_id,
        MIN(event_timestamp) AS first_login_date
    FROM dbo.events_clean
    WHERE event_type = 'login'
    GROUP BY user_id
),
funnel AS (
    SELECT
        u.user_id,
        u.signup_date,
        l.first_login_date
    FROM dbo.users_clean u
    LEFT JOIN first_login l
        ON u.user_id = l.user_id
)
SELECT
    COUNT(*) AS total_signups,
    SUM(CASE
        WHEN first_login_date >= signup_date THEN 1
        ELSE 0
    END) AS users_logged_in,
    ROUND(
        SUM(CASE
            WHEN first_login_date >= signup_date THEN 1.0
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS signup_to_login_conversion_pct
FROM funnel;
