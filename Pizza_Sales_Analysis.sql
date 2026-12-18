-- 1.What are the overall total revenue, total orders, total pizzas sold, and average order value

select  sum(pz.price * od.quantity) as total_revenue,
count(distinct o.order_id) as total_orders,
sum(od.quantity) as total_pizzas_sale,
(sum(pz.price * od.quantity)/count(distinct o.order_id)) as avg_order_value
from orders o join order_details od on o.order_id = od.order_id
 join pizzas pz on od.pizza_id = pz.pizza_id;
 

 
-- 2.How much revenue, total unit sold, and percentage share of total revenue share does each pizza category generate

select pt.category,
sum(pz.price * od.quantity) as total_revenue,
sum(od.quantity) as total_unit_sold,
round((sum(pz.price * od.quantity)/sum(sum(pz.price * od.quantity)) over() * 100),2)  as revenue_share
from order_details od join orders o on od.order_id = o.order_id
join pizzas pz on od.pizza_id = pz.pizza_id
join pizza_types pt on pz.pizza_type_id = pt.pizza_type_id
group by pt.category
order by total_revenue desc;




-- 3.How do total revenue, units sold, and average price compare across different pizza sizes

select pz.size,
sum(od.quantity * pz.price) as total_revenue,
sum(od.quantity) as unit_sold,
round(avg(pz.price),2) as average_prize
from order_details od join orders o on od.order_id = o.order_id
join pizzas pz on od.pizza_id = pz.pizza_id
group by pz.size
order by total_revenue desc;



-- 4.Which are the top 5 best-selling pizzas by revenue and the bottom 5 worst-performing pizzas by quantity sold

select pt.name ,
sum(od.quantity * pz.price) as total_revenue
from order_details od join pizzas pz on od.pizza_id = pz.pizza_id
join pizza_types pt on pt.pizza_type_id = pz.pizza_type_id
group by name
order by total_revenue desc
limit 5; 

-- bottom 5 worst-performing pizzas by quantity sold

select pt.name ,
sum(od.quantity) as unit_sold
from order_details od join pizzas pz on od.pizza_id = pz.pizza_id
join pizza_types pt on pt.pizza_type_id = pz.pizza_type_id
group by name
order by unit_sold 
limit 5; 



-- 5.Which hours of the day generate the highest order volume and revenue

select 
extract(hour from o.order_time) as order_hour,
count(distinct o.order_id) as total_orders,
sum(od.quantity) as unit_sold,
sum(od.quantity * pz.price) as total_revenue
from order_details od join orders o on od.order_id = o.order_id
join pizzas pz on od.pizza_id = pz.pizza_id
group by order_hour 
order by total_revenue desc
limit 1;



-- 6.Which quarter of the year (Q1, Q2, Q3, or Q4) brought in the most orders and the most money

select 
extract(quarter from o.order_date) as quarters,
count(distinct o.order_id) as total_orders,
sum(od.quantity) as total_unit_sale,
sum(od.quantity * pz.price) as total_revenue
from orders o join order_details od on o.order_id = od.order_id
join pizzas pz on pz.pizza_id = od.pizza_id
group by quarters
order by quarters;



-- 7.What is the monthly revenue trend across 2015, and what is the month-over-month (MoM) percentage growth

WITH monthly_rev AS (
    SELECT
        date_format(o.order_date,'%Y-%m-01') AS month_start,
        SUM(od.quantity * pz.price) AS revenue
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas pz ON od.pizza_id = pz.pizza_id
    GROUP BY month_start
)
SELECT
    DATE_FORMAT(month_start, '%Y-%m') AS month,
    ROUND(revenue, 2) AS revenue,
    ROUND(LAG(revenue) OVER (ORDER BY month_start), 2) AS prev_month_revenue,
    ROUND(
        100 * (revenue - LAG(revenue) OVER (ORDER BY month_start))
        / NULLIF(LAG(revenue) OVER (ORDER BY month_start), 0),
        2
    ) AS mom_growth_pct
FROM monthly_rev
ORDER BY month_start;



