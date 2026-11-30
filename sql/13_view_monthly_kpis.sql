USE UPI_TRENDS;
GO

CREATE VIEW dbo.vw_monthly_kpis AS
SELECT
    month_start,
    banks_live,
    volume_mn,
    value_cr,
    CAST((volume_mn / LAG(volume_mn,12) OVER (ORDER BY month_start) - 1)*100 AS DECIMAL(6,2)) AS yoy_volume,
    CAST((value_cr  / LAG(value_cr,12)  OVER (ORDER BY month_start) - 1)*100 AS DECIMAL(6,2)) AS yoy_value,
    CAST((value_cr*10000000)/(volume_mn*1000000) AS DECIMAL(10,2)) AS avg_ticket_rs,
    CAST(volume_mn / banks_live AS DECIMAL(10,2)) AS volume_per_bank_mn
FROM dbo.monthly_upi;
GO

-- TEST 
SELECT TOP 15 * FROM dbo.vw_monthly_kpis ORDER BY month_start;