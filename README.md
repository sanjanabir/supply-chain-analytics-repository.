# Supply Chain Analytics Project

## Project Overview
This project analyzes supply chain operations using Python, MySQL, and Power BI to understand delivery performance, sales trends, and profitability.

The primary business question is:

**Why are deliveries late, and how does this relate to sales and profit?**

## Tools and Technologies
- Python – Data cleaning, preprocessing, and exploratory data analysis
- Pandas – Data manipulation and analysis
- Matplotlib – Data visualization
- MySQL – Data storage and SQL analysis
- Power BI – Interactive dashboard development

## Dataset
DataCo Smart Supply Chain Dataset

- Original records: 180,519
- Original columns: 53
- Cleaned columns: 36 before engineered features
- Final exported columns: 39

Personal and unnecessary columns were removed during data cleaning.

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Records | 180,519 |
| Unique Orders | 65,752 |
| Total Sales | $36,784,735.01 |
| Total Profit | $3,966,902.97 |
| Average Sales per Record | $203.77 |
| Average Profit per Record | $21.97 |
| Official Late Delivery Rate | 54.83% |

## Analysis Performed
1. Data inspection and cleaning
2. Missing-value and duplicate checks
3. Delivery delay analysis
4. Shipping mode performance
5. Regional delivery performance
6. Product category profitability
7. Monthly sales and profit trends
8. Customer segment analysis
9. Market and department performance
10. Discount impact analysis
11. Top-performing product analysis
12. Order and delivery status analysis

## Key Business Insights
- Approximately 54.83% of dataset records were officially classified as late deliveries.
- First Class showed the highest official late-delivery rate among shipping modes.
- Fishing generated the highest total profit among product categories.
- Europe generated the highest total sales among markets.
- Higher discount levels were associated with lower average profit.
- Late records had lower average profit per record than on-time or early records.

## Business Recommendations
- Investigate operational issues affecting First Class shipments.
- Monitor delivery performance across geographical regions.
- Review discount strategies to protect profitability.
- Identify opportunities to improve high-performing product categories.
- Investigate changes in dataset record structure before interpreting later-period sales trends.

## Power BI Dashboard
The dashboard includes:
- Executive KPI overview
- Monthly sales and profit trends
- Sales by product category
- Sales by region
- Delivery status distribution
- Top 5 products by sales
- Late delivery percentage by shipping mode and region

## Important Data Limitation
The dataset's order-line structure changes during late 2017 and 2018. Therefore, the reduction in later-period sales and record counts should not automatically be interpreted as a business performance decline.

Delivery percentages are calculated at the dataset-record level, not the unique-order level.

## Conclusion
This project demonstrates practical skills in data cleaning, exploratory analysis, SQL querying, business insight generation, and Power BI dashboard development.