-- 8.What is the average number of pizzas ordered per day, and which 5 dates had the highest order volume

WITH daily_sales AS (
    SELECT
        o.order_date,
        SUM(od.quantity) AS daily_pizzas,
        ROUND(SUM(od.quantity * pz.price), 2) AS daily_revenue
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas pz ON od.pizza_id = pz.pizza_id
    GROUP BY o.order_date
)
-- Overall average pizzas per day
SELECT ROUND(AVG(daily_pizzas), 2) AS avg_pizzas_per_day
FROM daily_sales;

-- Top 5 busiest dates
WITH daily_sales AS (
    SELECT
        o.order_date,
        SUM(od.quantity) AS daily_pizzas,
        ROUND(SUM(od.quantity * pz.price), 2) AS daily_revenue
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas pz ON od.pizza_id = pz.pizza_id
    GROUP BY o.order_date
)
SELECT order_date, daily_pizzas, daily_revenue
FROM daily_sales
ORDER BY daily_pizzas DESC
LIMIT 5;



-- 9.What are the top 3 revenue-generating pizzas within each pizza category

WITH pizza_category_rev AS (
    SELECT
        pt.category,
        pt.name,
        SUM(od.quantity * pz.price) AS revenue,
        DENSE_RANK() OVER (
            PARTITION BY pt.category
            ORDER BY SUM(od.quantity * pz.price) DESC
        ) AS category_rank
    FROM order_details od
    JOIN pizzas pz ON od.pizza_id = pz.pizza_id
    JOIN pizza_types pt ON pz.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category, pt.name
)
SELECT
    category,
    category_rank,
    name,
    ROUND(revenue, 2) AS revenue
FROM pizza_category_rev
WHERE category_rank <=3
ORDER BY category, category_rank;



-- 10.Which pizzas earn more money than the average pizza on the menu

WITH pizza_revenue AS (
    SELECT
        pt.name,
        ROUND(SUM(od.quantity * pz.price), 2) AS revenue
    FROM order_details od
    JOIN pizzas pz ON od.pizza_id = pz.pizza_id
    JOIN pizza_types pt ON pz.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.name
)
SELECT
    name,
    revenue
FROM pizza_revenue
WHERE revenue > (SELECT AVG(revenue) FROM pizza_revenue)
ORDER BY revenue DESC;



-- 11.Which single pizza is ordered the most inside each pizza size (S, M, L, XL, and XXL)

WITH size_rankings AS (
    SELECT
        pz.size,
        pt.name,
        SUM(od.quantity) AS units_sold,
        DENSE_RANK() OVER (
            PARTITION BY pz.size
            ORDER BY SUM(od.quantity) DESC
        ) AS rnk
    FROM order_details od
    JOIN pizzas pz ON od.pizza_id = pz.pizza_id
    JOIN pizza_types pt ON pz.pizza_type_id = pt.pizza_type_id
    GROUP BY pz.size, pt.name
)
SELECT
    size,
    name AS top_pizza,
    units_sold
FROM size_rankings
WHERE rnk = 1
ORDER BY size;



-- 12.What percentage of orders contain 1, 2, or 3+ pizzas, and how does the average order value differ across those basket sizes

WITH order_summary AS (
    SELECT
        o.order_id,
        SUM(od.quantity) AS pizzas_in_order,
        SUM(od.quantity * pz.price) AS order_total
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas pz ON od.pizza_id = pz.pizza_id
    GROUP BY o.order_id
),
all_pizzas AS (
    SELECT
        order_id,
        order_total,
        CASE
            WHEN pizzas_in_order = 1 THEN '1 Pizza'
            WHEN pizzas_in_order = 2 THEN '2 Pizzas'
            ELSE '3+ Pizzas'
        END AS basket_size
    FROM order_summary
)
SELECT
    basket_size,
    COUNT(*) AS order_count,
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage_of_orders,
    ROUND(AVG(order_total), 2) AS avg_order_value
FROM all_pizzas
GROUP BY basket_size
ORDER BY basket_size;