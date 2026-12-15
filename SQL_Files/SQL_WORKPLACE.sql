-- Supply Chain Data Cleaning

SELECT *
FROM datacosupplychaindataset;

CREATE TABLE datacosupplychaindataset_wt
LIKE datacosupplychaindataset;

INSERT datacosupplychaindataset_wt
SELECT *
FROM datacosupplychaindataset;

SELECT `Customer City`
FROM datacosupplychaindataset_wt;

--

CREATE database supply_chain_databaseV1;

SELECT `Customer Id`, `Customer Fname`, `Customer Lname`, `Customer City`, `Customer Country`, `Customer Segment`, `Customer State`, `Customer Street`, `Customer Zipcode`, `Latitude`, `Longitude`
FROM datacosupplychaindataset_wt;

CREATE TABLE customers_info(
	customer_id INT PRIMARY KEY NOT NULL,
    customer_fname VARCHAR(100), 
    customer_lname VARCHAR(100), 
    customer_city VARCHAR(100),
    customer_country VARCHAR(100), 
    customer_segment VARCHAR(100), 
    customer_state VARCHAR(100), 
    customer_street VARCHAR(100), 
    customer_zipcode VARCHAR(100), 
    latitude DOUBLE, 
    longitude DOUBLE
);

INSERT INTO customers_info
SELECT DISTINCT `Customer Id`, `Customer Fname`, `Customer Lname`, `Customer City`, `Customer Country`, `Customer Segment`, `Customer State`, `Customer Street`, `Customer Zipcode`, `Latitude`, `Longitude`
FROM datacosupplychaindataset_wt;

UPDATE customers_info
SET customer_country = 'Estados Unidos'
WHERE customer_country = 'United States';

SELECT *
FROM customers_info;


--
SELECT DISTINCT `Department ID`, `Department Name`
FROM datacosupplychaindataset_wt;

CREATE TABLE departments_info(
	department_id INT PRIMARY KEY NOT NULL,
    department_name VARCHAR(100)
);

INSERT INTO departments_info
SELECT DISTINCT `Department ID`, `Department Name`
FROM datacosupplychaindataset_wt;

SELECT *
FROM departments_info;

--

SELECT DISTINCT `Category Id`, `Category Name`
FROM datacosupplychaindataset_wt;

CREATE TABLE products_category(
	category_id INT PRIMARY KEY NOT NULL,
    category_name VARCHAR(100)
);

INSERT INTO products_category
SELECT DISTINCT `Category Id`, `Category Name`
FROM datacosupplychaindataset_wt;

SELECT *
FROM products_category;

--

SELECT `shipping_id`, `Days for shipping (real)`, `Days for shipment (scheduled)`, `Delivery Status`, `Late_delivery_risk`, `Shipping Mode`, `shipping date (DateOrders)`
FROM datacosupplychaindataset_wt;

CREATE TABLE shipping_info(
	shipping_id INT PRIMARY KEY NOT NULL,
    days_shipping_real INT,
    days_shipment_scheduled INT,
    delivery_status VARCHAR(100),
    late_delivery_risk INT,
    shipping_mode VARCHAR(100),
    shipping_date DATETIME
);

INSERT shipping_info
SELECT DISTINCT `shipping_id`, `Days for shipping (real)`, `Days for shipment (scheduled)`, `Delivery Status`, `Late_delivery_risk`, `Shipping Mode`, STR_TO_DATE(`shipping date (DateOrders)`, '%m/%d/%Y %H:%i')
FROM datacosupplychaindataset_wt;

SELECT *
FROM shipping_info;

--

SELECT DISTINCT `Product Card Id`, `Product Category Id`, `Department Id`, `Product Name`, `Product Price`
FROM datacosupplychaindataset_wt;

CREATE TABLE products_info(
	product_card_id INT PRIMARY KEY NOT NULL,
    product_category_id INT,
    product_department_id INT,
    product_name VARCHAR(100),
    product_price DOUBLE(10,2),
    FOREIGN KEY (product_category_id) REFERENCES products_category(category_id),
    FOREIGN KEY (product_department_id) REFERENCES departments_info(department_id)
);

