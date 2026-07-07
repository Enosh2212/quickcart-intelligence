# QuickCart Intelligence: 1M+ Quick Commerce Revenue, Delivery & Customer Analytics

## Professional Summary
QuickCart Intelligence is a Data Analyst portfolio project focused on revenue performance, delivery operations, customer ratings, and city-level growth patterns in the quick-commerce industry. The project is designed to demonstrate practical SQL, Python, Excel/Power BI planning, KPI development, and business insight communication for a fresher Data Analyst CV.

The analysis is inspired by operating models used by platforms such as Blinkit, Zepto, Swiggy Instamart, Dunzo, BigBasket, JioMart, Amazon Now, and Flipkart Minutes.

## Business Problem
Quick-commerce companies compete on speed, availability, pricing, and customer experience. As order volume grows across cities and platforms, leadership needs a structured way to understand which markets drive revenue, where delivery SLAs are breaking, how discounts influence order value, and which operational factors affect customer satisfaction.

## Objective
Build an analytics-ready repository that can support a complete business case study, SQL KPI analysis, Python data cleaning workflow, and future Power BI dashboard. The goal is to convert raw quick-commerce order data into clear, resume-ready business insights.

## Dataset Overview
The project expects a transaction-level quick-commerce dataset with order, customer, company, city, product, payment, delivery, discount, and rating fields.

Expected source file:

```text
data/raw/quick_commerce_data.csv
```

Large raw and processed datasets are intentionally excluded from GitHub using `.gitignore`.

## Tools Used
- SQL for KPI development, aggregation, window functions, and SLA analysis
- Python for data cleaning, feature engineering, and summary table generation
- Pandas and NumPy for data manipulation
- Matplotlib for basic trend visualization
- Power BI or Excel for dashboard creation
- Git and GitHub for version control and project presentation

## Key KPIs
- Total orders
- Total revenue
- Average order value
- Revenue by company
- Revenue by city
- Daily revenue trend
- Average delivery time
- Late delivery percentage
- Cancellation percentage
- Average customer rating
- Discount-to-revenue ratio
- Revenue by product category

## Analysis Areas
- Revenue performance by company, city, category, and date
- Delivery speed and SLA performance
- City-wise demand concentration
- Company-wise operating performance
- Customer rating patterns
- Discount impact on order value
- Distance and delivery delay relationship
- Cancellation and operational bottleneck analysis

## Dashboard Pages Planned
1. Executive Overview
2. Delivery Operations
3. City & Company Performance
4. Product & Customer Insights
5. Business Recommendations

## SQL Skills Demonstrated
- Table schema design
- Aggregation with `GROUP BY`
- KPI calculations
- Conditional logic using `CASE WHEN`
- Common Table Expressions
- Window functions and ranking
- Date-based trend analysis
- SLA and cancellation analysis

## Python Skills Demonstrated
- Loading CSV data with pandas
- Inspecting shape, columns, nulls, and duplicates
- Cleaning column names
- Creating calculated fields
- Building summary tables
- Exporting processed CSV outputs
- Preparing data for BI dashboards

## Business Recommendations
After running the analysis on the final dataset, this section can be updated with exact values. The expected recommendation areas include:

- Prioritize high-revenue cities for inventory depth and delivery capacity.
- Monitor companies or city clusters with consistently higher delivery delays.
- Optimize discounts by comparing incremental revenue against discount cost.
- Improve SLA compliance in areas where delivery delays reduce customer ratings.
- Use product category performance to support assortment and stocking decisions.

## Folder Structure
```text
quickcart-intelligence/
|-- README.md
|-- CASE_STUDY.md
|-- requirements.txt
|-- .gitignore
|-- data/
|   |-- raw/
|   |   |-- README.md
|   |-- processed/
|   |   |-- README.md
|-- notebooks/
|   |-- 01_quickcart_analysis.ipynb
|-- sql/
|   |-- schema.sql
|   |-- quickcart_kpi_queries.sql
|-- reports/
|   |-- business_insights.md
|   |-- dashboard_requirements.md
|-- dashboard/
|   |-- README.md
|-- assets/
|   |-- README.md
```

## How to Run
1. Clone the repository.
2. Add the raw dataset as `data/raw/quick_commerce_data.csv`.
3. Install dependencies:

```bash
pip install -r requirements.txt
```

4. Open the notebook:

```bash
jupyter notebook notebooks/01_quickcart_analysis.ipynb
```

5. Run SQL queries from `sql/quickcart_kpi_queries.sql` after loading the data into a database table named `quick_commerce_orders`.

## Resume-Ready Project Description
Developed an end-to-end quick-commerce analytics case study using SQL, Python, and Power BI planning to analyze revenue, delivery performance, city-level demand, company performance, customer ratings, discounts, and operational bottlenecks. Designed KPI queries, data cleaning workflow, business insight reports, and dashboard requirements for a professional Data Analyst portfolio project.

## Author
**Enosh David Singh**  
Data Analyst | SQL | Python | Power BI | Excel  
GitHub: [https://github.com/Enosh2212](https://github.com/Enosh2212)
