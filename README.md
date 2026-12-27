# Zippto Night Owl Analytics

### Night-Time Business Performance & Free-Delivery Experiment Analysis

An end-to-end data analytics project evaluating Zippto's Night Owl food delivery operations across four cities. This project combines Python, SQL, statistical hypothesis testing, and Power BI to analyse business performance, customer behaviour, operational efficiency, unit economics, and promotional impact.

## Project Overview

This project analyses approximately **340,000 raw order records** to evaluate the performance of Zippto's Night Owl operations following its launch on 28 September 2026.

The analysis focuses on identifying differences between night-time and daytime business performance, understanding customer purchasing behaviour, evaluating city-level performance, and measuring the impact of a randomized free-delivery experiment.

**Analysis Period:** 28 September – 22 November 2026

**Night Definition:** 00:00–03:59 IST  
**Day Definition:** 04:00–23:59 IST

## Key Business Findings

The analysis revealed significant differences in customer behaviour, operational performance, and unit economics between night-time and daytime operations.

| Metric | Result |
|---|---:|
| Cleaned Delivered Orders | 316,981 |
| Delivered Orders Since Launch | 173,726 |
| Night Order Share | 16.89% |
| Night Average Order Value | ₹475.08 |
| Day Average Order Value | ₹575.30 |
| Night On-Time Delivery Rate | 80.31% |
| Day On-Time Delivery Rate | 66.58% |
| Night Contribution Margin per Order | −₹21.52 |
| Day Contribution Margin per Order | ₹97.17 |
| Night Repeat Customer Rate | 85.72% |
| Night Refund Rate | 2.72% |
| Free-Delivery Experiment Lift | +14.85% |

### Key Insights

- Night-time orders represent 16.89% of total order volume.
- Night-time customers have a lower average order value than daytime customers.
- Night-time deliveries demonstrate a higher on-time delivery rate.
- Despite strong repeat customer engagement, night-time operations generate a negative contribution margin per order.
- The free-delivery experiment generated a statistically significant increase in night-time ordering activity.

## City-Level Performance

City-level analysis was conducted to understand revenue distribution and identify opportunities for operational improvement.

| City | Net GMV |
|---|---:|
| Bengaluru | ₹3.21 Cr |
| Mumbai | ₹2.92 Cr |
| Gurugram | ₹1.70 Cr |
| Hyderabad | ₹1.68 Cr |

**Key Observations:**

- Bengaluru recorded the highest net GMV among the four cities.
- Mumbai ranked second in net GMV.
- Hyderabad recorded the weakest night-time contribution margin per order.
- Hyderabad and Gurugram present opportunities for further cost and operational optimisation.

## Free-Delivery Experiment Analysis

A randomized experiment was conducted to evaluate whether offering free delivery increases night-time ordering activity.

The experiment compared night orders per assigned customer across two groups.

| Experiment Group | Night Orders per Assigned User |
|---|---:|
| Control Group | 0.6501 |
| Free-Delivery Group | 0.7467 |

### Statistical Results

| Statistical Metric | Result |
|---|---:|
| Observed Experiment Lift | +14.85% |
| Welch's t-statistic | 6.3914 |
| Significance Level | 5% |
| Statistical Outcome | Significant |

The experiment demonstrated a **14.85% increase in night-time orders per assigned customer** for the free-delivery group compared with the control group.

Welch's independent two-sample t-test indicated that the observed difference was statistically significant at the 5% significance level.

**Business Interpretation:**

Free delivery appears to be an effective mechanism for increasing night-time demand. However, increased order volume does not necessarily translate into higher profitability. The additional delivery subsidy and its impact on contribution margin must be evaluated before expanding the promotion.

## Technology Stack

| Category | Technologies |
|---|---|
| Programming | Python |
| Data Manipulation | Pandas, NumPy |
| Database & Query Engine | DuckDB |
| Data Analysis | SQL |
| Statistical Testing | SciPy |
| Development Environment | Jupyter Notebook |
| Business Intelligence | Microsoft Power BI |
| Dashboard Calculations | DAX |
| Version Control | Git, GitHub |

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
└── .gitignore
```

## Live Power BI Dashboard

**[View Interactive Power BI Dashboard](https://app.powerbi.com/view?r=eyJrIjoiZDI5NDdlZTgtNzU5MC00NWJiLTlkMWItMGMzZDgzNDFhMDViIiwidCI6ImUxNGU3M2ViLTUyNTEtNDM4OC04ZDY3LThmOWYyZTJkNWE0NiIsImMiOjEwfQ%3D%3D)**

The interactive dashboard consists of five analytical sections:

1. **Executive Overview** – Overall business performance and key performance indicators.
2. **City Performance** – City-level revenue, order distribution, and operational comparisons.
3. **Customer Behaviour** – Ordering patterns, repeat customers, and customer engagement.
4. **Unit Economics** – Contribution margins, order value, and financial performance.
5. **Experiment Analysis** – Free-delivery experiment results and promotional impact.

## Project Reports

The project includes two business-focused deliverables:

- **Detailed Business Analytics Report:** Comprehensive documentation of the analysis, methodology, findings, and business insights.
- **CFO Executive Memo:** A concise executive-level summary of the major findings and strategic recommendations.

## Key Business Recommendations

Based on the analytical findings, the following actions are recommended:

1. **Improve Night-Time Unit Economics:** Address the negative contribution margin before aggressively expanding night-time operations.
2. **Prioritise City-Level Optimisation:** Investigate delivery costs and operational inefficiencies in Hyderabad and Gurugram.
3. **Investigate Night-Time Refunds:** Identify the underlying causes of refunds and implement measures to improve order quality.
4. **Evaluate Promotional Profitability:** Assess incremental contribution margin after accounting for free-delivery subsidies.
5. **Strengthen Customer Retention:** Leverage the high night-time repeat customer rate through targeted engagement strategies.

## Conclusion

Zippto Night Owl Analytics demonstrates an end-to-end data analytics workflow, covering raw data cleaning, exploratory analysis, SQL-based business metrics, statistical hypothesis testing, and interactive Power BI reporting.

The findings highlight an important business challenge: **night-time operations generate meaningful customer engagement and incremental demand, but their financial sustainability requires improvement.**

By combining operational insights, customer behaviour analysis, and statistical experimentation, this project demonstrates how data analytics can support evidence-based business decisions and improve financial and operational performance.

---

*Developed as an end-to-end data analytics portfolio project using Python, SQL, statistical analysis, and Power BI.*
