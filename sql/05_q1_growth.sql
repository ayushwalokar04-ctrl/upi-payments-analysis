USE UPI_TRENDS

-- COMPUTES MONTH-ON-MONTH_volume_PERCENTAGE, YEAR-ON-YEAR_volume_PERCENTAGE, YEAR-ON-YEAR_value_PERCENTAGE
SELECT month_start,
volume_mn,
value_cr,
LAG(volume_mn,1) OVER (ORDER BY	month_start) AS prev_month_volume,
LAG(volume_mn,12) OVER (ORDER BY month_start) AS same_month_last_year_volume,
CAST ((volume_mn / LAG(volume_mn,1) OVER (ORDER BY	month_start) - 1 ) * 100 AS decimal(6,2)) AS mom_volume_pct,
CAST ((volume_mn / LAG(volume_mn,12) OVER (ORDER BY	month_start) - 1 ) * 100 AS decimal(6,2)) AS yoy_volume_pct,
CAST ((value_cr / LAG(value_cr,12) OVER (ORDER BY	month_start) - 1 ) * 100 AS decimal(6,2)) AS yoy_value_pct
FROM dbo.monthly_upi
ORDER BY month_start



-- COMPUTES AVERAGE OF YEAR-ON-YEAR_volume_PERCENTAGE AND YEAR-ON-YEAR_value_PERCENTAGE
;WITH growth AS (
    SELECT
        month_start,
        CAST((volume_mn / LAG(volume_mn, 12) OVER (ORDER BY month_start) - 1) * 100 AS DECIMAL(6,2)) AS yoy_volume_pct,
        CAST((value_cr  / LAG(value_cr, 12)  OVER (ORDER BY month_start) - 1) * 100 AS DECIMAL(6,2)) AS yoy_value_pct
    FROM dbo.monthly_upi
)
SELECT
    YEAR(month_start)                   AS yr,
    COUNT(*)                            AS months,
    CAST(AVG(yoy_volume_pct) AS DECIMAL(6,2)) AS avg_yoy_volume_pct,
    CAST(AVG(yoy_value_pct)  AS DECIMAL(6,2)) AS avg_yoy_value_pct
FROM growth
WHERE yoy_volume_pct IS NOT NULL
GROUP BY YEAR(month_start)
ORDER BY yr;



-- COMPUTES THE RATE OF CHANGE 
SELECT
    month_start,
    volume_mn,
    value_cr,
    CAST((value_cr * 10000000) / (volume_mn * 1000000) AS DECIMAL(10,2)) AS avg_ticket_rs
FROM dbo.monthly_upi
ORDER BY month_start;