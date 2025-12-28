SALES DATA ANALYSIS (Q1 2018)

PROJECT OVERVIEW
This project focuses on analyzing transactional sales data to uncover revenue trends, customer behavior, and product performance using SQL.
The analysis was conducted on a first-quarter (Q1) 2018 subset of the data to allow for a focused and well-scoped business analysis.

The project demonstrates skills in:
	relational database design
	data cleaning and validation
	SQL joins and aggregations
	Time-based sales analysis
	Analytical reasoning and reporting

DATASET SOURCE
The dataset used in this project was sourced from Kaggle.
It originally contained sales transactions spanning multiple dates and products.
Due to the size of the raw dataset and for analytical clarity, only a subset of the data was used for this project.

SCOPE OF ANALYSIS
	Period: January – March 2018 (Q1 2018)
	Focus Areas:
	Revenue trends
	Product performance
	Customer contribution to sales
	Daily and monthly sales patterns
	The dataset was filtered to Q1 2018 transactions to ensure consistency and relevance in the analysis.

TOOLS
	Database: MySQL
	Query Environment: VS Code (MySQL extension), MySQL command line
	Language: SQL
	Version Control: Git & GitHub

DATA PREPARATION & MODELING
The data follows a normalized relational design, separating sales transactions and product information.
TotalPrice was derived by joining the sales and products tables using product identifiers and calculating:

TotalPrice = Quantity × UnitPrice
During data ingestion, a small number of records were not successfully loaded due to system and validation constraints. The remaining dataset was verified for internal consistency before analysis.

KEY INSIGHTS FROM Q1 2018 SALES ANALYSIS
Based on the analysis of sales transactions for Q1 2018 (January–March), the following insights were derived:

1.	Revenue Performance & Trends
Monthly revenue followed a stable upward trend across Q1, indicating consistent market demand and effective sales performance.
March recorded the highest revenue, suggesting increased customer activity toward the end of the quarter.
The average monthly revenue remained steady, reflecting business stability rather than reliance on a single peak period.

2.	Order Volume & Customer Activity
The total number of orders shows healthy transaction volume, with no significant drop across the three months.
A strong proportion of customers placed multiple orders within the quarter, indicating repeat purchase behavior.
The presence of consistent customers across all three months suggests customer loyalty and retention.

3.	Top Customers Contribution
A small subset of customers contributed a disproportionately high share of total revenue.
High-value customers can be targeted for:
loyalty programs
personalized offers
long-term retention strategies

4.	Product Performance
Top-selling products by revenue differ from top-selling products by order volume, indicating that:
Some products sell frequently but at lower prices
Others sell less often but generate higher revenue
This insight supports strategic pricing and inventory optimization, ensuring focus on both volume drivers and high-margin products.

5.	Regional Revenue Distribution
Revenue is not evenly distributed across regions, with certain regions generating significantly higher sales.
This suggests opportunities for:
	regional marketing investment
	logistics optimization
	targeted expansion strategies in high-performing areas

6.	Customer Consistency & Retention
A measurable group of customers made purchases in all three months of Q1, classifying them as highly consistent customers.
These customers represent a reliable revenue base and are ideal candidates for:
	subscription models
	early product access
	exclusive promotions

7.	Business Implications
The business demonstrates strong sales stability, healthy customer retention, and diversified revenue sources.
Growth strategies should focus on:
	nurturing repeat customers
	expanding high-performing regions
	promoting high-margin products

REPOSITORY STRUCTURE
	schema: database table definitions
	sql_queries: data cleaning and analysis SQL scripts
	outputs: exported CSV results from analysis

ANALYST SUMMARY
This analysis was conducted using structured SQL queries on a relational sales database, with results exported as CSV files for reporting. The dataset used represents Q1 2018 sales transactions and is suitable for trend, performance, and customer behavior analysis.
This project highlights practical SQL usage for real-world data analysis, including handling imperfect data, deriving meaningful metrics, and presenting actionable insights. The structured approach reflects common analytical workflows used in professional data roles.