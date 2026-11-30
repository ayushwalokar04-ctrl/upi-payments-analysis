Use UPI_TRENDS


BULK INSERT dbo.monthly_upi
FROM 'C:\UPI_Trend_DataAnalysis project dataset\monthly_upi_clean.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');

BULK INSERT dbo.daily_upi
FROM 'C:\UPI_Trend_DataAnalysis project dataset\daily_upi_clean.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');

-- CODEPAGE = '65001': tells SQL the file is UTF-8.