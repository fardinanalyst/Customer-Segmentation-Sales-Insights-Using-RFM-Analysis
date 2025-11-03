use nykaa_case_study;

select * from nykaa_csat_surveys;
select * from nykaa_customers;
select * from nykaa_deliveries;
select * from nykaa_order_items;
select * from nykaa_orders;
select * from nykaa_products;
select * from nykaa_tickets;


select c.customer_id, c.region, c.age_group, c.city_tier, c.preferred_platform, c.signup_date, c.state, 
o.order_id, o.order_date, o.platform, o.channel, o.payment_method, o.status, o.order_amount, 
oi.quantity, oi.price, oi.line_amount, 
p.product_id, p.product_name, p.category, p.price, 
d.promised_date, d.delivered_date, d.delay_days, 
t.ticket_id, t.created_at, t.issue_type, t.channel, t.resolution_hours, 
cs.survey_date, cs.csat_score, cs.platform, cs.survey_id, cs.region, cs.city_tier
from nykaa_customers as c
join nykaa_orders as o
on c.customer_id = o.customer_id
join nykaa_order_items as oi
on o.order_id = oi.order_id
join nykaa_products as p 
on oi.product_id = p.product_id
LEFT JOIN nykaa_deliveries AS d
    ON o.order_id = d.order_id     -- ✅ deliveries link to orders
LEFT JOIN tickets_with_delay_reason AS t
    ON o.order_id = t.order_id     -- ✅ tickets link to orders
LEFT JOIN nykaa_csat_surveys AS cs
    ON o.order_id = cs.order_id;   -- ✅ csat linked to orders

CREATE INDEX idx_customer_id ON nykaa_orders(customer_id);
CREATE INDEX idx_order_id ON nykaa_order_items(order_id);
CREATE INDEX idx_product_id ON nykaa_order_items(product_id);
CREATE INDEX idx_order_id_delivery ON nykaa_deliveries(order_id);
CREATE INDEX idx_order_id_ticket ON nykaa_tickets(order_id);
CREATE INDEX idx_order_id_csat ON nykaa_csat_surveys(order_id);



select delay_reason
from nykaa_customers as c
join nykaa_orders as o
on c.customer_id = o.customer_id
join nykaa_order_items as oi
on o.order_id = oi.order_id
join nykaa_products as p 
on oi.product_id = p.product_id
LEFT JOIN nykaa_deliveries AS d
    ON o.order_id = d.order_id     -- ✅ deliveries link to orders
LEFT JOIN tickets_with_delay_reason AS t
    ON o.order_id = t.order_id     -- ✅ tickets link to orders
LEFT JOIN nykaa_csat_surveys AS cs
    ON o.order_id = cs.order_id;   -- ✅ csat linked to orders 
    
    
    
select * 
from nykaa_tickets; 


drop table nykaa_tickets;
