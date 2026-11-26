
-- Events with unknown users
SELECT COUNT(*) AS invalid_event_users
FROM dbo.events e
LEFT JOIN dbo.users u
    ON e.user_id = u.user_id
WHERE u.user_id IS NULL;

-- Events with unknown features
SELECT COUNT(*) AS invalid_event_features
FROM dbo.events e
LEFT JOIN dbo.features f
    ON e.feature_id = f.feature_id
WHERE e.feature_id IS NOT NULL
  AND f.feature_id IS NULL;

-- Subscriptions with unknown users
SELECT COUNT(*) AS invalid_subscription_users
FROM dbo.subscriptions s
LEFT JOIN dbo.users u
    ON s.user_id = u.user_id
WHERE u.user_id IS NULL;

-- Payments with unknown subscriptions
SELECT COUNT(*) AS invalid_payment_subscriptions
FROM dbo.payments p
LEFT JOIN dbo.subscriptions s
    ON p.subscription_id = s.subscription_id
WHERE s.subscription_id IS NULL;
