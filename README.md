# Olist E-Commerce Analysis

SQL and Power BI analysis of 100,000+ orders from the Olist Brazilian e-commerce platform, investigating what drives revenue, delivery performance, and customer satisfaction.

## Business Questions
- What drives revenue, and how does it vary by category and payment type?
- How reliable is delivery performance, and where does it break down?
- Does delivery performance affect customer satisfaction?
- Which categories and regions have the biggest quality issues?

## Key Findings
- Health & Beauty leads revenue at R$1.26M
- 8.11% of orders arrive late — office furniture averages 20 days, more than double the platform average
- Late deliveries correlate strongly with bad reviews (21 days average for 1-star reviews vs 10 days for 5-star)
- Delivery performance varies sharply by seller state — Amazonas sellers average 48 days, nearly 4x the best-performing states


## Tools Used
SQL Server (T-SQL), Power BI (DAX, Power Query)

## Contents
- `/sql` — 14 queries covering revenue, delivery, satisfaction, and seller analysis
- `Olist_Ecommerce_Analysis.pdf` — exported dashboard (4 pages)

## Data Source
[Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle)
