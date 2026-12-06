-- Superstore Sales Performance Analysis
-- Source table: public.superstore_orders
-- Grain: one row per order line

-- 1. Validate the loaded table
SELECT
    COUNT(*) AS row_count,
    COUNT(DISTINCT row_id) AS distinct_row_ids,
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) FILTER (WHERE profit < 0) AS negative_profit_rows
FROM public.superstore_orders;


-- 2. Overall KPIs
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct,
    COUNT(DISTINCT order_id) AS distinct_orders,
    COUNT(DISTINCT customer_id) AS distinct_customers
FROM public.superstore_orders;


-- 3. Top 10 products by Sales
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM public.superstore_orders
GROUP BY product_name
ORDER BY SUM(sales) DESC
LIMIT 10;


-- 4. Top 10 products by Profit
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM public.superstore_orders
GROUP BY product_name
ORDER BY SUM(profit) DESC
LIMIT 10;


-- 5. Products with negative total Profit
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM public.superstore_orders
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY SUM(profit) ASC
LIMIT 10;


-- 6. Regional performance
SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM public.superstore_orders
GROUP BY region
ORDER BY SUM(sales) DESC;


-- 7. Profit leaks by region and sub-category
SELECT
    region,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM public.superstore_orders
GROUP BY region, category, sub_category
HAVING SUM(profit) < 0
ORDER BY SUM(profit) ASC;


-- 8. Profitability by discount level
-- Descriptive comparison only; this does not establish that discounts caused losses.
SELECT
    discount,
    COUNT(*) AS order_lines,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct,
    COUNT(*) FILTER (WHERE profit < 0) AS negative_profit_rows
FROM public.superstore_orders
GROUP BY discount
ORDER BY discount;


-- 9. Sample of the most loss-making order lines
SELECT
    row_id,
    order_id,
    order_date,
    region,
    product_name,
    discount,
    sales,
    profit
FROM public.superstore_orders
WHERE profit < 0
ORDER BY profit ASC
LIMIT 20;


-- 10. Year-over-year Sales and Profit growth
WITH annual_totals AS (
    SELECT
        EXTRACT(YEAR FROM order_date)::int AS order_year,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM public.superstore_orders
    GROUP BY EXTRACT(YEAR FROM order_date)::int
),
with_prior_year AS (
    SELECT
        order_year,
        total_sales,
        total_profit,
        LAG(total_sales) OVER (ORDER BY order_year) AS prior_year_sales,
        LAG(total_profit) OVER (ORDER BY order_year) AS prior_year_profit
    FROM annual_totals
)
SELECT
    order_year,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(
        100 * (total_sales - prior_year_sales) / NULLIF(prior_year_sales, 0),
        2
    ) AS yoy_sales_growth_pct,
    ROUND(
        100 * (total_profit - prior_year_profit) / NULLIF(prior_year_profit, 0),
        2
    ) AS yoy_profit_growth_pct
FROM with_prior_year
ORDER BY order_year;