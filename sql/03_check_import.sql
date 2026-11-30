USE UPI_TRENDS

SELECT 'monthly' AS tbl, COUNT(*) AS rows_loaded,
MIN(month_start) AS first_date,
MAX(month_start) AS last_date
FROM dbo.monthly_upi

UNION ALL

SELECT 'daily', COUNT(*),
MIN(day_date),
MAX(day_date)
FROM dbo.daily_upi;