# Pizza-Sales-Analysis-MySQL-Project


📌 **Project Overview**

The Pizza Sales Analysis project is an end-to-end SQL project developed using MySQL to analyze pizza sales data and generate meaningful business insights.
The project involves creating a relational database, designing tables, and performing SQL analysis to understand sales performance, revenue trends, product popularity, and customer ordering behavior.
The main objective is to solve real-world business questions using SQL and demonstrate practical data analysis skills.


🎯 **Project Objectives**

•	Analyze overall business performance.
•	Calculate total revenue, total orders, pizzas sold, and average order value.
•	Identify the best-selling and worst-performing pizzas.
•	Analyze revenue contribution by pizza category and size.
•	Identify peak sales hours and high-demand dates.
•	Analyze monthly and quarterly sales trends.
•	Calculate Month-over-Month (MoM) revenue growth.
•	Understand customer ordering and basket-size patterns.


🛠️ **Tools & Technologies**

Tool / Technology	Purpose
MySQL	Database management
SQL	Data analysis and querying
MySQL Workbench	Writing and executing SQL queries
CSV Files	Dataset storage and import


📂 **Project Structure**

Pizza-Sales-Analysis/

│

├── Dataset/

│   ├── orders.csv

│   ├── order_details.csv

│   ├── pizzas.csv

│   └── pizza_types.csv

│
├── SQL/

│   ├── 01_Database_and_Table_Creation.sql

│   └── 02_Pizza_Sales_Analysis.sql

│
└── README.md



📊 **Business Questions Solved**

Solved 12 business questions using SQL, covering different aspects of pizza sales performance.
1. Overall Sales Performance
1.	What are the overall total revenue, total orders, total pizzas sold, and average order value?
2.	How much revenue, total units sold, and percentage share of total revenue does each pizza category generate?
3.	How do total revenue, units sold, and average price compare across different pizza sizes?
2. Product Performance Analysis
4.	Which are the top 5 best-selling pizzas by revenue and the bottom 5 worst-performing pizzas by quantity sold?
5.	What are the top 3 revenue-generating pizzas within each pizza category?
6.	Which pizzas earn more money than the average pizza on the menu?
7.	Which single pizza is ordered the most within each pizza size (S, M, L, XL, and XXL)?
3. Sales Trend Analysis
8.	Which hours of the day generate the highest order volume and revenue?
9.	Which quarter of the year (Q1, Q2, Q3, or Q4) brings in the most orders and revenue?
10.	What is the monthly revenue trend across 2015, and what is the Month-over-Month (MoM) percentage growth?
11.	What is the average number of pizzas ordered per day, and which 5 dates had the highest order volume?
4. Customer Ordering Behavior
12.	What percentage of orders contain 1, 2, or 3+ pizzas, and how does the average order value differ across those basket sizes?


💻 **SQL Concepts & Techniques Used**

**SQL Concepts**             	**Application**
CREATE DATABASE        - 	Creating the database
CREATE TABLE           - 	Designing database tables
SELECT	               -  Retrieving data
JOIN                   - 	Combining multiple tables
GROUP BY               - 	Grouping sales data
ORDER BY               - 	Sorting results
SUM(), AVG(), COUNT()  -  Aggregate calculations
ROUND()	               -  Formatting numerical results
CTEs                   - 	Simplifying complex queries
Subqueries             - 	Comparing pizza revenue with averages
CASE Statements        -  Categorizing order basket sizes
Window Functions	     -  Ranking and calculating growth
DENSE_RANK()	         -  Finding top-performing pizzas
LAG()	                 -  Calculating previous-month revenue
DATE Functions         - 	Analyzing monthly, quarterly, and hourly trends


**📈 Business Insights**

This analysis helps identify:
•	Overall revenue and sales performance.
•	Pizza categories contributing the highest revenue.
•	Most popular and least popular pizza products.
•	Revenue contribution across different pizza sizes.
•	Peak ordering hours and busiest sales dates.
•	Monthly revenue trends and growth patterns.
•	Customer ordering behavior based on basket size.

