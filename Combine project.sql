CREATE DATABASE Samsung ;
USE Samsung ;

#-----------------------------1. Sales Analysis (Q1–Q5)----------------------------------------------------------

# Q1. Find the total orders, net revenue, total profit, and Average Order Value (AOV) for each product category.

SELECT 
    p.category,
    COUNT(DISTINCT s.order_number) AS total_orders,
    ROUND(SUM(s.net_revenue), 2) AS total_revenue,
    ROUND(SUM(s.profit), 2) AS total_profit,
    ROUND(AVG(s.net_revenue), 2) AS avg_order_value
FROM fact_sales s
JOIN dim_product p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

# Q2. Compare Weekday vs. Weekend sales performance across total orders, units sold, net revenue, and AOV.

SELECT 
    CASE WHEN d.is_weekend = 1 THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    COUNT(*) AS total_orders,
    SUM(s.quantity_sold) AS total_units,
    ROUND(SUM(s.net_revenue), 2) AS total_revenue,
    ROUND(AVG(s.net_revenue), 2) AS avg_order_value
FROM fact_sales s
JOIN dim_date d ON s.date_key = d.date_key
GROUP BY CASE WHEN d.is_weekend = 1 THEN 'Weekend' ELSE 'Weekday' END;

# Q3. Which products have an average profit margin higher than the overall company average profit margin?

SELECT 
    p.product_name, p.spec, p.category,
    ROUND(AVG(s.profit_margin_pct), 2) AS avg_margin_pct
FROM fact_sales s
JOIN dim_product p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.spec, p.category
HAVING AVG(s.profit_margin_pct) > (SELECT AVG(profit_margin_pct) FROM fact_sales)
ORDER BY avg_margin_pct DESC;

# Q4. Identify the #1 highest-revenue product (SKU) within each product category.

WITH ranked_products AS (
    SELECT 
        p.category, p.product_name, p.spec,
        ROUND(SUM(s.net_revenue), 2) AS total_revenue,
        DENSE_RANK() OVER (PARTITION BY p.category ORDER BY SUM(s.net_revenue) DESC) AS rnk
    FROM fact_sales s
    JOIN dim_product p ON s.product_id = p.product_id
    GROUP BY p.category, p.product_id, p.product_name, p.spec
)
SELECT category, product_name, spec, total_revenue
FROM ranked_products
WHERE rnk = 1
ORDER BY total_revenue DESC;

# Q5. Calculate quarterly net revenue by sales channel for the year 2024

SELECT 
    d.quarter, c.channel_type,
    ROUND(SUM(s.net_revenue), 2) AS net_revenue
FROM fact_sales s
JOIN dim_date d ON s.date_key = d.date_key
JOIN dim_customer c ON s.customer_id = c.customer_id
WHERE d.year = 2024
GROUP BY d.quarter, c.channel_type
ORDER BY d.quarter, net_revenue DESC;

#---------------------------2. Production Quality & Volume (Q6–Q8)-------------------------------------------------

# Q6. List manufacturing plants where total defective units exceeded 8,000, along with their overall defect rate.

SELECT 
    f.facility_name, f.country,
    COUNT(*) AS total_batches,
    SUM(p.quantity_produced) AS total_produced,
    SUM(p.defective_units) AS total_defective,
    ROUND(SUM(p.defective_units) * 100.0 / SUM(p.quantity_produced), 2) AS defect_pct
FROM fact_production p
JOIN dim_facility f ON p.facility_id = f.facility_id
GROUP BY f.facility_name, f.country
HAVING SUM(p.defective_units) > 8000
ORDER BY total_defective DESC;  

# Q7. How many production batches were "Zero-Defect" (defective_units = 0) in 2023 vs. 2024, and what percentage of total batches did they represent?

