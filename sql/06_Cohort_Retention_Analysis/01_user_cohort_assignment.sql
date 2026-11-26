
-- Cohort Analysis 01: User Cohort Assignment

SELECT
    user_id,
    CAST(signup_date AS DATE) AS signup_date,
    DATEFROMPARTS(
        YEAR(signup_date),
        MONTH(signup_date),
        1
    ) AS cohort_month
FROM dbo.users_clean
ORDER BY
    cohort_month,
    user_id;
