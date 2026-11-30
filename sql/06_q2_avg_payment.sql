USE UPI_TRENDS;
GO

-- computes the average ticket size (i.e avg. amount per transaction) for each month
SELECT
    month_start,
    volume_mn,
    value_cr,
    CAST((value_cr * 10000000) / (volume_mn * 1000000) AS DECIMAL(10,2)) AS avg_ticket_rs
FROM dbo.monthly_upi
ORDER BY month_start;


-- computes average ticket size for each year
;WITH ticket AS (
    SELECT
        month_start,
        CAST((value_cr * 10000000) / (volume_mn * 1000000) AS DECIMAL(10,2)) AS avg_ticket_rs
    FROM dbo.monthly_upi
)
SELECT
    YEAR(month_start)                       AS yr,
    CAST(AVG(avg_ticket_rs) AS DECIMAL(10,0)) AS avg_ticket_rs,
    CAST(MIN(avg_ticket_rs) AS DECIMAL(10,0)) AS lowest_month,
    CAST(MAX(avg_ticket_rs) AS DECIMAL(10,0)) AS highest_month
FROM ticket
GROUP BY YEAR(month_start)
ORDER BY yr;