
-- =====================================================
-- PROJECT: Sri Lanka Pharmacy Sales and Customer Analytics
-- DATABASE: pharmacy_analytics
-- TABLE: pharmacy_transactions
-- PERIOD: January 2022 - June 2023
-- =====================================================


-- 1. Overall Sales Performance
SELECT
    COUNT(DISTINCT transaction_id) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    SUM(line_total_lkr) AS total_revenue,
    AVG(line_total_lkr) AS average_sale_value
FROM pharmacy_transactions;


-- 2. Monthly Sales Analysis
SELECT
    year,
    month,
    month_name,
    SUM(line_total_lkr) AS monthly_revenue,
    SUM(quantity) AS total_quantity
FROM pharmacy_transactions
GROUP BY year, month, month_name
ORDER BY year, month;


-- 3. Branch Performance
SELECT
    branch_name,
    COUNT(DISTINCT transaction_id) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY branch_name
ORDER BY total_revenue DESC;


-- 4. Customer Gender Analysis
SELECT
    customer_gender,
    COUNT(*) AS total_transactions,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY customer_gender
ORDER BY total_revenue DESC;


-- 5. Customer Age Group Analysis
SELECT
    age_group,
    COUNT(*) AS total_transactions,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY age_group
ORDER BY total_revenue DESC;


-- 6. Medicine Category Analysis
SELECT
    medicine_category,
    SUM(quantity) AS total_quantity_sold,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY medicine_category
ORDER BY total_revenue DESC;


-- 7. Top 10 Best-Selling Medicines by Quantity
SELECT
    medicine_name,
    SUM(quantity) AS total_quantity_sold
FROM pharmacy_transactions
GROUP BY medicine_name
ORDER BY total_quantity_sold DESC
LIMIT 10;


-- 8. Payment Method Analysis
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY payment_method
ORDER BY total_revenue DESC;


-- 9. District-wise Sales Analysis
SELECT
    district,
    SUM(line_total_lkr) AS total_revenue,
    SUM(quantity) AS total_quantity_sold
FROM pharmacy_transactions
GROUP BY district
ORDER BY total_revenue DESC;


-- 10. Supplier Performance
SELECT
    supplier_name,
    SUM(quantity) AS total_quantity_sold,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY supplier_name
ORDER BY total_revenue DESC;


-- 11. Prescription Requirement Analysis
SELECT
    prescription_required,
    COUNT(*) AS total_transactions,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY prescription_required
ORDER BY total_revenue DESC;


-- 12. Quarterly Sales Analysis
SELECT
    year,
    quarter,
    SUM(line_total_lkr) AS quarterly_revenue,
    SUM(quantity) AS total_quantity_sold
FROM pharmacy_transactions
GROUP BY year, quarter
ORDER BY year, quarter;


-- 13. Yearly Sales Analysis
SELECT
    year,
    SUM(line_total_lkr) AS yearly_revenue,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT transaction_id) AS total_transactions
FROM pharmacy_transactions
GROUP BY year
ORDER BY year;


-- 14. Top 10 Medicines by Revenue
SELECT
    medicine_name,
    SUM(line_total_lkr) AS total_revenue
FROM pharmacy_transactions
GROUP BY medicine_name
ORDER BY total_revenue DESC
LIMIT 10;


-- 15. Data Quality Analysis
SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(strength_mg) AS missing_strength_values,
    COUNT(DISTINCT transaction_id) AS unique_transactions,
    COUNT(*) - COUNT(DISTINCT transaction_id) AS duplicate_transaction_ids
FROM pharmacy_transactions;
        