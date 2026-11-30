CREATE VIEW dbo.vw_anomalies AS
WITH t AS (
    SELECT day_date, volume_mn,
           (SUM(volume_mn) OVER (ORDER BY day_date
               ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) - volume_mn) / 6.0 AS neighbours_avg,
           COUNT(*) OVER (ORDER BY day_date
               ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) AS n
    FROM dbo.daily_upi
)
SELECT day_date,
       DATENAME(WEEKDAY, day_date) AS weekday_name,
       volume_mn,
       CAST(neighbours_avg AS DECIMAL(10,2)) AS neighbours_avg,
       CAST(volume_mn / neighbours_avg * 100 AS DECIMAL(6,1)) AS anomaly_index,
       CASE WHEN volume_mn / neighbours_avg * 100 < 90  THEN 'Low'
            WHEN volume_mn / neighbours_avg * 100 > 110 THEN 'High'
            ELSE 'Normal' END AS flag
FROM t
WHERE n = 7;
GO

--test
SELECT flag, COUNT(*) AS days
FROM dbo.vw_anomalies
GROUP BY flag;