ALTER TABLE products_info
MODIFY COLUMN product_price DECIMAL(10,2);

INSERT INTO products_info
SELECT DISTINCT `Product Card Id`, `Product Category Id`, `Department Id`, `Product Name`, `Product Price`
FROM datacosupplychaindataset_wt;

SELECT *
FROM shipping_info;
--
SELECT DISTINCT `Order ID`, `Order customer Id`, `shipping_id`, STR_TO_DATE(`order date (DateOrders)`, '%m/%d/%Y %H:%i'), `Type`, `Order Status`, `Order Region`, `Market`, `Order City`, `Order Country`
FROM datacosupplychaindataset_wt;

CREATE TABLE orders_info(
	order_id INT PRIMARY KEY NOT NULL,
	order_customer_id INT,
    order_shipping_id INT,
    order_date DATETIME,
    `type` VARCHAR(100),
    order_status VARCHAR(100), 
    order_region VARCHAR(100), 
    order_state VARCHAR(100), 
    market VARCHAR(100), 
    order_city VARCHAR(100), 
    order_country VARCHAR(100),
	FOREIGN KEY (order_customer_id) REFERENCES customers_info(customer_id),
    FOREIGN KEY (order_shipping_id) REFERENCES shipping_info(shipping_id)
);

ALTER TABLE orders_info
MODIFY COLUMN order_country VARCHAR(100);

INSERT INTO orders_info
SELECT `Order ID`, `Order customer Id`, MIN(`shipping_id`), STR_TO_DATE(`order date (DateOrders)`, '%m/%d/%Y %H:%i'), `Type`, `Order Status`, `Order Region`, `Order State`,`Market`, `Order City`, `Order Country`
FROM datacosupplychaindataset_wt
GROUP BY 
    `Order Id`, `Order Customer Id`, STR_TO_DATE(`order date (DateOrders)`, '%m/%d/%Y %H:%i'), `Type`, `Order Status`, `Order Region`, `Order State`, `Market`, `Order City`, `Order Country`;

SELECT *
FROM orders_info;

--

SELECT DISTINCT `Order Item Id`, `Order Id`, `Product Card Id`, `Order Item Quantity`, `Order Item Product Price`, `Order Item Discount`, 
				`Order Item Discount Rate`, `Order Item Total`, `Sales`, `Benefit per order`, `Order Item Profit Ratio`
FROM datacosupplychaindataset_wt;

CREATE TABLE order_item_info(
	order_item_id INT PRIMARY KEY NOT NULL,
	order_id INT,
    product_card_id INT,
    order_item_quatity INT,
    order_item_product_price DECIMAL(10,2),
    order_item_discount DECIMAL(10,2), 
    order_item_discount_rate DECIMAL(10,2),  
    order_item_total DECIMAL(10,2), 
    sales DECIMAL(10,2), 
    benifit_per_order DECIMAL(10,2), 
    order_item_profit_ratio DECIMAL(10,2),  
	FOREIGN KEY (order_id) REFERENCES orders_info(order_id),
    FOREIGN KEY (product_card_id) REFERENCES products_info(product_card_id)
);

INSERT INTO order_item_info
SELECT `Order Item Id`, `Order Id`, `Product Card Id`, `Order Item Quantity`, `Order Item Product Price`, `Order Item Discount`, 
				`Order Item Discount Rate`, `Order Item Total`, `Sales`, `Benefit per order`, `Order Item Profit Ratio`
FROM datacosupplychaindataset_wt;

SELECT *
FROM order_item_info;


--
--
--
--
use supply_chain_databasev1;
CREATE TABLE customers_info(
	customer_id INT PRIMARY KEY NOT NULL,
    customer_fname VARCHAR(100), 
    customer_lname VARCHAR(100), 
    customer_city VARCHAR(100),
    customer_country VARCHAR(100), 
    customer_segment VARCHAR(100), 
    customer_state VARCHAR(100), 
    customer_street VARCHAR(100), 
    customer_zipcode VARCHAR(100), 
    latitude DOUBLE, 
    longitude DOUBLE
);

