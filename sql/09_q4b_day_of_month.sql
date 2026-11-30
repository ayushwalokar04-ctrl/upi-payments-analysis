use UPI_TRENDS

;WITH d AS (
    SELECT
        day_date,
        volume_mn,
        value_cr,
        AVG(volume_mn) OVER (ORDER BY day_date ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) AS vol_trend,
        AVG(value_cr)  OVER (ORDER BY day_date ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) AS val_trend,
        COUNT(*)       OVER (ORDER BY day_date ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING) AS n
    FROM dbo.daily_upi
)
SELECT
    DAY(day_date)  AS day_of_month,
    COUNT(*)       AS months_used,
    CAST(AVG(volume_mn / vol_trend * 100) AS DECIMAL(6,1)) AS volume_index,
    CAST(AVG(value_cr  / val_trend * 100) AS DECIMAL(6,1)) AS value_index
FROM d
WHERE n = 7
GROUP BY DAY(day_date)
ORDER BY day_of_month;