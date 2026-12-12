-- Question 6 (Delivery Efficiency Preparation): Get estimated_delivery_start and estimated_delivery_end,
-- split between orders in big campaigns and normal days, and send them to Python to check whether delivery has a bottleneck during festivals.
SELECT 
     o.order_id,
     o.order_date,
     COALESCE(c.campaign_name, "Normal Day") AS campaign_name,
     i.estimated_delivery_start,
     i.estimated_delivery_end
FROM shopee_orders_thailand AS o
INNER JOIN shopee_order_items_thailand  AS i
    ON o.order_id = i.order_id 
LEFT JOIN shopee_campaigns_thailand AS c
    ON o.campaign_id = c.campaign_id 
WHERE i.item_status = 'Completed'
LIMIT  100
    
