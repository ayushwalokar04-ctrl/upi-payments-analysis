CREATE VIEW dbo.vw_daily_patterns AS
WITH t AS (
    SELECT day_date, volume_mn, value_cr,
           AVG(volume_mn) OVER (ORDER BY day_date
               ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) AS vol_trend,
           AVG(value_cr)  OVER (ORDER BY day_date
               ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) AS val_trend,
           COUNT(*) OVER (ORDER BY day_date
               ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) AS n
    FROM dbo.daily_upi
)
SELECT day_date,
       DATEDIFF(DAY, '19000101', day_date) % 7 + 1 AS weekday_no,
       DATENAME(WEEKDAY, day_date) AS weekday_name,
       DAY(day_date) AS day_of_month,
       volume_mn,
       value_cr,
       CAST(volume_mn / vol_trend * 100 AS DECIMAL(6,1)) AS volume_index,
       CAST(value_cr  / val_trend * 100 AS DECIMAL(6,1)) AS value_index
FROM t
WHERE n = 7;
GO

--test
SELECT weekday_no, weekday_name,
       CAST(AVG(value_index) AS DECIMAL(6,1)) AS avg_value_index
FROM dbo.vw_daily_patterns
GROUP BY weekday_no, weekday_name
ORDER BY weekday_no;