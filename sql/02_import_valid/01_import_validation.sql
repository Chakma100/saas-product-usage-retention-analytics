
-- Purpose: Verify imported CSV files
-- Check table names
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- Check row counts
SELECT 'users' AS table_name, COUNT(*) AS total_rows
FROM dbo.users

UNION ALL

SELECT 'events', COUNT(*)
FROM dbo.events

UNION ALL

SELECT 'subscriptions', COUNT(*)
FROM dbo.subscriptions

UNION ALL

SELECT 'payments', COUNT(*)
FROM dbo.payments

UNION ALL

SELECT 'features', COUNT(*)
FROM dbo.features;
