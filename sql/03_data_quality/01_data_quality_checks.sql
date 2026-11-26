
-- Purpose: Check duplicate primary keys
USE SaaSProductAnalytics;
GO

-- 1. Duplicate users
SELECT user_id, COUNT(*) AS duplicate_count
FROM dbo.users
GROUP BY user_id
HAVING COUNT(*) > 1;

-- 2. Duplicate events
SELECT event_id, COUNT(*) AS duplicate_count
FROM dbo.events
GROUP BY event_id
HAVING COUNT(*) > 1;

-- 3. Duplicate subscriptions
SELECT subscription_id, COUNT(*) AS duplicate_count
FROM dbo.subscriptions
GROUP BY subscription_id
HAVING COUNT(*) > 1;

-- 4. Duplicate payments
SELECT payment_id, COUNT(*) AS duplicate_count
FROM dbo.payments
GROUP BY payment_id
HAVING COUNT(*) > 1;

-- 5. Duplicate features
SELECT feature_id, COUNT(*) AS duplicate_count
FROM dbo.features
GROUP BY feature_id
HAVING COUNT(*) > 1;