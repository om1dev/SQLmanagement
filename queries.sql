
-- 1) Find out the top 3 customers with the most number of orders
-- 2) Find the 2nd and 3rd most ordered dishes from all RESTAURANTS
-- 3) Find the latest order of the most elderly customers




-- Creating the tables structure

CREATE TABLE CUSTOMERS (
  custId int PRIMARY KEY,
  Name varchar(20),
  Age int,
  City varchar(15)
);

CREATE TABLE ORDERS (
  orderId int PRIMARY KEY,
  custId int,
  orderDate date,
  FOREIGN KEY (custId) REFERENCES CUSTOMERS(custId)
);

CREATE TABLE RESTAURANTS (
  restaurantId int PRIMARY KEY,
  dishId int,
  City varchar(15),
  Price float
);

CREATE TABLE ORDER_DETAILS (
  orderId int,
  custId int,
  restaurantId int,
  dishId int,
  Total_Amount float,
  FOREIGN KEY (orderId) REFERENCES ORDERS(orderId),
  FOREIGN KEY (custId) REFERENCES CUSTOMERS(custId),
  FOREIGN KEY (restaurantId) REFERENCES RESTAURANTS(restaurantId)
);



-- Inserting the data inside the TABLE

INSERT INTO CUSTOMERS VALUES
(1,'Soham',20,'Nagpur'),
(2,'Alex',22,'Mumbai'),
(3,'John',25,'Delhi'),
(4,'Emma',23,'Pune'),
(5,'Liam',24,'Chennai'),
(6,'Noah',21,'Bangalore'),
(7,'Olivia',26,'Hyderabad'),
(8,'Ava',22,'Kolkata'),
(9,'William',27,'Jaipur'),
(10,'James',28,'Surat'),
(11,'Lucas',23,'Indore'),
(12,'Mia',21,'Bhopal'),
(13,'Ethan',29,'Lucknow'),
(14,'Sophia',24,'Patna'),
(15,'Logan',26,'Nagpur'),
(16,'Isabella',22,'Mumbai'),
(17,'Mason',23,'Delhi'),
(18,'Charlotte',25,'Pune'),
(19,'Elijah',27,'Chennai'),
(20,'Amelia',24,'Bangalore');

INSERT INTO ORDERS VALUES
(101,1,'2026-04-01'),
(102,2,'2026-04-02'),
(103,3,'2026-04-03'),
(104,4,'2026-04-04'),
(105,5,'2026-04-05'),
(106,6,'2026-04-06'),
(107,7,'2026-04-07'),
(108,8,'2026-04-08'),
(109,9,'2026-04-09'),
(110,10,'2026-04-10'),
(111,11,'2026-04-11'),
(112,12,'2026-04-12'),
(113,13,'2026-04-13'),
(114,14,'2026-04-14'),
(115,15,'2026-04-15'),
(116,16,'2026-04-16'),
(117,17,'2026-04-17'),
(118,18,'2026-04-18'),
(119,19,'2026-04-19'),
(120,20,'2026-04-20');

INSERT INTO RESTAURANTS VALUES
(201,1,'Nagpur',250),
(202,2,'Mumbai',300),
(203,3,'Delhi',200),
(204,4,'Pune',220),
(205,5,'Chennai',270),
(206,6,'Bangalore',280),
(207,7,'Hyderabad',260),
(208,8,'Kolkata',240),
(209,9,'Jaipur',210),
(210,10,'Surat',230),
(211,11,'Indore',220),
(212,12,'Bhopal',200),
(213,13,'Lucknow',210),
(214,14,'Patna',190),
(215,15,'Nagpur',260),
(216,16,'Mumbai',310),
(217,17,'Delhi',205),
(218,18,'Pune',225),
(219,19,'Chennai',275),
(220,20,'Bangalore',285);

INSERT INTO ORDER_DETAILS VALUES
(101,1,201,1,250),
(102,2,202,2,300),
(103,3,203,3,200),
(104,4,204,4,220),
(105,5,205,5,270),
(106,6,206,6,280),
(107,7,207,7,260),
(108,8,208,8,240),
(109,9,209,9,210),
(110,10,210,10,230),
(111,11,211,11,220),
(112,12,212,12,200),
(113,13,213,13,210),
(114,14,214,14,190),
(115,15,215,15,260),
(116,16,216,16,310),
(117,17,217,17,205),
(118,18,218,18,225),
(119,19,219,19,275),
(120,20,220,20,285);


-- Display tables

SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;
SELECT * FROM RESTAURANTS;
SELECT * FROM ORDER_DETAILS;



-- 1) Find out the top 3 customers with the most number of orders

SELECT TOP 3 c.Name, COUNT(o.orderId) AS Total_Orders
FROM CUSTOMERS c
JOIN ORDERS o ON c.custId = o.custId
GROUP BY c.custId, c.Name
ORDER BY Total_Orders DESC;

-- 2) Find the 2nd and 3rd most ordered dishes from all RESTAURANTS

SELECT dishId, Total_Orders
FROM (
    SELECT dishId, COUNT(*) AS Total_Orders,
           ROW_NUMBER() OVER (ORDER BY COUNT(*) DESC) AS rn
    FROM ORDER_DETAILS
    GROUP BY dishId
) t
WHERE rn IN (2,3);

-- 3) Find the latest order of the most elderly customers

SELECT c.Name, o.orderId, o.orderDate
FROM CUSTOMERS c
JOIN ORDERS o ON c.custId = o.custId
WHERE c.Age = (SELECT MAX(Age) FROM CUSTOMERS)
AND o.orderDate = (
    SELECT MAX(o2.orderDate)
    FROM ORDERS o2
    WHERE o2.custId = c.custId
);