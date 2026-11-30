USE UPI_TRENDS

;WITH g AS (
    SELECT
        month_start,
        bank_live,
        volume_mn,
        CAST((bank_live * 1.0 / LAG(bank_live, 12) OVER (ORDER BY month_start) - 1) * 100 AS DECIMAL(6,2)) AS yoy_banks_pct,
        CAST((volume_mn / LAG(volume_mn, 12) OVER (ORDER BY month_start) - 1) * 100 AS DECIMAL(6,2))       AS yoy_volume_pct,
        CAST(volume_mn / bank_live AS DECIMAL(8,2)) AS volume_per_bank_mn
    FROM dbo.monthly_upi
)
SELECT
    YEAR(month_start)                              AS yr,
    MIN(bank_live)                                AS banks_lowest,
    MAX(bank_live)                                AS banks_highest,
    CAST(AVG(yoy_banks_pct)  AS DECIMAL(6,2))      AS avg_yoy_banks_pct,
    CAST(AVG(yoy_volume_pct) AS DECIMAL(6,2))      AS avg_yoy_volume_pct,
    CAST(AVG(volume_per_bank_mn) AS DECIMAL(8,2))  AS avg_volume_per_bank_mn
FROM g
GROUP BY YEAR(month_start)
ORDER BY yr;