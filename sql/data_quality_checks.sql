-- Amazon Market E-commerce Revenue Analysis
-- Reusable patterns based on the documented MySQL checks.
-- Replace angle-bracket placeholders with the actual schema and columns.
-- The source article does not publish the original schema or exact query text.

-- 1) Check for duplicate combinations
SELECT
    <column_1>,
    <column_2>,
    COUNT(*) AS duplicate_count
FROM <table_name>
GROUP BY <column_1>, <column_2>
HAVING COUNT(*) > 1;

-- 2) Check for NULL values in one column
SELECT
    SUM(CASE WHEN <column_name> IS NULL THEN 1 ELSE 0 END) AS null_count
FROM <table_name>;

-- 3) Check several relevant columns in one pass
SELECT
    SUM(CASE WHEN <column_1> IS NULL THEN 1 ELSE 0 END) AS <column_1>_null_count,
    SUM(CASE WHEN <column_2> IS NULL THEN 1 ELSE 0 END) AS <column_2>_null_count,
    SUM(CASE WHEN <column_3> IS NULL THEN 1 ELSE 0 END) AS <column_3>_null_count
FROM <table_name>;
