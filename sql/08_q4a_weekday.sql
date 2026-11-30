USE UPI_TRENDS

-- computes deviation of volume and value from normal( normal as in for a indivisual week)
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
    DATEDIFF(DAY, '19000101', day_date) % 7 + 1 AS weekday_no,
    DATENAME(WEEKDAY, day_date)                AS weekday_name,
    COUNT(*)                                   AS days_used,
    CAST(AVG(volume_mn / vol_trend * 100) AS DECIMAL(6,1)) AS volume_index,
    CAST(AVG(value_cr  / val_trend * 100) AS DECIMAL(6,1)) AS value_index
FROM d
WHERE n = 7
GROUP BY DATEDIFF(DAY, '19000101', day_date) % 7 + 1, DATENAME(WEEKDAY, day_date)
ORDER BY weekday_no;