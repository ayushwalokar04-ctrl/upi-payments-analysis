CREATE DATABASE UPI_TRENDS
GO
USE UPI_TRENDS
GO

CREATE TABLE dbo.monthly_upi(
month_start DATE PRIMARY KEY,
bank_live Int NOT NULL,
volume_mn DECIMAL(10,2) NOT NULL,
value_cr DECIMAL(12,2) NOT NULL
);

CREATE TABLE dbo.daily_upi(
day_date DATE PRIMARY KEY,
volume_mn DECIMAL(10,2) NOT NULL,
value_cr DECIMAL(12,2) NOT NULL
);