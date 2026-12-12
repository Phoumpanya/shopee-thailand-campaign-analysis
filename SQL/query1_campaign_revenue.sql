-- Question 1 (Campaign Revenue & Volume): Which campaign in Thailand (for example 11.11, 12.12, Songkran Sale) 
--      has the highest total revenue (SUM(line_total)) and the most orders?
SELECT 
    COALESCE(c.campaign_name, 'Normal Day') AS campaign_name, 
    COUNT(DISTINCT o.order_id) AS total_orders,                     
    SUM(i.quantity) AS total_units_sold,                            
    ROUND(SUM(i.line_total),2) AS total_revenue                               
FROM shopee_orders_thailand AS o
INNER JOIN shopee_order_items_thailand AS i 
    ON o.order_id = i.order_id 
LEFT JOIN shopee_campaigns_thailand AS c 
    ON o.campaign_id = c.campaign_id 
WHERE i.item_status = 'Completed'
GROUP BY c.campaign_name                        
ORDER BY total_revenue DESC;                                      
    
