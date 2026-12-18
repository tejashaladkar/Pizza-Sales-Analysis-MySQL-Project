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


📊 **Business Questions Solved**


### 1. Overall Sales Performance

#### 1. What are the overall total revenue, total orders, total pizzas sold, and average order value?
| Metric | Value |
| :--- | :--- |
| **Total Revenue** | $817,860.05 |
| **Total Orders** | 21,350 |
| **Total Pizzas Sold** | 49,574 |
| **Average Order Value (AOV)** | $38.31 |

#### 2. How much revenue, total units sold, and percentage share of total revenue does each pizza category generate?
| Category | Total Revenue | Units Sold | Revenue Share (%) |
| :--- | ---: | ---: | ---: |
| **Classic** | $220,053.10 | 14,888 | 26.91% |
| **Supreme** | $208,197.00 | 11,987 | 25.46% |
| **Chicken** | $195,919.50 | 11,050 | 23.96% |
| **Veggie** | $193,690.45 | 11,649 | 23.68% |

#### 3. How do total revenue, units sold, and average price compare across different pizza sizes?
| Size | Total Revenue | Units Sold | Average Price |
| :--- | ---: | ---: | ---: |
| **L** | $375,318.70 | 18,956 | $19.80 |
| **M** | $249,382.25 | 15,635 | $15.95 |
| **S** | $178,076.50 | 14,403 | $12.36 |
| **XL** | $14,076.00 | 552 | $25.50 |
| **XXL** | $1,006.60 | 28 | $35.95 |

---

### 2. Product Performance Analysis

#### 4. Which are the top 5 best-selling pizzas by revenue and the bottom 5 worst-performing pizzas by quantity sold?

**Top 5 Pizzas by Revenue:**
1. **The Thai Chicken Pizza** — $43,434.25
2. **The Barbecue Chicken Pizza** — $42,768.00
3. **The California Chicken Pizza** — $41,409.50
4. **The Classic Deluxe Pizza** — $38,180.50
5. **The Spicy Italian Pizza** — $34,831.25

**Bottom 5 Pizzas by Quantity Sold:**
1. **The Brie Carre Pizza** — 490 units
2. **The Mediterranean Pizza** — 934 units
3. **The Calabrese Pizza** — 937 units
4. **The Spinach Supreme Pizza** — 950 units
5. **The Soppressata Pizza** — 961 units

#### 5. What are the top 3 revenue-generating pizzas within each pizza category?
| Category | Rank | Pizza Name | Revenue |
| :--- | :---: | :--- | ---: |
| **Chicken** | 1 | The Thai Chicken Pizza | $43,434.25 |
| **Chicken** | 2 | The Barbecue Chicken Pizza | $42,768.00 |
| **Chicken** | 3 | The California Chicken Pizza | $41,409.50 |
| **Classic** | 1 | The Classic Deluxe Pizza | $38,180.50 |
| **Classic** | 2 | The Hawaiian Pizza | $32,273.25 |
| **Classic** | 3 | The Pepperoni Pizza | $30,161.75 |
| **Supreme** | 1 | The Spicy Italian Pizza | $34,831.25 |
| **Supreme** | 2 | The Italian Supreme Pizza | $33,476.75 |
| **Supreme** | 3 | The Sicilian Pizza | $30,940.50 |
| **Veggie** | 1 | The Four Cheese Pizza | $32,265.70 |
| **Veggie** | 2 | The Mexicana Pizza | $26,780.75 |
| **Veggie** | 3 | The Five Cheese Pizza | $26,066.50 |

#### 6. Which pizzas earn more money than the average pizza on the menu?
The average revenue per pizza across all 32 menu items is **$25,558.13**. **14 pizzas** beat this average:

| Pizza Name | Revenue |
| :--- | ---: |
| The Thai Chicken Pizza | $43,434.25 |
| The Barbecue Chicken Pizza | $42,768.00 |
| The California Chicken Pizza | $41,409.50 |
| The Classic Deluxe Pizza | $38,180.50 |
| The Spicy Italian Pizza | $34,831.25 |
| The Southwest Chicken Pizza | $34,705.75 |
| The Italian Supreme Pizza | $33,476.75 |
| The Hawaiian Pizza | $32,273.25 |
| The Four Cheese Pizza | $32,265.70 |
| The Sicilian Pizza | $30,940.50 |
| The Pepperoni Pizza | $30,161.75 |
| The Greek Pizza | $28,454.10 |
| The Mexicana Pizza | $26,780.75 |
| The Five Cheese Pizza | $26,066.50 |

