# QuickCart Intelligence Case Study

## 1. Executive Summary
QuickCart Intelligence is a business analytics case study for a quick-commerce order dataset covering revenue, delivery performance, city trends, company performance, discounts, ratings, and operational bottlenecks. The project is structured to show how a Data Analyst can convert raw transactional data into clear KPIs, dashboard requirements, and business recommendations.

Exact numerical findings will be added after the final dataset is loaded and the analysis is executed.

## 2. Business Context
Quick-commerce platforms compete by promising fast delivery, wide product availability, attractive discounts, and a reliable customer experience. In this market, small delivery delays or poor city-level execution can directly affect customer ratings, repeat orders, and revenue growth.

The dataset is inspired by quick-commerce companies such as Blinkit, Zepto, Swiggy Instamart, Dunzo, BigBasket, JioMart, Amazon Now, and Flipkart Minutes.

## 3. Problem Statement
The business needs a structured analytics framework to answer:

- Which cities and companies generate the highest revenue?
- Which locations have delivery delays or SLA failures?
- How do discounts affect revenue and order value?
- Are customer ratings linked to delivery performance?
- Where should operations, inventory, and marketing teams focus?

## 4. Project Objectives
- Create a clean data model for quick-commerce order analysis.
- Build SQL queries for business KPIs and operational metrics.
- Prepare a Python workflow for data cleaning and summary exports.
- Define dashboard pages for executive and operational reporting.
- Convert analysis into business insights suitable for a Data Analyst portfolio.

## 5. Dataset Understanding
The expected dataset contains order-level records with customer, company, city, product, payment, delivery, discount, rating, and status details.

Important fields include:

- `order_id`
- `customer_id`
- `company`
- `city`
- `order_date`
- `order_time`
- `category`
- `product_name`
- `quantity`
- `order_value`
- `discount_amount`
- `delivery_time_min`
- `promised_delivery_time_min`
- `distance_km`
- `customer_rating`
- `payment_method`
- `order_status`

## 6. Data Cleaning Approach
The planned cleaning workflow includes:

- Standardizing column names to lowercase snake case.
- Checking missing values in delivery, rating, discount, and order status fields.
- Removing duplicate order records.
- Converting date and time columns into proper data types.
- Creating calculated fields such as revenue, delivery delay, late delivery flag, and order month.
- Exporting cleaned data and summary tables to `data/processed/`.

## 7. KPI Framework
The KPI framework is divided into commercial, operational, customer, and product metrics.

Commercial KPIs:

- Total revenue
- Total orders
- Average order value
- Revenue by company
- Revenue by city
- Revenue by category

Operational KPIs:

- Average delivery time
- Late delivery percentage
- Cancellation percentage
- SLA performance by company and city
- Delivery delay by distance band

Customer KPIs:

- Average customer rating
- Rating by delivery delay group
- Rating by company
- Rating by city

Discount KPIs:

- Total discount amount
- Discount-to-revenue ratio
- Average order value with and without discount

## 8. Revenue Analysis
Revenue analysis will identify which companies, cities, dates, and product categories contribute most to overall business performance.

After running the analysis, this section can be updated with exact values for:

- Highest revenue company
- Highest revenue city
- Top-performing product categories
- Daily and monthly revenue trends
- Average order value by company and city

## 9. Delivery Performance Analysis
Delivery performance analysis focuses on actual delivery time compared with promised delivery time.

The analysis will measure:

- Average delivery time by company
- Average delivery time by city
- Late delivery percentage
- Delivery delay in minutes
- Distance impact on delivery speed

This section will help identify whether delivery issues are company-specific, city-specific, or related to distance and order density.

## 10. City-Wise Performance Analysis
City-wise analysis will compare revenue, order volume, AOV, delivery performance, cancellation rate, and rating performance across markets.

Expected insight categories:

- High revenue cities
- Cities with strong demand but weak delivery performance
- Cities with lower order volume but high customer satisfaction
- Markets requiring operational expansion or process improvement

## 11. Company-Wise Performance Analysis
Company-wise analysis will compare platform performance across revenue, delivery time, SLA compliance, customer ratings, and cancellations.

Expected insight categories:

- Revenue leaders
- Companies with faster average delivery
- Companies with better customer ratings
- Companies with higher cancellation or late delivery rates

## 12. Customer Rating Analysis
Customer ratings are used as a customer experience signal.

The analysis will explore:

- Average rating by company
- Average rating by city
- Rating difference between on-time and late deliveries
- Rating patterns across delivery delay groups

After running the analysis, exact rating differences can be added to support the final recommendations.

## 13. Operational Bottlenecks
Potential bottlenecks to investigate include:

- Late deliveries in high-order cities
- Longer delivery times for higher-distance orders
- High cancellations in specific cities or companies
- Discount-heavy orders that do not improve AOV enough
- Product categories with high revenue but operational delays

## 14. Dashboard Design Plan
The dashboard will be designed for business stakeholders and recruiters reviewing the project.

Planned pages:

1. Executive Overview
2. Delivery Operations
3. City & Company Performance
4. Product & Customer Insights
5. Business Recommendations

Each dashboard page will focus on decision-making rather than only visual reporting.

## 15. Key Business Insights
After running the analysis, this section can be updated with exact values. Expected insight themes include:

- Revenue concentration in major cities
- Delivery bottlenecks affecting ratings
- Company-level differences in SLA compliance
- Discount usage patterns by company and category
- Product categories driving high-value orders

## 16. Recommendations
Expected recommendation categories:

- Increase delivery capacity in high-revenue cities with SLA issues.
- Reduce operational delays for distance-heavy delivery zones.
- Optimize discounts by monitoring revenue lift and AOV impact.
- Prioritize product categories that combine high revenue with stable delivery performance.
- Use customer rating patterns to identify cities requiring service quality improvement.

## 17. Limitations
- Exact results depend on the final dataset quality and coverage.
- The project does not claim real company performance unless validated with actual data.
- External factors such as weather, traffic, inventory stockouts, and delivery partner availability may not be available in the dataset.
- Dashboard screenshots will be added only after a real dashboard is built.

## 18. Future Scope
- Build a Power BI dashboard using the processed dataset.
- Add customer cohort and repeat purchase analysis if customer history is available.
- Add geospatial city or zone-level delivery analysis.
- Create predictive models for late delivery or cancellation risk.
- Automate refresh pipelines for recurring reporting.

## 19. Resume Impact
This project demonstrates end-to-end Data Analyst capabilities including SQL KPI development, Python data cleaning, business case writing, dashboard planning, and insight-driven recommendations. It is suitable for a fresher portfolio because it communicates both technical skill and business understanding.