INSERT INTO supply_chain_databasev1.customers_info
SELECT *
FROM supply_chain_database.customers_info;

SELECT *
FROM supply_chain_databasev1.customers_info;

UPDATE customers_info
SET customer_country = 'Estados Unidos'
WHERE customer_country = 'United States';

--

CREATE TABLE departments_info(
	department_id INT PRIMARY KEY NOT NULL,
    department_name VARCHAR(100)
);

INSERT INTO supply_chain_databasev1.departments_info
SELECT *
FROM supply_chain_database.departments_info;

SELECT *
FROM supply_chain_databasev1.departments_info;

--

CREATE TABLE products_category(
	category_id INT PRIMARY KEY NOT NULL,
    category_name VARCHAR(100)
);

INSERT INTO supply_chain_databasev1.products_category
SELECT *
FROM supply_chain_database.products_category;

SELECT *
FROM supply_chain_databasev1.products_category;

--

CREATE TABLE shipping_info(
	shipping_id INT PRIMARY KEY NOT NULL,
    days_shipping_real INT,
    days_shipment_scheduled INT,
    delivery_status VARCHAR(100),
    late_delivery_risk INT,
    shipping_mode VARCHAR(100),
    shipping_date DATETIME
);

INSERT INTO supply_chain_databasev1.shipping_info
SELECT *
FROM supply_chain_database.shipping_info;

SELECT *
FROM supply_chain_databasev1.shipping_info;

--

CREATE TABLE products_info(
	product_card_id INT PRIMARY KEY NOT NULL,
    product_category_id INT,
    product_department_id INT,
    product_name VARCHAR(100),
    product_price DECIMAL(10,2),
    FOREIGN KEY (product_category_id) REFERENCES products_category(category_id),
    FOREIGN KEY (product_department_id) REFERENCES departments_info(department_id)
);

INSERT INTO supply_chain_databasev1.products_info
SELECT *
FROM supply_chain_database.products_info;

SELECT *
FROM supply_chain_databasev1.products_info;

--

CREATE TABLE orders_info(
	order_id INT PRIMARY KEY NOT NULL,
	order_customer_id INT,
    order_shipping_id INT,
    order_date DATETIME,
    `type` VARCHAR(100),
    order_status VARCHAR(100), 
    order_region VARCHAR(100), 
    order_state VARCHAR(100), 
    market VARCHAR(100), 
    order_city VARCHAR(100), 
    order_country VARCHAR(100),
	FOREIGN KEY (order_customer_id) REFERENCES customers_info(customer_id),
    FOREIGN KEY (order_shipping_id) REFERENCES shipping_info(shipping_id)
);

INSERT INTO supply_chain_databasev1.orders_info
SELECT *
FROM supply_chain_database.orders_info;

SELECT *
FROM supply_chain_databasev1.orders_info;

--

CREATE TABLE order_item_info(
	order_item_id INT PRIMARY KEY NOT NULL,
	order_id INT,
    product_card_id INT,
    order_item_quatity INT,
    order_item_product_price DECIMAL(10,2),
    order_item_discount DECIMAL(10,2), 
    order_item_discount_rate DECIMAL(10,2),  
    order_item_total DECIMAL(10,2), 
    sales DECIMAL(10,2), 
    benifit_per_order DECIMAL(10,2), 
    order_item_profit_ratio DECIMAL(10,2),  
	FOREIGN KEY (order_id) REFERENCES orders_info(order_id),
    FOREIGN KEY (product_card_id) REFERENCES products_info(product_card_id)
);

INSERT INTO supply_chain_databasev1.order_item_info
SELECT *
FROM supply_chain_database.order_item_info;

SELECT *
FROM supply_chain_databasev1.order_item_info;