SELECT 
    d.year,
    COUNT(*) AS total_batches,
    SUM(CASE WHEN p.defective_units = 0 THEN 1 ELSE 0 END) AS zero_defect_batches,
    ROUND(SUM(CASE WHEN p.defective_units = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS zero_defect_pct
FROM fact_production p
JOIN dim_date d ON p.date_key = d.date_key
GROUP BY d.year
ORDER BY d.year;

# Q8. Which product lines produced more than 500,000 total units, and what are their SKU counts and average defect rates?

SELECT 
    pr.product_line,
    COUNT(DISTINCT pr.product_id) AS sku_count,
    SUM(p.quantity_produced) AS total_produced,
    ROUND(AVG(p.defect_rate_pct), 2) AS avg_defect_rate
FROM fact_production p
JOIN dim_product pr ON p.product_id = pr.product_id
GROUP BY pr.product_line
HAVING SUM(p.quantity_produced) > 500000
ORDER BY total_produced DESC;

#---------------------------------3. Procurement & Suppliers (Q9–Q11)--------------------------------------------------------

# Q9. Compare Tier 1 vs. Tier 2 suppliers by supplier count, order volume, total spend, average lead time, and average quality score.

SELECT 
    s.tier,
    COUNT(DISTINCT s.supplier_id) AS supplier_count,
    COUNT(pr.procurement_id) AS total_orders,
    ROUND(SUM(pr.total_cost), 2) AS total_spend,
    ROUND(AVG(pr.lead_time_days), 2) AS avg_lead_time_days,
    ROUND(AVG(pr.quality_score), 2) AS avg_quality_score
FROM fact_procurement pr
JOIN dim_supplier s ON pr.supplier_id = s.supplier_id
GROUP BY s.tier
ORDER BY total_spend DESC;

# Q10. For each supplier, what percentage of purchase orders were delivered within 10 days (lead_time_days <= 10)?

SELECT 
    s.supplier_name,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN pr.lead_time_days <= 10 THEN 1 ELSE 0 END) AS fast_orders,
    ROUND(SUM(CASE WHEN pr.lead_time_days <= 10 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS fast_delivery_pct
FROM fact_procurement pr
JOIN dim_supplier s ON pr.supplier_id = s.supplier_id
GROUP BY s.supplier_name
ORDER BY fast_delivery_pct DESC;

# Q11. For each supplier, what percentage of purchase orders scored below that supplier's historical benchmark.

SELECT 
    s.supplier_name,
    s.avg_quality_score AS benchmark_score,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN pr.quality_score < s.avg_quality_score THEN 1 ELSE 0 END) AS below_benchmark_orders,
    ROUND(SUM(CASE WHEN pr.quality_score < s.avg_quality_score THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS below_benchmark_pct
FROM fact_procurement pr
JOIN dim_supplier s ON pr.supplier_id = s.supplier_id
GROUP BY s.supplier_name, s.avg_quality_score
ORDER BY below_benchmark_pct DESC;

#---------------------------------------- 4. Inventory & Logistics (Q12–Q15)-----------------------------------------------------

# Q12. Compare each warehouse's average stock level, reorder point, safety stock, and average buffer above the reorder point.

SELECT 
    f.facility_name, f.country,
    ROUND(AVG(i.stock_level), 1) AS avg_stock_level,
    ROUND(AVG(i.reorder_point), 1) AS avg_reorder_point,
    ROUND(AVG(i.safety_stock_level), 1) AS avg_safety_stock,
    ROUND(AVG(i.stock_level - i.reorder_point), 1) AS avg_buffer_above_reorder
FROM fact_inventory i
JOIN dim_facility f ON i.facility_id = f.facility_id
GROUP BY f.facility_name, f.country
ORDER BY avg_buffer_above_reorder ASC;

# Q13. Which top 5 products fell below their reorder_point most frequently, and what was their average stock level during those low-stock snapshots?

SELECT 
    p.product_name, p.spec, p.category,
    COUNT(*) AS low_stock_occurrences,
    ROUND(AVG(i.stock_level), 1) AS avg_stock_when_low
FROM fact_inventory i
JOIN dim_product p ON i.product_id = p.product_id
WHERE i.stock_level < i.reorder_point
GROUP BY p.product_id, p.product_name, p.spec, p.category
ORDER BY low_stock_occurrences DESC
LIMIT 5;

# Q14. Break down all shipments by status, showing shipment count, percentage share, total shipping cost, and average shipping cost.

SELECT 
    status,
    COUNT(*) AS shipment_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS status_share_pct,
    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost,
    ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost
FROM fact_shipment
GROUP BY status
ORDER BY shipment_count DESC;

# Q15. For each carrier, count how many shipments exceeded that carrier's own average shipping cost, and report the maximum single shipment cost.

WITH carrier_avg AS (
    SELECT carrier, AVG(shipping_cost) AS avg_carrier_cost
    FROM fact_shipment
    GROUP BY carrier
)
SELECT 
    s.carrier,
    COUNT(*) AS above_avg_shipments,
    ROUND(ca.avg_carrier_cost, 2) AS carrier_avg_cost,
    ROUND(MAX(s.shipping_cost), 2) AS max_shipping_cost
FROM fact_shipment s
JOIN carrier_avg ca ON s.carrier = ca.carrier
WHERE s.shipping_cost > ca.avg_carrier_cost
GROUP BY s.carrier, ca.avg_carrier_cost
ORDER BY above_avg_shipments DESC;