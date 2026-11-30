# UPI Payments Trends Dashboard (2021–2026)

An analysis of six years of India's UPI payment data, built with SQL Server and Power BI.
It answers six business questions for product and strategy analysts: how fast UPI is growing,
how payment sizes are changing, and when people pay.

![Overview page](images/overview.png)

## Business questions

1. Is UPI growth speeding up or slowing down?
2. Is the average payment getting bigger or smaller?
3. Are some months busier than others?
4. Which days of the week and month are busiest?
5. Is growth still driven by new banks joining?
6. Which days broke the normal pattern, and why?

## Key findings

- Yearly volume growth fell from 94.50% (2022) to 24.03% (2026).
- The average payment fell from ₹1,855 (2021) to ₹1,273 (2026).
- Seasonality is weak: no month is more than about 2% from trend.
- Sundays move about 21% less money; days 1–2 of the month are the busiest.
- Payments per bank rose from 13.33 Mn to 31.75 Mn a month, so growth now comes from deeper use, not more banks.
- 29 unusual days were found, mostly festivals, salary days and Covid-era Sundays, plus one reported outage.

Full write-up with explanations and limitations: [findings.md](findings.md)

## Data

Source: NPCI UPI Product Statistics (official, public).
- Monthly data: January 2021 to October 2026 (70 months): banks live, volume, value
- Daily data: May 2021 to October 2026 (2,010 days): volume, value

The analysis starts in 2021 to avoid an earlier change in how NPCI counted transactions.

## Tools and method

| Step | Tool | What was done |
|---|---|---|
| 1. Cleaning | Excel Power Query | Combined 77 raw files, fixed types and units, removed duplicates, exported clean CSVs |
| 2. Loading | SQL Server Express | Created tables, loaded with BULK INSERT, checked daily totals against monthly totals |
| 3. Analysis | SQL (CTEs, window functions) | YoY growth, average payment, 13-month moving-average seasonality, weekday and day-of-month indexes, correlation, anomaly detection |
| 4. Dashboard | Power BI | 4 SQL views imported into a 3-page dashboard |

## Dashboard pages

| Overview | Timing patterns | Drivers and disruptions |
|---|---|---|
| ![](images/overview.png) | ![](images/timing_patterns.png) | ![](images/drivers_disruptions.png) |

## Repository structure

```
dataset/   raw NPCI files (UPI/, daily/) and cleaned CSVs (Clean/)
sql/       scripts 01–16, in run order
powerbi/   UPI_TRENDS_DASHBOARD.pbix
images/    dashboard screenshots
docs/      detailed phase reports (PDF)
findings.md
```

## How to reproduce

1. Create a database called `UPI_TRENDS` in SQL Server.
2. Run `sql/01` to `sql/04`. In `02_load_data.sql`, change the file paths to where you saved the CSVs.
3. Run `sql/13` to `sql/16` to create the views.
4. Open the `.pbix` file. Go to **Transform data → Data source settings** and point it to your SQL Server.

## Limitations

National totals only, so there is no split by state, app or bank. Daily totals can hide short outages.
2026 covers January to October only. The analysis is descriptive and does not prove cause.

## Author

Ayush, Electronics and Telecommunication engineering graduate.
[LinkedIn](your-link-here) · [Email](mailto:your-email-here)