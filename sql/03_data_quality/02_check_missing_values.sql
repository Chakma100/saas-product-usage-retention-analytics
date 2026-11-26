
-- Check missing values in users
SELECT
    SUM(CASE WHEN signup_date IS NULL THEN 1 ELSE 0 END)
        AS missing_signup_date,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END)
        AS missing_country,
    SUM(CASE WHEN user_role IS NULL THEN 1 ELSE 0 END)
        AS missing_user_role
FROM dbo.users;

-- Check missing values in events
SELECT
    SUM(CASE WHEN event_timestamp IS NULL THEN 1 ELSE 0 END)
        AS missing_event_timestamp,
    SUM(CASE WHEN event_type IS NULL THEN 1 ELSE 0 END)
        AS missing_event_type,
    SUM(CASE WHEN feature_id IS NULL THEN 1 ELSE 0 END)
        AS missing_feature_id
FROM dbo.events;

-- Check missing values in subscriptions
SELECT
    SUM(CASE WHEN subscription_start_date IS NULL THEN 1 ELSE 0 END)
        AS missing_start_date,
    SUM(CASE WHEN cancellation_date IS NULL THEN 1 ELSE 0 END)
        AS missing_cancellation_date
FROM dbo.subscriptions;

-- Check missing values in payments
SELECT
    SUM(CASE WHEN payment_date IS NULL THEN 1 ELSE 0 END)
        AS missing_payment_date,
    SUM(CASE WHEN payment_amount IS NULL THEN 1 ELSE 0 END)
        AS missing_payment_amount
FROM dbo.payments;
