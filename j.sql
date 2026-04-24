```sql id="q7n1zf"
-- Create Customers table
CREATE TABLE Customers (
    customer_id INT,
    name VARCHAR(50)
);

-- Create Orders table
CREATE TABLE Orders (
    order_id INT,
    customer_id INT,
    product VARCHAR(50),
    country VARCHAR(50)
);

-- Insert sample data
INSERT INTO Customers VALUES (1, 'Aarav');
INSERT INTO Customers VALUES (2, 'Amor');
INSERT INTO Customers VALUES (3, 'John');

INSERT INTO Orders VALUES (101, 1, 'Laptop', 'USA');
INSERT INTO Orders VALUES (102, 2, 'Phone', 'UK');
INSERT INTO Orders VALUES (103, 3, 'Tablet', 'Canada');

-- Query using LIKE
SELECT Customers.name, Orders.product, Orders.country
FROM Customers
JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Customers.name LIKE 'a%'
   OR Customers.name LIKE '%or%';
```
