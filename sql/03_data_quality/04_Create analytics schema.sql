USE SaaSProductAnalytics;
GO

SELECT DB_NAME() AS current_database;

SELECT name AS schema_name
FROM sys.schemas
WHERE name IN ('dbo', 'analytics');

USE SaaSProductAnalytics;
GO

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME IN ('users', 'events', 'subscriptions', 'payments', 'features')
ORDER BY TABLE_SCHEMA, TABLE_NAME;