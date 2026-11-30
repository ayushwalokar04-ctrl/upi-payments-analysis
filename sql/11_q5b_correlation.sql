USE UPI_TRENDS

;WITH c AS (
    SELECT
        CAST(bank_live AS FLOAT) AS x,
        CAST(volume_mn  AS FLOAT) AS y,
        CAST(bank_live AS FLOAT) / LAG(bank_live) OVER (ORDER BY month_start) - 1 AS dx,
        CAST(volume_mn / DAY(EOMONTH(month_start)) AS FLOAT)
          / LAG(volume_mn / DAY(EOMONTH(month_start))) OVER (ORDER BY month_start) - 1 AS dy
    FROM dbo.monthly_upi
)
SELECT
    'levels' AS measure,
    (COUNT(*) * SUM(x*y) - SUM(x) * SUM(y))
    / SQRT((COUNT(*) * SUM(x*x) - SQUARE(SUM(x))) * (COUNT(*) * SUM(y*y) - SQUARE(SUM(y)))) AS correlation
FROM c
UNION ALL
SELECT
    'monthly changes',
    (COUNT(*) * SUM(dx*dy) - SUM(dx) * SUM(dy))
    / SQRT((COUNT(*) * SUM(dx*dx) - SQUARE(SUM(dx))) * (COUNT(*) * SUM(dy*dy) - SQUARE(SUM(dy))))
FROM c
WHERE dx IS NOT NULL;