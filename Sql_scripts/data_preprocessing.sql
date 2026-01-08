EXEC sp_config

-- Fixing column daa types 

alter table dim_delivery_partner
alter column delivery_partner_id varchar(50)

alter table dim_delivery_partner
alter column city varchar(50)

alter table dim_delivery_partner
alter column vehicle_type varchar(50)

alter table dim_delivery_partner
alter column is_active int

alter table dim_menu_item
alter column menu_item_id varchar(50)

alter table dim_menu_item
alter column restaurant_id varchar(50)

alter table dim_menu_item
alter column item_name varchar(50)

alter table dim_menu_item
alter column category varchar(50)

alter table dim_menu_item
alter column is_veg int

alter table dim_restaurant
alter column city varchar(50)
alter table dim_restaurant
alter column cuisine_type varchar(50)
alter table dim_restaurant
alter column partner_type varchar(50)

-- Creatin indexes
-- Speeds up filtering by date and grouping by customer
CREATE INDEX idx_orders_date 
ON fact_orders (order_date, customer_id);

-- Speeds up joins with ratings and delivery tables
CREATE INDEX idx_orders_id 
ON fact_orders (order_id);

-- Speeds up rating calculations
CREATE INDEX idx_ratings_order_id 
ON fact_ratings (order_id);

-- Speeds up delivery delay calculations
CREATE INDEX idx_delivery_order_id 
ON fact_delivery_performance (order_id);

-- Ensure these are indexed for fast pattern lookups
CREATE INDEX idx_dim_customer_id ON dim_customer (customer_id);
CREATE INDEX idx_dim_restaurant_id ON dim_restaurant (restaurant_id);

CREATE INDEX idx_orders_optimization 
ON fact_orders (order_date, customer_id) 
INCLUDE (total_amount);