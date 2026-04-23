CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(50),
    rating DECIMAL(2,1)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    amount DECIMAL(6,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

INSERT INTO Customers VALUES (1, 'Asha', 'Chennai');
INSERT INTO Customers VALUES (2, 'Rahul', 'Bangalore');

INSERT INTO Restaurants VALUES (1, 'Spicy Hub', 4.5);
INSERT INTO Restaurants VALUES (2, 'Food Palace', 4.2);

INSERT INTO Orders VALUES (1, 1, 1, 250.00, '2024-05-01');
INSERT INTO Orders VALUES (2, 2, 2, 300.00, '2024-05-02');
INSERT INTO Orders VALUES (3, 1, 2, 150.00, '2024-05-03');

SELECT c.name AS customer, r.name AS restaurant, o.amount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Restaurants r ON o.restaurant_id = r.restaurant_id;

SELECT c.name, SUM(o.amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

SELECT r.name, AVG(o.amount) AS avg_order
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.name;

SELECT MAX(amount) AS highest_order FROM Orders;