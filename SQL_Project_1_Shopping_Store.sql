------------------------///SQL Project-1///-------------------------

--------------Create Customers Table----------------
CREATE TABLE customers
(
cust_id SERIAL PRIMARY KEY,
cust_name VARCHAR(150) NOT NULL
);

--------------Create Orders Table----------------
CREATE TABLE orders
(
order_id SERIAL PRIMARY KEY,
order_date DATE NOT NULL, 
cust_id INT NOT NULL, 
FOREIGN KEY (cust_id) REFERENCES 
customers(cust_id)
); 

--------------Create Products Table----------------
CREATE TABLE products
(
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(200) NOT NULL, 
product_price INT NOT NULL
);

--------------Create Order_Items Table----------------
CREATE TABLE order_items
(
items_id SERIAL PRIMARY KEY, 
quantity INT NOT NULL,
order_id INT NOT NULL, 
product_id INT NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

======================================================================

----------INSERTING INTO Customers Table------------
INSERT INTO customers(cust_name)
VALUES
('Raju'), ('Sham'), ('Paul'), ('Alex');

----------READING Customers Table------------
SELECT * FROM customers;

----------INSERTING INTO Orders Table------------
INSERT INTO orders(order_date, cust_id)
VALUES
('2024-01-01', 1), --Raju 1st Order
('2024-02-01', 2), --Sham 1st Order
('2024-03-01', 3), --Paul 1st Order
('2024-04-04', 2); -- Sham 2nd Order

----------READING Orders Table------------
SELECT * FROM orders;

----------INSERTING INTO Products Table------------
INSERT INTO products(product_name, product_price)
VALUES
('Laptop', 55000),
('Mouse', 500),
('Keyboard', 800),
('Cable', 250);

----------READING Products Table------------
SELECT * FROM products;

----------INSERTING INTO Order_Items Table------------
INSERT INTO order_items(order_id, product_id, quantity)
VALUES
(1,1,1), ---Raju ordered 1 laptop
(1,4,2), ---Raju ordered 2 cables
(2,1,1), ---Sham ordered 1 laptop
(3,2,1), ---Paul ordered 1 mouse
(3,4,5), ---Paul ordered 5 cable
(4,3,1); ---Sham ordered 1 Keyboard

----------READING Order_Items Table------------
SELECT * FROM order_items;

=======================================================================

--------------//TASK-1 Join all the four tables//--------------
SELECT 
*
FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id;

----------//TASK-2 Show product_id as well as product_name//-----------
SELECT * FROM order_items o 
INNER JOIN products p 
ON p.product_id = o.product_id;

----------//TASK-3 Show only product_id and product_name//------------
SELECT p.product_id AS Product_ID, p.product_name AS Name_of_product FROM order_items o 
JOIN products p 
ON p.product_id = o.product_id;

----------//TASK-4 Show only product_name and quantity//------------
SELECT p.product_name, oi.quantity FROM order_items oi 
JOIN products p 
ON p.product_id = oi.product_id;

-----//TASK-5 Show product_name, date of purchase with quantity//------------
SELECT p.product_name, o.order_date AS Date_of_Purchase, oi.quantity 
FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN orders o
ON o.order_id = oi.order_id; 

-----//TASK-6 Show product_name, name of customer with quantity//------------
SELECT p.product_name, c.cust_name AS Customer_name, oi.quantity 
FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id;

-----//TASK-7 Show product_name, name of customer, order date with quantity//------------
SELECT 
p.product_name, 
c.cust_name AS Customer_name, 
o.order_date AS Date_of_purchase, 
oi.quantity

FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id;

-----//TASK-9 Show product_name, name of customer, order date with quantity and price//------------
SELECT 
c.cust_name AS Customer_Name,
p.product_name,  
o.order_date AS Date_of_purchase,
p. product_price AS Price_of_product,
oi.quantity

FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id;

-----//TASK-10 Show product_name, name of customer,---------------------------
---order date with quantity, price and total billing amount//------------
SELECT 
c.cust_name AS Customer_name,
p.product_name, 
p.product_price,
oi.quantity,
(oi.quantity*p.product_price) AS Total_Billing_Amount,
o.order_date AS Date_of_purchase

FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id;

-----//TASK-11 Show product_name, name of customer,---------------------------
---order date with quantity, price and total billing amount
---------only for RAJU//------------
SELECT 
c.cust_name AS Customer_name,
p.product_name, 
p.product_price,
oi.quantity,
(oi.quantity*p.product_price) AS Total_Billing_Amount,
o.order_date AS Date_of_purchase

FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id

WHERE c.cust_name = 'Raju';

-----//TASK-12 Show total amount of purchase done by each customers//------------
SELECT 
c.cust_name AS Customer_name,
SUM((oi.quantity*p.product_price)) AS Total_Purchase
FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id

GROUP BY c.cust_name;

-----//TASK-13 Show total quantities of products purchased by each customers//------------
SELECT 
c.cust_name AS Customer_name,
SUM(oi.quantity) AS Total_Quantity
FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id

GROUP BY c.cust_name;

-----//TASK-14 Find total quantities purchased for each product//------------
SELECT 
p.product_name,
SUM(oi.quantity) AS Quantity_of_product
FROM order_items oi 
JOIN 
products p
ON p. product_id = oi. product_id

GROUP BY p.product_name;