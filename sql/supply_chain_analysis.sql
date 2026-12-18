USE supply_chain_db;
SHOW VARIABLES LIKE 'local_infile';
SHOW COLUMNS FROM supply_chain_cleaned;
SELECT COUNT(*) FROM supply_chain_cleaned;
LOAD DATA LOCAL INFILE 'C:/Users/DELL/Desktop/supply-chain-analytics/data/supply_chain_cleaned.csv'
INTO TABLE supply_chain_cleaned
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM supply_chain_cleaned;
SELECT *
FROM supply_chain_cleaned
LIMIT 10;

DESCRIBE supply_chain_cleaned;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM supply_chain_cleaned;


SELECT
    `Shipping Mode`,
    COUNT(*) AS total_records,
    SUM(is_late) AS late_records,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay_days
FROM supply_chain_cleaned
GROUP BY `Shipping Mode`
ORDER BY late_percentage DESC;


SELECT
    `Order Region`,
    COUNT(*) AS total_records,
    SUM(is_late) AS late_records,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay_days
FROM supply_chain_cleaned
GROUP BY `Order Region`
ORDER BY late_percentage DESC;

SELECT
    CASE
        WHEN is_late = 1 THEN 'Late'
        ELSE 'On Time / Early'
    END AS delivery_status,
    COUNT(*) AS total_records,
    ROUND(AVG(Sales), 2) AS average_sales,
    ROUND(AVG(`Order Profit Per Order`), 2) AS average_profit,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit
FROM supply_chain_cleaned
GROUP BY is_late
ORDER BY is_late;

SELECT
    `Category Name`,
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(`Order Profit Per Order`), 2) AS average_profit
FROM supply_chain_cleaned
GROUP BY `Category Name`
ORDER BY total_profit DESC;


SELECT
    DATE_FORMAT(
        STR_TO_DATE(`order date (DateOrders)`, '%m/%d/%Y %H:%i'),
        '%Y-%m'
    ) AS order_month,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    COUNT(DISTINCT `Order Id`) AS unique_orders
FROM supply_chain_cleaned
GROUP BY order_month
ORDER BY order_month;

SELECT
    DATE_FORMAT(
        STR_TO_DATE(`order date (DateOrders)`, '%m/%d/%Y %H:%i'),
        '%Y-%m'
    ) AS order_month,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    COUNT(DISTINCT `Order Id`) AS unique_orders
FROM supply_chain_cleaned
GROUP BY
    DATE_FORMAT(
        STR_TO_DATE(`order date (DateOrders)`, '%m/%d/%Y %H:%i'),
        '%Y-%m'
    )
ORDER BY order_month;

SELECT
    `order date (DateOrders)`
FROM supply_chain_cleaned
LIMIT 10;

SELECT
    DATE_FORMAT(
        STR_TO_DATE(`order date (DateOrders)`, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m'
    ) AS order_month,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    COUNT(DISTINCT `Order Id`) AS unique_orders
FROM supply_chain_cleaned
GROUP BY
    DATE_FORMAT(
        STR_TO_DATE(`order date (DateOrders)`, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m'
    )
ORDER BY order_month;

SELECT
    `Order Status`,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit
FROM supply_chain_cleaned
GROUP BY `Order Status`
ORDER BY total_records DESC;

SELECT
    `Product Name`,
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit
FROM supply_chain_cleaned
GROUP BY `Product Name`
ORDER BY total_profit DESC
LIMIT 10;

SELECT
    Market,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM supply_chain_cleaned
GROUP BY Market
ORDER BY total_sales DESC;

SELECT
    `Order Priority`,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    SUM(is_late) AS late_records,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay_days
FROM supply_chain_cleaned
GROUP BY `Order Priority`
ORDER BY late_percentage DESC;
SHOW COLUMNS FROM supply_chain_cleaned;
SELECT
    `Customer Segment`,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    SUM(is_late) AS late_records,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage,
    ROUND(AVG(delay_days), 2) AS average_delay_days,
    ROUND(SUM(Sales), 2) AS total_sales
FROM supply_chain_cleaned
GROUP BY `Customer Segment`
ORDER BY late_percentage DESC;

SELECT
    `Department Name`,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(`Order Profit Per Order`), 2) AS average_profit
FROM supply_chain_cleaned
GROUP BY `Department Name`
ORDER BY total_profit DESC;

SELECT
    CASE
        WHEN `Order Item Discount Rate` < 0.10 THEN 'Low Discount'
        WHEN `Order Item Discount Rate` < 0.20 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_category,
    COUNT(*) AS total_records,
    ROUND(AVG(`Order Item Discount Rate`) * 100, 2) AS average_discount_percentage,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(`Order Profit Per Order`), 2) AS average_profit
FROM supply_chain_cleaned
GROUP BY discount_category
ORDER BY average_discount_percentage;

SELECT
    `Order Item Quantity`,
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(`Order Profit Per Order`), 2) AS average_profit
FROM supply_chain_cleaned
GROUP BY `Order Item Quantity`
ORDER BY `Order Item Quantity`;

SELECT
    `Delivery Status`,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit
FROM supply_chain_cleaned
GROUP BY `Delivery Status`
ORDER BY total_records DESC;

SELECT
    `Shipping Mode`,
    `Delivery Status`,
    COUNT(*) AS total_records,
    ROUND(AVG(delay_days), 2) AS average_delay_days
FROM supply_chain_cleaned
GROUP BY
    `Shipping Mode`,
    `Delivery Status`
ORDER BY
    `Shipping Mode`,
    total_records DESC;
    
    SELECT
    `Delivery Status`,
    is_late,
    COUNT(*) AS total_records,
    ROUND(AVG(delay_days), 2) AS average_delay_days
FROM supply_chain_cleaned
GROUP BY
    `Delivery Status`,
    is_late
ORDER BY
    `Delivery Status`,
    is_late;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order Id`) AS unique_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS total_profit,
    ROUND(AVG(Sales), 2) AS average_sales_per_record,
    ROUND(AVG(`Order Profit Per Order`), 2) AS average_profit_per_record,
    SUM(CASE
        WHEN `Delivery Status` = 'Late delivery' THEN 1
        ELSE 0
    END) AS late_records,
    ROUND(
        SUM(CASE
            WHEN `Delivery Status` = 'Late delivery' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS late_delivery_percentage
FROM supply_chain_cleaned;