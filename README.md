# UPI Payments Analysis: Growth, Payment Size and Timing (2021–2026)

![Overview page](images/overview.png)

## About this project

I analysed six years of India's UPI payment data to answer business questions that a product or
strategy team would ask: how fast UPI is growing, how payment sizes are changing, and when people pay.
I used official NPCI data, cleaned it in Excel Power Query, analysed it in SQL Server and built a
three-page Power BI dashboard.

## Business questions

1. Is UPI growth speeding up or slowing down?
2. Is the average payment getting bigger or smaller?
3. Are some months busier than others, once growth is removed?
4. Which days of the week and month are busiest?
5. Is growth still driven by new banks joining?
6. Which days broke the normal pattern, and why?

## Key findings

| # | Finding | Evidence |
|---|---|---|
| 1 | Growth is slowing | Yearly volume growth fell from 94.50% (2022) to 24.03% (2026) |
| 2 | Payments are getting smaller | Average payment fell from ₹1,855 (2021) to ₹1,273 (2026) |
| 3 | Seasonality is weak | No month is more than about 2% from trend; October is highest, July lowest |
| 4 | Weekly and monthly rhythm is strong | Sundays move about 21% less money; days 1–2 of the month are busiest |
| 5 | Growth comes from deeper use, not more banks | Payments per bank rose from 13.33 Mn to 31.75 Mn a month |
| 6 | Unusual days are mostly predictable | 29 flagged days: festivals, salary days, Covid-era Sundays, one outage |

What each finding means for product and strategy teams, with limitations: [findings.md](findings.md)

## Method choices

These decisions change the answers, so they are worth stating:

- **Seasonality is measured after removing the trend.** UPI grows every month, so later months
  always look bigger in raw totals. Each month is compared with a 13-month centred moving average instead.
- **Correlation is checked on changes, not just levels.** Bank count and volume both rise over time,
  so their levels correlate at 0.98. Their month-to-month changes correlate at only 0.23,
  which shows that new banks no longer explain much of the growth.
- **Weekday and anomaly effects use a local baseline.** Each day is compared with the average of the
  days around it, so long-term growth does not distort the result.
- **The data starts in 2021.** This avoids an earlier change in how NPCI counted transactions.
- **Daily data was checked against monthly data.** Daily totals summed by month match the monthly
  volume within 0.004%.

Example: the seasonality query (`sql/07_q3_seasonality.sql`)

```sql
WITH m AS (
    SELECT month_start,
           volume_mn * 1.0 / DAY(EOMONTH(month_start)) AS avg_daily_volume
    FROM dbo.monthly_upi
),
t AS (
    SELECT month_start, avg_daily_volume,
           AVG(avg_daily_volume) OVER (ORDER BY month_start
               ROWS BETWEEN 6 PRECEDING AND 6 FOLLOWING) AS trend,
           COUNT(*) OVER (ORDER BY month_start
               ROWS BETWEEN 6 PRECEDING AND 6 FOLLOWING) AS n
    FROM m
)
SELECT DATENAME(MONTH, month_start) AS month_name,
       CAST(AVG(avg_daily_volume / trend * 100) AS DECIMAL(6,1)) AS seasonal_index
FROM t
WHERE n = 13
GROUP BY MONTH(month_start), DATENAME(MONTH, month_start);
```

## Data

Source: [NPCI UPI Product Statistics](https://www.npci.org.in/what-we-do/upi/product-statistics) (official, public)

| File | Rows | Columns | Period |
|---|---|---|---|
| `monthly_upi_clean.csv` | 70 | month_start, banks_live, volume_mn, value_cr | Jan 2021 – Oct 2026 |
| `daily_upi_clean.csv` | 2,010 | day_date, volume_mn, value_cr | May 2021 – Oct 2026 |

Volume is in millions of transactions. Value is in crore rupees (1 crore = 10 million rupees).

## Tools and workflow

| Step | Tool | What I did |
|---|---|---|
| 1. Cleaning | Excel Power Query | Combined 73 raw NPCI files, fixed types and units, checked for duplicates and gaps |
| 2. Loading | SQL Server Express | Created tables with primary keys, loaded with BULK INSERT, reconciled daily vs monthly |
| 3. Analysis | SQL (CTEs, window functions) | Growth, average payment, seasonality, weekday and day-of-month indexes, correlation, anomaly detection |
| 4. Dashboard | Power BI | Imported 4 SQL views into a 3-page dashboard with DAX measures |

## Dashboard

| Overview | Timing patterns | Drivers and disruptions |
|---|---|---|
| ![](images/overview.png) | ![](images/timing_patterns.png) | ![](images/drivers_disruptions.png) |

## Repository structure

```
dataset/   raw NPCI files (UPI/, daily/) and cleaned CSVs (Clean/)
sql/       scripts 01–16, in run order
powerbi/   UPI_TRENDS_DASHBOARD.pbix
images/    dashboard screenshots
docs/      detailed reports on cleaning and analysis (PDF)
findings.md
```

## How to reproduce

1. Create a database called `UPI_TRENDS` in SQL Server.
2. Run `sql/01` to `sql/04`. In `02_load_data.sql`, change the file paths to where you saved the CSVs.
3. Run `sql/05` to `sql/12` for the analysis, and `sql/13` to `sql/16` to create the views.
4. Open the `.pbix` file, go to **Transform data → Data source settings**, and point it to your SQL Server.

## Limitations

- National totals only, with no split by state, app or bank.
- Daily totals can hide outages that last a few hours.
- 2026 covers January to October only.
- The analysis is descriptive; explanations such as festivals and salary days are likely, not proven.

## Author

Ayush Walokar, Electronics and Telecommunication engineering graduate
[Email](mailto:ayushwalokar04@gmail.com)
