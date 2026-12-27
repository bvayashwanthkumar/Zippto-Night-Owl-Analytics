# Zippto Night Owl Analytics

### Night-Time Business Performance & Free-Delivery Experiment Analysis

An end-to-end data analytics project evaluating Zippto's Night Owl food delivery operations across four cities. The project combines Python, SQL, statistical testing and Power BI to analyse business performance, customer behaviour, operational efficiency and promotional impact.

## Project Overview

The analysis covers approximately 340,000 raw order records and evaluates the performance of night-time operations following the Night Owl launch on 28 September 2026.

**Analysis period:** 28 September – 22 November 2026

**Night definition:** 00:00–03:59 IST  
**Day definition:** 04:00–23:59 IST

## Key Business Findings

| Metric | Result |
|---|---:|
| Cleaned Delivered Orders | 316,981 |
| Delivered Orders Since Launch | 173,726 |
| Night Order Share | 16.89% |
| Night Average Order Value | ₹475.08 |
| Day Average Order Value | ₹575.30 |
| Night On-Time Delivery | 80.31% |
| Day On-Time Delivery | 66.58% |
| Night Contribution Margin / Order | −₹21.52 |
| Day Contribution Margin / Order | ₹97.17 |
| Night Repeat Customer Rate | 85.72% |
| Night Refund Rate | 2.72% |
| Free-Delivery Experiment Lift | +14.85% |

## City-Level Performance

Bengaluru recorded the highest net GMV, while Hyderabad recorded the weakest night contribution margin per order.

| City | Net GMV |
|---|---:|
| Bengaluru | ₹3.21 Cr |
| Mumbai | ₹2.92 Cr |
| Gurugram | ₹1.70 Cr |
| Hyderabad | ₹1.68 Cr |

## Experiment Analysis

A randomized free-delivery experiment compared night orders per assigned customer.

- Control group: 0.6501 night orders per assigned user.
- Free-delivery group: 0.7467 night orders per assigned user.
- Observed lift: +14.85%.
- Welch's t-statistic: 6.3914.
- Statistical result: Significant at the 5% level.

The result indicates increased night-time demand under free delivery. However, promotional profitability must be evaluated separately.

## Technology Stack

- Python
- Pandas and NumPy
- DuckDB
- SQL
- SciPy
- Jupyter Notebook
- Microsoft Power BI
- DAX
- Git and GitHub

## Project Structure

```text
Zippto-Night-Owl/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_business_metrics.ipynb
│   └── 03_experiment_significance.ipynb
│
├── sql/
│   └── business_metrics.sql
│
├── dashboard/
│   └── Zippto_Night_Owl_Analytics.pbix
│
├── reports/
│   ├── Zippto_Night_Owl_Report.pdf
│   └── Zippto_CFO_Memo.pdf
│
├── README.md
├── requirements.txt
└── .gitignore```

## Live Power BI Dashboard

**[Open Interactive Dashboard](https://app.powerbi.com/view?r=eyJrIjoiZDI5NDdlZTgtNzU5MC00NWJiLTlkMWItMGMzZDgzNDFhMDViIiwidCI6ImUxNGU3M2ViLTUyNTEtNDM4OC04ZDY3LThmOWYyZTJkNWE0NiIsImMiOjEwfQ%3D%3D)**

The dashboard provides interactive views of:

1. Executive Overview
2. City Performance
3. Customer Behaviour
4. Unit Economics
5. Experiment Analysis

## Reports

- Detailed Business Analytics Report
- One-Page CFO Executive Memo

## Key Business Recommendation

Optimise night-time unit economics before aggressively scaling operations. Prioritise Hyderabad and Gurugram for cost optimisation, investigate night-time refunds and evaluate free-delivery campaigns based on incremental profitability.

## Conclusion

This project demonstrates an end-to-end analytical workflow, from raw data cleaning and SQL-based business analysis to statistical experimentation and interactive business intelligence reporting.

The analysis highlights how data-driven decisions can help businesses balance customer demand, operational efficiency and financial sustainability.