#### 7. Which single pizza is ordered the most within each pizza size (S, M, L, XL, and XXL)?
| Size | Top Pizza | Units Sold |
| :--- | :--- | ---: |
| **S** | The Big Meat Pizza | 1,914 |
| **M** | The Classic Deluxe Pizza | 1,181 |
| **L** | The Thai Chicken Pizza | 1,410 |
| **XL** | The Greek Pizza | 552 |
| **XXL** | The Greek Pizza | 28 |

---

### 3. Sales Trend Analysis

#### 8. Which hours of the day generate the highest order volume and revenue?
**12:00 PM (noon)** is the single busiest hour of the day:
- **Peak Hour (12:00 PM):** 2,520 orders | 6,776 pizzas sold | **$111,877.90** revenue
- Followed closely by **1:00 PM** (2,455 orders | 6,413 pizzas | **$106,065.70** revenue) and early dinner at **6:00 PM** (2,399 orders | 5,417 pizzas | **$89,296.85** revenue).

#### 9. Which quarter of the year (Q1, Q2, Q3, or Q4) brings in the most orders and revenue?
| Quarter | Total Orders | Units Sold | Total Revenue |
| :--- | ---: | ---: | ---: |
| **Q1** | 5,370 | 12,454 | $205,350.00 |
| **Q2** | 5,425 | 12,586 | **$208,369.75** |
| **Q3** | **5,437** | 12,450 | $205,016.20 |
| **Q4** | 5,118 | 12,084 | $199,124.10 |

- **Highest Revenue:** Q2 ($208,369.75)
- **Highest Order Volume:** Q3 (5,437 orders)

#### 10. What is the monthly revenue trend across 2015, and what is the Month-over-Month (MoM) percentage growth?
| Month | Revenue | Previous Month | MoM Growth (%) |
| :--- | ---: | ---: | ---: |
| 2015-01 | $69,793.30 | — | — |
| 2015-02 | $65,159.60 | $69,793.30 | -6.64% |
| 2015-03 | $70,397.10 | $65,159.60 | +8.04% |
| 2015-04 | $68,736.80 | $70,397.10 | -2.36% |
| 2015-05 | $71,402.75 | $68,736.80 | +3.88% |
| 2015-06 | $68,230.20 | $71,402.75 | -4.44% |
| 2015-07 | **$72,557.90** | $68,230.20 | +6.34% |
| 2015-08 | $68,278.25 | $72,557.90 | -5.90% |
| 2015-09 | $64,180.05 | $68,278.25 | -6.00% |
| 2015-10 | $64,027.60 | $64,180.05 | -0.24% |
| 2015-11 | $70,395.35 | $64,027.60 | **+9.95%** |
| 2015-12 | $64,701.15 | $70,395.35 | -8.09% |

- **Peak Month:** July ($72,557.90)
- **Lowest Month:** October ($64,027.60)
- **Strongest MoM Jump:** November (+9.95%)

#### 11. What is the average number of pizzas ordered per day, and which 5 dates had the highest order volume?
- **Average Pizzas per Day:** **138.47**

| Rank | Date | Pizzas Sold | Daily Revenue |
| :---: | :--- | ---: | ---: |
| 1 | 2015-11-26 | 266 | $4,405.95 |
| 2 | 2015-11-27 | 264 | $4,422.45 |
| 3 | 2015-10-15 | 262 | $4,320.20 |
| 4 | 2015-07-04 | 234 | $3,864.20 |
| 5 | 2015-07-03 | 213 | $3,443.00 |

---

### 4. Customer Ordering Behavior

#### 12. What percentage of orders contain 1, 2, or 3+ pizzas, and how does the average order value differ across those basket sizes?
| Basket Size | Order Count | Share of Orders (%) | Average Order Value (AOV) |
| :--- | ---: | ---: | ---: |
| **1 Pizza** | 8,111 | 37.99% | $16.52 |
| **2 Pizzas** | 6,152 | 28.81% | $32.99 |
| **3+ Pizzas** | 7,087 | 33.19% | **$67.86** |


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

