# SQL checks

The article documents two MySQL data-quality activities: checking for duplicate records and checking relevant columns for `NULL` values. It does not publish the original database schema or the exact query text, so [`data_quality_checks.sql`](./data_quality_checks.sql) contains reusable query patterns with explicit placeholders.

Replace `<table_name>` and the column placeholders with the actual names in the working database before running the checks. The query patterns are included to preserve the documented process without creating undocumented schema or result claims.
