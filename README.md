# Zepto Retail Business Analytics

An end-to-end data analytics portfolio project using **SQL Server, Python, Excel and Power BI**.

**Prepared by Manoj Putkapu**

## Project Overview

This project analyses a supplied quick-commerce retail dataset to understand sales, revenue, profitability, customer purchasing behaviour, product and category performance, store operations, delivery efficiency, payment methods and promotions.

The objective is to transform raw transactional data into reliable KPIs, interactive dashboards and actionable business recommendations.

> This is a portfolio analysis of a supplied dataset covering January 2023 to April 2025, not an official or audited Zepto company report.

## Technology Stack

| Tool | Application |
|---|---|
| SQL Server / SSMS | Data import, cleaning, fact and dimension tables, constraints, joins, business queries, views, stored procedure and indexes |
| Python / Jupyter Notebook | SQL connection, exploratory data analysis, KPI calculation, aggregation, visualisation and Excel export |
| Microsoft Excel | 11 analytical summary worksheets and a four-chart management dashboard |
| Power BI | Star schema, DAX measures, interactive dashboards, drill-through, slicers and navigation |

## Dataset

The project uses six related CSV datasets.

| Dataset | Records |
|---|---:|
| Sales | 313,480 |
| Customers | 25,000 |
| Products | 2,200 |
| Stores | 180 |
| Payments | 5 |
| Promotions | 120 |
| **Total source records** | **340,985** |

The analytical grain is one record per unique order ID. The source tables include financial, customer, product, geographic, delivery and promotion attributes.

## Project Architecture

```mermaid
flowchart TD
    A[Six CSV source files] --> B[SQL Server raw tables]
    B --> C[Clean schema]
    C --> D[Analytics fact and dimension tables]
    D --> E[SQL queries and views]
    E --> F[Python exploratory analysis]
    F --> G[Excel summaries and dashboard]
    D --> H[Power BI model and DAX]
    H --> I[Interactive Power BI reports]
    E --> J[KPI reconciliation]
    F --> J
    G --> J
    I --> J
```

## Key Performance Indicators

| KPI | Source-data result |
|---|---:|
| Total orders | 313,480 |
| Delivered orders | 291,514 |
| Gross sales | ₹8.91 crore |
| Net revenue | ₹7.36 crore |
| Reported profit | ₹35.83 lakh |
| Profit margin | 4.87% |
| Average order value | ₹252.44 |
| Purchasing customers | 24,999 |
| Units sold | 873,386 |
| Delivery success rate | 92.99% |
| On-time delivery rate | 48.17% |
| Average delivery time | 21.00 minutes |

Financial KPIs and purchasing activity use delivered orders; total orders and delivery success use all statuses. Amounts are rounded from the source CSVs; local report totals may differ slightly due to SQL precision.

## Power BI Dashboard Pages

The report includes **7 main dashboard pages and 3 drill-through detail pages**, with 51 documented DAX measures.

| Main dashboard | Business purpose |
|---|---|
| Executive Overview | Revenue, profit, order volume and major KPIs |
| Sales and Revenue Trend | Monthly and quarterly trends, growth and ordering patterns |
| Customer Analysis | Customer segments, purchasing and repeat behaviour |
| Product and Category Performance | Product revenue, category contribution and profitability |
| Store and Delivery Performance | Store revenue, delivery time and service-level performance |
| Payment and Promotion Analysis | Payment preferences, discounts and promotion performance |
| Order Status and Data Quality | Delivered, cancelled, returned and incomplete orders |

**Drill-through pages:** Customer Detail, Product Detail and Store Detail.

Dashboard screenshots, when included, illustrate the report pages and model.

## Business Insights

- **Revenue concentration:** Beverages, Grocery and Health & Wellness contribute 56.10% of delivered net revenue.
- **Customer behaviour:** Regular customers account for 59.72% of revenue.
- **Store performance:** Chennai leads city-level revenue at approximately ₹1.15 crore.
- **Payment preferences:** UPI represents 65.20% of delivered orders.
- **Delivery efficiency:** Only 48.17% of delivered orders meet the 20-minute analytical threshold.
- **Revenue trend:** Revenue grew 0.84% in 2024 versus 2023; January–April 2025 declined 2.90% versus the comparable 2024 period.
- **Promotion and data quality:** 27,667 delivered orders report discounts exceeding gross sales and negative profit, requiring validation.

## Recommendations

1. Validate discount eligibility and the reported profit calculation.
2. Investigate delivery delays by store and time slot.
3. Protect availability of high-revenue product categories.
4. Monitor repeat purchasing and customer-segment performance.
5. Compare stores using revenue per store and delivery quality.
6. Evaluate promotion profitability with appropriate comparison data rather than treating revenue as incremental marketing ROI.

## Project Files

The project is organised into SQL scripts, Python notebook, Excel workbook, Power BI report, documentation and dashboard screenshots.

## How to Run

1. Import the six authorised CSV files into SQL Server and execute the SQL preparation and analytics scripts.
2. Set up the Python environment with pandas, numpy, sqlalchemy, pyodbc, matplotlib and openpyxl. Update the local SQL Server connection configuration before running the notebook.
3. Open the generated Excel summary workbook.
4. Open the Power BI report, update the SQL Server data source to your instance and refresh the model.
5. Reconcile KPIs using identical date and order-status filters.

## Validation and Limitations

Eight core KPIs were reconciled across SQL Server, Python, Excel and Power BI during the project. The source dataset includes one incomplete order and an unmatched promotion reference. Financial anomalies require further review before operational use. Advanced cohort analysis, RFM segmentation, configurable delivery SLA and production automation are potential future enhancements.

Raw datasets and imported customer records should only be shared with appropriate authorisation. Credentials and personal customer information must not be published.

## Author

**Manoj Putkapu**  
Data Analytics Portfolio Project
