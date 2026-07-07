# Business Insights and Recommendations

## Overview
This report summarizes the business insight areas that will be updated after running the SQL and Python analysis on the final quick-commerce dataset. No exact numeric results are claimed until the dataset is loaded and calculations are completed.

## High Revenue Cities
After running the analysis, this section can be updated with exact values for top revenue cities, order volume, and average order value.

Expected business use:

- Identify cities contributing the largest share of revenue.
- Compare revenue leaders against delivery SLA performance.
- Prioritize high-value cities for inventory depth, rider capacity, and marketing investment.

## Delivery Bottlenecks
After running the analysis, this section can be updated with exact values for average delivery time, late delivery percentage, and average delay minutes.

Expected business use:

- Detect companies or cities with frequent SLA misses.
- Understand whether delays are concentrated in specific locations.
- Support operational decisions around staffing, delivery zones, and dark store placement.

## Rating Impact
After running the analysis, this section can be updated with exact values comparing ratings for on-time and late deliveries.

Expected business use:

- Measure whether late delivery is linked to lower customer ratings.
- Identify service quality issues by city or company.
- Prioritize improvement plans where delays have the strongest customer experience impact.

## Distance Impact
After running the analysis, this section can be updated with exact values by distance band.

Expected business use:

- Understand how distance affects delivery time and SLA compliance.
- Identify whether long-distance orders require adjusted delivery promises.
- Support better delivery radius planning.

## Discount Optimization
After running the analysis, this section can be updated with exact values for revenue, AOV, and discount amount by discount group.

Expected business use:

- Compare orders with and without discounts.
- Evaluate whether higher discounts are improving order value.
- Recommend smarter discount bands based on revenue contribution and profitability signals.

## Operational Planning
After running the analysis, this section can be updated with exact values for cancellations, late deliveries, and city/company bottlenecks.

Expected business use:

- Create a priority list of cities needing operational improvement.
- Monitor cancellation percentage by city and company.
- Align marketing campaigns with delivery capacity to avoid service quality issues.

## Recommended Next Actions
- Load the final dataset into the SQL table defined in `sql/schema.sql`.
- Run the KPI queries in `sql/quickcart_kpi_queries.sql`.
- Run the Python notebook to generate cleaned outputs and summary tables.
- Update this report with exact values from the analysis.
- Build Power BI visuals using the dashboard requirements document.
