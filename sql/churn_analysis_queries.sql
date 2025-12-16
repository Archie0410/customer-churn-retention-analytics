-- =====================================================
-- Customer Churn & Retention Analytics - SQL Queries
-- =====================================================
-- This file contains comprehensive SQL queries for analyzing
-- customer churn patterns, identifying risk segments, and
-- supporting retention strategy decisions.
-- =====================================================

-- =====================================================
-- 1. OVERALL CHURN RATE
-- =====================================================
-- Calculates the overall churn rate across all customers

SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS churn_rate_percent
FROM customer_churn;


-- =====================================================
-- 2. CHURN BY CONTRACT TYPE
-- =====================================================
-- Analyzes churn rates across different contract types
-- to identify which contract structures have higher retention

SELECT 
    contract_type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END) AS retained,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS churn_rate_percent,
    ROUND(AVG(tenure), 1) AS avg_tenure,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM customer_churn
GROUP BY contract_type
ORDER BY churn_rate_percent DESC;


-- =====================================================
-- 3. CHURN BY TENURE GROUPS
-- =====================================================
-- Segments customers by tenure buckets to identify
-- critical periods where churn risk is highest

WITH tenure_groups AS (
    SELECT 
        customer_id,
        churn,
        tenure,
        CASE 
            WHEN tenure <= 6 THEN '0-6 months'
            WHEN tenure <= 12 THEN '7-12 months'
            WHEN tenure <= 24 THEN '13-24 months'
            WHEN tenure <= 36 THEN '25-36 months'
            ELSE '37+ months'
        END AS tenure_group
    FROM customer_churn
)
SELECT 
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS churn_rate_percent
FROM tenure_groups
GROUP BY tenure_group
ORDER BY 
    CASE tenure_group
        WHEN '0-6 months' THEN 1
        WHEN '7-12 months' THEN 2
        WHEN '13-24 months' THEN 3
        WHEN '25-36 months' THEN 4
        ELSE 5
    END;


-- =====================================================
-- 4. CHURN BY PAYMENT METHOD
-- =====================================================
-- Examines how payment method correlates with churn,
-- as payment friction can be a churn driver

SELECT 
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS churn_rate_percent,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM customer_churn
GROUP BY payment_method
ORDER BY churn_rate_percent DESC;


-- =====================================================
-- 5. AVERAGE MONTHLY CHARGES: CHURNED VS RETAINED
-- =====================================================
-- Compares pricing between churned and retained customers
-- to identify if price sensitivity is a factor

SELECT 
    churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(MIN(monthly_charges), 2) AS min_monthly_charges,
    ROUND(MAX(monthly_charges), 2) AS max_monthly_charges,
    ROUND(AVG(total_charges), 2) AS avg_total_charges
FROM customer_churn
GROUP BY churn
ORDER BY churn;


-- =====================================================
-- 6. HIGH-RISK CUSTOMER SEGMENTS
-- =====================================================
-- Identifies customer segments with highest churn risk
-- using a combination of attributes

WITH risk_segments AS (
    SELECT 
        customer_id,
        churn,
        contract_type,
        payment_method,
        internet_service,
        tenure,
        monthly_charges,
        CASE 
            WHEN tenure <= 12 AND contract_type = 'Month-to-month' THEN 'High Risk: Low Tenure + Month-to-Month'
            WHEN payment_method = 'Electronic check' AND monthly_charges > 70 THEN 'High Risk: Payment Method + High Charges'
            WHEN contract_type = 'Month-to-month' AND monthly_charges > 80 THEN 'High Risk: Month-to-Month + High Charges'
            WHEN tenure <= 6 THEN 'High Risk: Very Low Tenure'
            WHEN contract_type = 'Month-to-month' AND payment_method = 'Electronic check' THEN 'High Risk: Month-to-Month + Electronic Check'
            ELSE 'Standard Risk'
        END AS risk_segment
    FROM customer_churn
)
SELECT 
    risk_segment,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS churn_rate_percent,
    ROUND(AVG(tenure), 1) AS avg_tenure,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM risk_segments
WHERE risk_segment LIKE 'High Risk%'
GROUP BY risk_segment
ORDER BY churn_rate_percent DESC;


-- =====================================================
-- 7. CHURN BY INTERNET SERVICE TYPE
-- =====================================================
-- Analyzes churn patterns by service type to understand
-- product-specific retention challenges

SELECT 
    internet_service,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS churn_rate_percent,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(tenure), 1) AS avg_tenure
FROM customer_churn
GROUP BY internet_service
ORDER BY churn_rate_percent DESC;


-- =====================================================
-- 8. TENURE DISTRIBUTION BY CHURN STATUS
-- =====================================================
-- Detailed view of how tenure differs between churned
-- and retained customers

SELECT 
    churn,
    ROUND(AVG(tenure), 1) AS avg_tenure,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY tenure), 1) AS median_tenure,
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY churn;


-- =====================================================
-- 9. COMPREHENSIVE CHURN OVERVIEW (For Dashboard)
-- =====================================================
-- Aggregated view combining multiple dimensions for BI

WITH churn_overview AS (
    SELECT 
        contract_type,
        payment_method,
        internet_service,
        CASE 
            WHEN tenure <= 6 THEN '0-6 months'
            WHEN tenure <= 12 THEN '7-12 months'
            WHEN tenure <= 24 THEN '13-24 months'
            WHEN tenure <= 36 THEN '25-36 months'
            ELSE '37+ months'
        END AS tenure_group,
        churn,
        COUNT(*) AS customer_count,
        AVG(monthly_charges) AS avg_monthly_charges,
        AVG(tenure) AS avg_tenure
    FROM customer_churn
    GROUP BY 
        contract_type,
        payment_method,
        internet_service,
        tenure_group,
        churn
)
SELECT 
    *,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN customer_count ELSE 0 END) 
        OVER (PARTITION BY contract_type, payment_method, internet_service, tenure_group)
        / SUM(customer_count) 
        OVER (PARTITION BY contract_type, payment_method, internet_service, tenure_group),
        2
    ) AS churn_rate_percent
FROM churn_overview
ORDER BY contract_type, payment_method, tenure_group;

