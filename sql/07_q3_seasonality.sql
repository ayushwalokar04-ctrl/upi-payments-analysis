
-- creates a temp table m that give avg_daily_volume (i.e monthly_volume / no. of days of month)
;WITH m AS (
    SELECT
        month_start,
        MONTH(month_start)           AS mn,
        DATENAME(MONTH, month_start) AS month_name,
        volume_mn / DAY(EOMONTH(month_start)) AS avg_daily_volume
    FROM dbo.monthly_upi
),

-- creates a second temp table t based on m that gives moving average around the month in question 
-- for eg. it avgerages volume from july to july if january in question 
t AS (
    SELECT *,
        AVG(avg_daily_volume) OVER (ORDER BY month_start ROWS BETWEEN 6 PRECEDING AND 6 FOLLOWING) AS trend,
        COUNT(*)              OVER (ORDER BY month_start ROWS BETWEEN 6 PRECEDING AND 6 FOLLOWING) AS n
    FROM m
)

-- The seasonal index tells you how busy a month usually is compared with its normal level,
-- after removing UPI's general growth.
-- 100 is ideal and the deviation from 100 shows busy-ness 
SELECT
    mn,
    month_name,
    COUNT(*) AS years_used,
    CAST(AVG(avg_daily_volume / trend * 100) AS DECIMAL(6,1)) AS seasonal_index
FROM t
WHERE n = 13
GROUP BY mn, month_name
ORDER BY mn;

-- Ignoring the fact that UPI grows every month, is this month busier or quieter than you'd expect?
-- this is the question it is answering 