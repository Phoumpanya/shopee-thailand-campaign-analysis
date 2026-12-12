-- Question 3 (Top Product Categories per Campaign): In each campaign, which product category sells the most?
-- For example, during Songkran Sale, does Fashion (flower-print shirts, water guns) overtake Electronics?
SELECT 
     COALESCE(c.campaign_name, "Normal Day") AS campaign_name,
     p.category AS Product_Category,
     SUM(i.quantity) AS Total_unit_sold,
     ROUND(SUM(i.line_total),2) AS Total_Revenue
FROM shopee_orders_thailand AS o
INNER JOIN shopee_order_items_thailand  AS i
    ON o.order_id = i.order_id 
INNER JOIN shopee_products_thailand p
    ON i.product_id = p.product_id 
LEFT JOIN shopee_campaigns_thailand AS c
    ON o.campaign_id = c.campaign_id 
    
WHERE i.item_status = 'Completed'
GROUP BY c.campaign_name, c.campaign_type,p.category
ORDER BY c.campaign_name ASC, Total_Revenue DESC
    
