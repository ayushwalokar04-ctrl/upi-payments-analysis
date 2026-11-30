CREATE VIEW dbo.vw_seasonality AS
WITH m AS (
    SELECT month_start,
           volume_mn * 1.0 / DAY(EOMONTH(month_start)) AS avg_daily_volume
    FROM dbo.monthly_upi
),
t AS (
    SELECT month_start, avg_daily_volume,
           AVG(avg_daily_volume) OVER (ORDER BY month_start
               ROWS BETWEEN 6 PRECEDING AND 6 FOLLOWING) AS trend,
           COUNT(*) OVER (ORDER BY month_start
               ROWS BETWEEN 6 PRECEDING AND 6 FOLLOWING) AS n
    FROM m
)
SELECT MONTH(month_start) AS mn,
       DATENAME(MONTH, month_start) AS month_name,
       CAST(AVG(avg_daily_volume / trend * 100) AS DECIMAL(6,1)) AS seasonal_index
FROM t
WHERE n = 13
GROUP BY MONTH(month_start), DATENAME(MONTH, month_start);
GO

--test
SELECT * FROM dbo.vw_seasonality ORDER BY mn;