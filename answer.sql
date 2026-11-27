
-- WEEK 4 DATABASE ASSIGNMENT
-- Advanced SQL Queries and Aggregations

-- =========================================
-- QUESTION 1: TOTAL PAYMENT PER DATE
-- =========================================

SELECT
    paymentDate,
    SUM(amount) AS total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;


-- =========================================
-- QUESTION 2: AVERAGE CREDIT LIMIT
-- =========================================

SELECT
    customerName,
    country,
    AVG(creditLimit) AS average_credit_limit
FROM customers
GROUP BY customerName, country;


-- =========================================
-- QUESTION 3: TOTAL PRICE OF PRODUCTS ORDERED
-- =========================================

SELECT
    productCode,
    quantityOrdered,
    SUM(quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered;


-- =========================================
-- QUESTION 4: HIGHEST PAYMENT PER CHECK NUMBER
-- =========================================

SELECT
    checkNumber,
    MAX(amount) AS highest_amount
FROM payments
GROUP BY checkNumber;
