USE UPI_TRENDS

SELECT m.[month_start],
       m.[volume_mn],
       m.[value_cr],
       SUM(d.volume_mn) AS daily_volume_sum,
       CAST((SUM(d.volume_mn) / m.volume_mn - 1) * 100 AS DECIMAL(6,3)) AS volume_diff_pct,
       SUM(d.value_cr) AS daily_value_sum,
       CAST((SUM(d.value_cr) / m.value_cr - 1) * 100 AS DECIMAL(6,3))   AS value_diff_pct
FROM [UPI_TRENDS].[dbo].[monthly_upi] AS m
INNER JOIN 
[UPI_TRENDS].[dbo].[daily_upi] AS d
ON 
d.day_date >= m.month_start
AND d.day_date <  DATEADD(MONTH, 1, m.month_start)
GROUP BY m.month_start, m.volume_mn, m.value_cr
ORDER BY ABS(SUM(d.value_cr) / m.value_cr - 1) DESC;
