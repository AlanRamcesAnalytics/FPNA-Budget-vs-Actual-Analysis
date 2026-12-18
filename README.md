# SaaS Budget vs. Actual Analysis

## Power BI Dashboard

![Power BI Dashboard](dashboard-preview.png)

**Tools:** Excel, SQL Server, Power BI  
**Data:** Simulated SaaS business financials (2025)  
**Project type:** Self-directed FP&A learning project

## Why I worked on this

I wanted to practice something a financial analyst does regularly: compare a budget with actual results and figure out what is driving the difference. I used a sample SaaS business to look at revenue and expenses across departments over 12 months.

## What I worked on

- Used Excel to organize monthly budget and actual figures, calculate differences, and flag favorable or unfavorable results.
- Looked at expenses by account and department, rather than only looking at the total.
- Wrote SQL queries to join budget and actual data, compare variances, and identify accounts with the biggest impact on profit. Some queries focus on January; another covers all 12 months.
- Created a Power BI dashboard to help review the results visually.

## What the numbers showed

| Measure | Full-year variance vs. budget |
| --- | ---: |
| Subscription revenue | **+$8,998** |
| Marketing expense | **+$70,960** *(unfavorable)* |
| Customer support expense | **+$18,000** *(unfavorable)* |
| R&D salaries | **+$21,000** *(unfavorable)* |
| Overall profit impact across modeled accounts | **-$95,839** *(unfavorable)* |

Revenue ended slightly above budget, but higher costs more than offset the benefit. Marketing was the largest unfavorable expense variance in this model.

If I were presenting this to management, I would want to understand why marketing costs ran above plan and whether the additional spending was generating enough customer growth or revenue to justify it.

These figures are calculated from the accompanying synthetic data and rounded to the nearest dollar. The profit impact is calculated from the revenue, cost of goods sold, and operating-expense accounts included in this model. It is not a complete company income statement.

## Project Files

| File | What it contains |
| --- | --- |
| [Excel Financial Model](SaaS_Variance_Analysis_System.xlsx) | Budget, actuals, variances, and driver analysis |
| [SQL Queries](budget_vs_actual_queries.sql) | Variance and profit-impact analysis |
| [Actual Data](actuals_variance.csv) | Simulated actual financial results |
| [Budget Data](budget_variance.csv) | Simulated budget figures |
| [Power BI Dashboard](SaaS_Variance_Analysis_Dashboard.pbix) | Interactive financial reporting dashboard |

## Using the SQL Files

The SQL script was written for Microsoft SQL Server and assumes the CSV files have been imported into tables called `actuals_variance` and `budget_variance`.

The monthly values need numeric column types. For easier importing, the CSV copies have had their dollar signs and thousands separators removed. The original amounts are unchanged.

The SQL script contains analysis queries rather than a complete automated database setup.

## What I Learned

This project helped me understand why a favorable revenue variance doesn't always mean a business performed better than expected.

I practiced identifying the individual drivers behind financial results, comparing favorable and unfavorable variances, and thinking about what additional information management would need before making a decision.

One thing that stood out to me was how revenue could finish above budget while profitability still decreased because expenses increased more than expected.

## How I Used AI

I completed this project as part of my FP&A learning process, using AI for explanations, guidance, troubleshooting, and help with building and reviewing the analysis.

I enjoy starting with a business question and working through how I could analyze it using financial models and data.

AI has been useful in helping me turn those ideas into working tools while continuing to develop my understanding of the financial concepts behind them.

I'm sharing the actual project files so others can see what I've worked on and how I'm applying what I'm learning.

---

*This is a self-directed learning project using simulated financial data, not actual company financial records.*
