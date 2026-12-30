# Payment Failure Analysis: Why Are Payments Failing?

A personal project on 1,000 fictional payments, using SQL and Power BI.

## Key finding
**UPI payments through Bank C fail 24.7% of the time**, against 6.3% to 10.8% at the other banks.
31 of those 38 failures (82%) are bank timeouts.

## Results
| Measure | Value |
|---|---|
| Total payments | 1,000 |
| Success rate | 88% (880 successful, 120 failed) |
| UPI failure rate | 12.6% |
| Card failure rate | 11.4% |
| NetBanking failure rate | 10.4% |

| Bank (UPI only) | Payments | Failed | Failure rate |
|---|---|---|---|
| Bank C | 154 | 38 | **24.7%** |
| Bank B | 157 | 17 | 10.8% |
| Bank D | 140 | 12 | 8.6% |
| Bank A | 159 | 10 | 6.3% |

## Dashboard
![Power BI dashboard](dashboard.png)

## SQL: why UPI fails at Bank C
![SQL query](sql_bank_c.png)

## What I would do next at work
1. Share the Bank C timeout data with the bank or gateway team.
2. Check whether the timeouts happen at particular times.
3. Consider routing traffic elsewhere or prompting another payment method during bank downtime.
4. Track the Bank C failure rate to see whether the fix works.

## Files
- `Payment Failure Dashboard.pbix`: Power BI dashboard
- `failure_analysis.sql`: SQL queries
- `payments.csv`: sample data

*All data is made up. No real customer, bank or company information is used.*
