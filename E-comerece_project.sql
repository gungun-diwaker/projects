CREATE DATABASE EcommerceDB;
GO

USE EcommerceDB;
GO

CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Gender VARCHAR(10),
    City VARCHAR(100),
    State VARCHAR(100),
    RegistrationDate DATE NOT NULL,

    CHECK (Gender IN ('Male','Female','Other'))
);


CREATE TABLE Categories
(
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(100) UNIQUE NOT NULL
);


CREATE TABLE Products
(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryID INT NOT NULL,
    ProductName VARCHAR(150) NOT NULL,
    CostPrice DECIMAL(10,2) NOT NULL,
    SellingPrice DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL,

    FOREIGN KEY (CategoryID)
    REFERENCES Categories(CategoryID),

    CHECK (CostPrice >= 0),
    CHECK (SellingPrice >= 0),
    CHECK (StockQuantity >= 0)
);


CREATE TABLE Orders
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    OrderStatus VARCHAR(20) NOT NULL,

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    CHECK (OrderStatus IN
    ('Delivered','Pending','Cancelled','Returned'))
);


CREATE TABLE OrderItems
(
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    Discount DECIMAL(5,2) DEFAULT 0,

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID),

    CHECK (Quantity > 0),
    CHECK (UnitPrice >= 0),
    CHECK (Discount BETWEEN 0 AND 100)
);


CREATE TABLE Payments
(
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentDate DATE,
    PaymentMethod VARCHAR(30),
    Amount DECIMAL(12,2) NOT NULL,
    PaymentStatus VARCHAR(20) NOT NULL,

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    CHECK (Amount >= 0),
    CHECK (PaymentStatus IN
    ('Successful','Failed','Refunded','Pending'))
);



CREATE TABLE Shipments
(
    ShipmentID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ShipDate DATE,
    DeliveryDate DATE,
    DeliveryStatus VARCHAR(30),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    CHECK (DeliveryDate IS NULL OR ShipDate IS NULL
           OR DeliveryDate >= ShipDate)
);


CREATE TABLE Returns
(
    ReturnID INT IDENTITY(1,1) PRIMARY KEY,
    OrderItemID INT NOT NULL,
    ReturnDate DATE NOT NULL,
    ReturnQuantity INT NOT NULL,
    ReturnReason VARCHAR(200),

    FOREIGN KEY (OrderItemID)
    REFERENCES OrderItems(OrderItemID),

    CHECK (ReturnQuantity > 0)
);


INSERT INTO Customers
(CustomerName, Email, Gender, City, State, RegistrationDate)
VALUES
('Rahul Sharma','rahul@gmail.com','Male','Delhi','Delhi','2024-01-15'),
('Priya Verma','priya@gmail.com','Female','Mumbai','Maharashtra','2024-02-10'),
('Amit Kumar','amit@gmail.com','Male','Lucknow','Uttar Pradesh','2024-03-05'),
('Neha Singh','neha@gmail.com','Female','Jaipur','Rajasthan','2024-03-20'),
('Rohit Gupta','rohit@gmail.com','Male','Delhi','Delhi','2024-04-12'),
('Anjali Mehta','anjali@gmail.com','Female','Pune','Maharashtra','2024-05-18'),
('Vikas Yadav','vikas@gmail.com','Male','Noida','Uttar Pradesh','2024-06-01'),
('Sneha Patel','sneha@gmail.com','Female','Ahmedabad','Gujarat','2024-06-25'),
('Karan Malhotra','karan@gmail.com','Male','Bangalore','Karnataka','2024-07-11'),
('Pooja Agarwal','pooja@gmail.com','Female','Mathura','Uttar Pradesh','2024-08-09');


INSERT INTO Categories (CategoryName)
VALUES
('Electronics'),
('Clothing'),
('Home & Kitchen'),
('Beauty'),
('Sports');


INSERT INTO Products
(CategoryID, ProductName, CostPrice, SellingPrice, StockQuantity)
VALUES
(1,'Laptop',40000,55000,50),
(1,'Smartphone',15000,22000,100),
(1,'Headphones',800,1500,200),
(2,'T-Shirt',300,600,150),
(2,'Jeans',700,1200,100),
(3,'Mixer Grinder',1800,2800,60),
(3,'Air Fryer',3500,5000,40),
(4,'Face Cream',200,450,250),
(4,'Perfume',500,1000,120),
(5,'Running Shoes',1200,2200,80);


INSERT INTO Orders
(CustomerID, OrderDate, OrderStatus)
VALUES
(1,'2025-01-05','Delivered'),
(2,'2025-01-10','Delivered'),
(3,'2025-01-15','Cancelled'),
(4,'2025-02-02','Delivered'),
(5,'2025-02-08','Delivered'),
(6,'2025-02-15','Pending'),
(7,'2025-03-01','Delivered'),
(8,'2025-03-10','Returned'),
(9,'2025-03-18','Delivered'),
(10,'2025-04-05','Delivered'),
(1,'2025-04-12','Delivered'),
(2,'2025-04-20','Pending'),
(3,'2025-05-03','Delivered'),
(4,'2025-05-15','Cancelled'),
(5,'2025-06-01','Delivered');


INSERT INTO OrderItems
(OrderID, ProductID, Quantity, UnitPrice, Discount)
VALUES
(1,1,1,55000,5),
(1,3,2,1500,0),
(2,2,1,22000,10),
(2,4,3,600,5),
(3,5,1,1200,0),
(4,6,2,2800,5),
(4,8,2,450,0),
(5,1,1,55000,10),
(5,10,1,2200,5),
(6,7,1,5000,0),
(7,2,2,22000,5),
(7,9,1,1000,0),
(8,4,2,600,0),
(8,8,1,450,0),
(9,10,2,2200,10),
(9,3,1,1500,0),
(10,6,1,2800,5),
(10,9,2,1000,10),
(11,1,1,55000,5),
(11,5,2,1200,0),
(12,2,1,22000,0),
(13,7,1,5000,10),
(13,8,3,450,0),
(14,3,2,1500,0),
(15,10,1,2200,5);


INSERT INTO Payments
(OrderID, PaymentDate, PaymentMethod, Amount, PaymentStatus)
VALUES
(1,'2025-01-05','UPI',55550,'Successful'),
(2,'2025-01-10','Credit Card',22780,'Successful'),
(3,'2025-01-15','UPI',1200,'Failed'),
(4,'2025-02-02','Debit Card',6120,'Successful'),
(5,'2025-02-08','Credit Card',51690,'Successful'),
(6,'2025-02-15','UPI',5000,'Pending'),
(7,'2025-03-01','Net Banking',42800,'Successful'),
(8,'2025-03-10','UPI',1650,'Refunded'),
(9,'2025-03-18','Credit Card',5460,'Successful'),
(10,'2025-04-05','Debit Card',4560,'Successful'),
(11,'2025-04-12','Credit Card',54520,'Successful'),
(12,'2025-04-20','UPI',22000,'Pending'),
(13,'2025-05-03','UPI',5715,'Successful'),
(14,'2025-05-15','Debit Card',3000,'Failed'),
(15,'2025-06-01','UPI',2090,'Successful');


INSERT INTO Shipments
(OrderID, ShipDate, DeliveryDate, DeliveryStatus)
VALUES
(1,'2025-01-06','2025-01-09','Delivered'),
(2,'2025-01-11','2025-01-14','Delivered'),
(3,NULL,NULL,'Cancelled'),
(4,'2025-02-03','2025-02-07','Delivered'),
(5,'2025-02-09','2025-02-12','Delivered'),
(6,NULL,NULL,'Processing'),
(7,'2025-03-02','2025-03-06','Delivered'),
(8,'2025-03-11','2025-03-15','Returned'),
(9,'2025-03-19','2025-03-22','Delivered'),
(10,'2025-04-06','2025-04-10','Delivered'),
(11,'2025-04-13','2025-04-17','Delivered'),
(12,NULL,NULL,'Processing'),
(13,'2025-05-04','2025-05-09','Delivered'),
(14,NULL,NULL,'Cancelled'),
(15,'2025-06-02','2025-06-05','Delivered');


INSERT INTO Returns
(OrderItemID, ReturnDate, ReturnQuantity, ReturnReason)
VALUES
(13,'2025-03-16',1,'Wrong Size'),
(14,'2025-03-16',1,'Damaged Product');


SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderItems;
SELECT * FROM Payments;
SELECT * FROM Shipments;
SELECT * FROM Returns;


	Basic question
1	Display all customers from Delhi.
SELECT *
FROM Customers
WHERE City = 'Delhi';


2	Find all products with a selling price greater than ₹2,000.
SELECT *
FROM Products
WHERE SellingPrice > 2000;


3	Display all delivered orders.
SELECT *
FROM Orders
WHERE OrderStatus = 'Delivered';



4	Find customers registered after January 2024.
SELECT *
FROM Customers
WHERE RegistrationDate > '2024-01-31';



5	Display products in ascending order of selling price.
SELECT *
FROM Products
ORDER BY SellingPrice ASC;



6	Find the top 5 most expensive products.
SELECT TOP 5 *
FROM Products
ORDER BY SellingPrice DESC;



7	Count the total number of customers.
SELECT COUNT(*) AS TotalCustomers
FROM Customers;



8	Find the average selling price of products.
SELECT AVG(SellingPrice) AS AverageSellingPrice
FROM Products;



9	Find the total stock quantity of all products.
SELECT SUM(StockQuantity) AS TotalStock
FROM Products;



10	Display orders placed between January and March 2025.
SELECT *
FROM Orders
WHERE OrderDate BETWEEN '2025-01-01' AND '2025-03-31';


Level 2 – Aggregate Functions and GROUP BY (Q11–Q20)


11	Find the total number of orders.
SELECT
    COUNT(*) AS TotalOrders
FROM Orders;

12	Calculate total orders by order status.
SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders
FROM Orders
GROUP BY OrderStatus;


13	Find the number of customers in each city.
SELECT
    City,
    COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY City
ORDER BY TotalCustomers DESC;


14	Calculate average product price by category.
SELECT
    C.CategoryName,
    AVG(P.SellingPrice) AS AveragePrice
FROM Products P
INNER JOIN Categories C
    ON P.CategoryID = C.CategoryID
GROUP BY C.CategoryName
ORDER BY AveragePrice DESC;



15	Find total quantity sold for each product.
SELECT
    P.ProductName,
    SUM(OI.Quantity) AS TotalQuantitySold
FROM OrderItems OI
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY TotalQuantitySold DESC;



16	Calculate total revenue generated by each product.

SELECT
    P.ProductName,
    SUM(
        OI.Quantity *
        OI.UnitPrice *
        (1 - OI.Discount / 100.0)
    ) AS TotalRevenue
FROM OrderItems OI
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY TotalRevenue DESC;


17	Find total sales by month.
SELECT
    YEAR(O.OrderDate) AS SalesYear,
    MONTH(O.OrderDate) AS SalesMonth,
    SUM(
        OI.Quantity *
        OI.UnitPrice *
        (1 - OI.Discount / 100.0)
    ) AS TotalSales
FROM Orders O
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
WHERE O.OrderStatus = 'Delivered'
GROUP BY
    YEAR(O.OrderDate),
    MONTH(O.OrderDate)
ORDER BY
    SalesYear,
    SalesMonth;



18	Find categories having more than 2 products.
SELECT
    C.CategoryName,
    COUNT(P.ProductID) AS TotalProducts
FROM Categories C
INNER JOIN Products P
    ON C.CategoryID = P.CategoryID
GROUP BY C.CategoryName
HAVING COUNT(P.ProductID) > 2;



19	Calculate total revenue by payment method.
SELECT
    PaymentMethod,
    SUM(Amount) AS TotalPayment
FROM Payments
WHERE PaymentStatus = 'Successful'
GROUP BY PaymentMethod
ORDER BY TotalPayment DESC;



20	Find the top 3 cities based on number of orders.
SELECT TOP 3
    C.City,
    COUNT(O.OrderID) AS TotalOrders
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
GROUP BY C.City
ORDER BY TotalOrders DESC, C.City ASC;



Level 3 – Joins and Subqueries (Q21–Q35)



21	Display customer names with their order IDs and order dates.
SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderDate
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
ORDER BY O.OrderDate;



22	Display product names with their category names.
SELECT
    P.ProductName,
    C.CategoryName
FROM Products P
INNER JOIN Categories C
    ON P.CategoryID = C.CategoryID;



23	Find customers who have never placed an order.
SELECT
    C.CustomerID,
    C.CustomerName
FROM Customers C
LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;



24	Find products that have never been ordered.
SELECT
    P.ProductID,
    P.ProductName
FROM Products P
LEFT JOIN OrderItems OI
    ON P.ProductID = OI.ProductID
WHERE OI.ProductID IS NULL;



25	Display order details with customer and product information.
SELECT
    O.OrderID,
    O.OrderDate,
    C.CustomerName,
    P.ProductName,
    OI.Quantity,
    OI.UnitPrice,
    OI.Discount,
    OI.Quantity * OI.UnitPrice *
        (1 - OI.Discount / 100.0) AS TotalAmount
FROM Orders O
INNER JOIN Customers C
    ON O.CustomerID = C.CustomerID
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
ORDER BY O.OrderID;



26	Find customers who have placed more than 2 orders.
SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
HAVING COUNT(O.OrderID) > 2;



27	Find products priced above the average product price.
SELECT
    ProductName,
    SellingPrice
FROM Products
WHERE SellingPrice >
(
    SELECT AVG(SellingPrice)
    FROM Products
);


28	Find customers who have purchased Electronics products.
SELECT DISTINCT
    C.CustomerName
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
INNER JOIN Categories CAT
    ON P.CategoryID = CAT.CategoryID
WHERE CAT.CategoryName = 'Electronics';



29	Display orders with successful payments.
SELECT
    O.OrderID,
    O.OrderDate,
    P.PaymentMethod,
    P.Amount,
    P.PaymentStatus
FROM Orders O
INNER JOIN Payments P
    ON O.OrderID = P.OrderID
WHERE P.PaymentStatus = 'Successful';


30	Find customers who have never made a successful payment.
SELECT
    C.CustomerID,
    C.CustomerName
FROM Customers C
WHERE NOT EXISTS
(
    SELECT 1
    FROM Orders O
    INNER JOIN Payments P
        ON O.OrderID = P.OrderID
    WHERE O.CustomerID = C.CustomerID
      AND P.PaymentStatus = 'Successful'
);



31	Find the highest-revenue product in each category.
WITH ProductRevenue AS
(
    SELECT
        C.CategoryName,
        P.ProductID,
        P.ProductName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalRevenue
    FROM Categories C
    INNER JOIN Products P
        ON C.CategoryID = P.CategoryID
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY
        C.CategoryName,
        P.ProductID,
        P.ProductName
),
RankedProducts AS
(
    SELECT *,
        RANK() OVER
        (
            PARTITION BY CategoryName
            ORDER BY TotalRevenue DESC
        ) AS RevenueRank
    FROM ProductRevenue
)
SELECT
    CategoryName,
    ProductName,
    TotalRevenue
FROM RankedProducts
WHERE RevenueRank = 1;



32	Find customers whose total spending is above the average customer spending.
WITH CustomerSpending AS
(
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalSpending
    FROM Customers C
    INNER JOIN Orders O
        ON C.CustomerID = O.CustomerID
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY C.CustomerID, C.CustomerName
)
SELECT
    CustomerName,
    TotalSpending
FROM CustomerSpending
WHERE TotalSpending >
(
    SELECT AVG(TotalSpending)
    FROM CustomerSpending
);



33	Find orders containing more than one product.
SELECT
    O.OrderID,
    COUNT(DISTINCT OI.ProductID) AS TotalProducts
FROM Orders O
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
GROUP BY O.OrderID
HAVING COUNT(DISTINCT OI.ProductID) > 1;



34	Find products purchased by customers from Uttar Pradesh.
SELECT DISTINCT
    P.ProductName,
    C.CustomerName,
    C.State
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
WHERE C.State = 'Uttar Pradesh';


35	Find the second-highest selling product by revenue.
WITH ProductRevenue AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalRevenue
    FROM Products P
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY P.ProductID, P.ProductName
),
RankedProducts AS
(
    SELECT *,
        DENSE_RANK() OVER
        (
            ORDER BY TotalRevenue DESC
        ) AS RevenueRank
    FROM ProductRevenue
)
SELECT
    ProductName,
    TotalRevenue
FROM RankedProducts
WHERE RevenueRank = 2;





Level 4 – Advanced SQL and Window Functions (Q36–Q50)



36	Rank products based on revenue using RANK().
WITH ProductRevenue AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalRevenue
    FROM Products P
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY P.ProductID, P.ProductName
)
SELECT
    ProductName,
    TotalRevenue,
    RANK() OVER (
        ORDER BY TotalRevenue DESC
    ) AS RevenueRank
FROM ProductRevenue;


37	Find the top 3 products in each category using ROW_NUMBER().
WITH ProductRevenue AS
(
    SELECT
        C.CategoryName,
        P.ProductName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalRevenue
    FROM Categories C
    INNER JOIN Products P
        ON C.CategoryID = P.CategoryID
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY C.CategoryName, P.ProductName
),
RankedProducts AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY CategoryName
            ORDER BY TotalRevenue DESC
        ) AS RowNum
    FROM ProductRevenue
)
SELECT
    CategoryName,
    ProductName,
    TotalRevenue,
    RowNum
FROM RankedProducts
WHERE RowNum <= 3
ORDER BY CategoryName, RowNum;


38	Calculate running total of monthly revenue.
WITH MonthlyRevenue AS
(
    SELECT
        YEAR(O.OrderDate) AS SalesYear,
        MONTH(O.OrderDate) AS SalesMonth,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS MonthlyRevenue
    FROM Orders O
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY
        YEAR(O.OrderDate),
        MONTH(O.OrderDate)
)
SELECT
    SalesYear,
    SalesMonth,
    MonthlyRevenue,
    SUM(MonthlyRevenue) OVER (
        PARTITION BY SalesYear
        ORDER BY SalesMonth
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotal
FROM MonthlyRevenue
ORDER BY SalesYear, SalesMonth;


39	Calculate month-over-month revenue growth percentage.
WITH MonthlyRevenue AS
(
    SELECT
        YEAR(O.OrderDate) AS SalesYear,
        MONTH(O.OrderDate) AS SalesMonth,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS MonthlyRevenue
    FROM Orders O
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY
        YEAR(O.OrderDate),
        MONTH(O.OrderDate)
),
PreviousMonth AS
(
    SELECT *,
        LAG(MonthlyRevenue) OVER (
            ORDER BY SalesYear, SalesMonth
        ) AS PreviousRevenue
    FROM MonthlyRevenue
)
SELECT
    SalesYear,
    SalesMonth,
    MonthlyRevenue,
    PreviousRevenue,
    ROUND(
        (MonthlyRevenue - PreviousRevenue) * 100.0 /
        NULLIF(PreviousRevenue, 0),
        2
    ) AS GrowthPercentage
FROM PreviousMonth
ORDER BY SalesYear, SalesMonth;

'
40	Find each customer's first order date.

SELECT
    CustomerID,
    CustomerName,
    OrderID,
    OrderDate,
    MIN(OrderDate) OVER (
        PARTITION BY CustomerID
    ) AS FirstOrderDate
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
ORDER BY CustomerID, OrderDate;



41	Find each customer's latest order using window functions.'
WITH LatestOrders AS
(
    SELECT
        C.CustomerID,
        C.CustomerName,
        O.OrderID,
        O.OrderDate,
        ROW_NUMBER() OVER (
            PARTITION BY C.CustomerID
            ORDER BY O.OrderDate DESC, O.OrderID DESC
        ) AS RowNum
    FROM Customers C
    INNER JOIN Orders O
        ON C.CustomerID = O.CustomerID
)
SELECT
    CustomerID,
    CustomerName,
    OrderID,
    OrderDate
FROM LatestOrders
WHERE RowNum = 1;



42	Calculate cumulative sales by product.
WITH ProductSales AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        O.OrderDate,
        O.OrderID,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS SalesAmount
    FROM Products P
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    INNER JOIN Orders O
        ON OI.OrderID = O.OrderID
    GROUP BY
        P.ProductID,
        P.ProductName,
        O.OrderDate,
        O.OrderID
)
SELECT
    ProductName,
    OrderDate,
    SalesAmount,
    SUM(SalesAmount) OVER (
        PARTITION BY ProductID
        ORDER BY OrderDate, OrderID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS CumulativeSales
FROM ProductSales
ORDER BY ProductName, OrderDate, OrderID;



43	Divide customers into 4 spending groups using NTILE().
WITH CustomerSpending AS
(
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalSpending
    FROM Customers C
    INNER JOIN Orders O
        ON C.CustomerID = O.CustomerID
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY C.CustomerID, C.CustomerName
)
SELECT
    CustomerName,
    TotalSpending,
    NTILE(4) OVER (
        ORDER BY TotalSpending DESC
    ) AS SpendingGroup
FROM CustomerSpending
ORDER BY TotalSpending DESC;



44	Calculate the percentage contribution of each category to total revenue.
WITH CategoryRevenue AS
(
    SELECT
        C.CategoryName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalRevenue
    FROM Categories C
    INNER JOIN Products P
        ON C.CategoryID = P.CategoryID
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY C.CategoryName
)
SELECT
    CategoryName,
    TotalRevenue,
    ROUND(
        TotalRevenue * 100.0 /
        SUM(TotalRevenue) OVER (),
        2
    ) AS RevenuePercentage
FROM CategoryRevenue
ORDER BY RevenuePercentage DESC;




45	Find the highest-spending customer in every city.
WITH CustomerSpending AS
(
    SELECT
        C.City,
        C.CustomerID,
        C.CustomerName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalSpending
    FROM Customers C
    INNER JOIN Orders O
        ON C.CustomerID = O.CustomerID
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY
        C.City,
        C.CustomerID,
        C.CustomerName
),
RankedCustomers AS
(
    SELECT *,
        RANK() OVER (
            PARTITION BY City
            ORDER BY TotalSpending DESC
        ) AS SpendingRank
    FROM CustomerSpending
)
SELECT
    City,
    CustomerName,
    TotalSpending
FROM RankedCustomers
WHERE SpendingRank = 1
ORDER BY City;



'46	Compare each month's revenue with the previous month using LAG().


WITH MonthlyRevenue AS
(
    SELECT
        YEAR(O.OrderDate) AS SalesYear,
        MONTH(O.OrderDate) AS SalesMonth,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS MonthlyRevenue
    FROM Orders O
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY
        YEAR(O.OrderDate),
        MONTH(O.OrderDate)
)
SELECT
    SalesYear,
    SalesMonth,
    MonthlyRevenue,
    LAG(MonthlyRevenue) OVER (
        ORDER BY SalesYear, SalesMonth
    ) AS PreviousMonthRevenue,
    MonthlyRevenue -
    LAG(MonthlyRevenue) OVER (
        ORDER BY SalesYear, SalesMonth
    ) AS RevenueDifference
FROM MonthlyRevenue
ORDER BY SalesYear, SalesMonth;




'47	Calculate the difference between each product's revenue and its category's average revenue.'

WITH ProductRevenue AS
(
    SELECT
        C.CategoryName,
        P.ProductID,
        P.ProductName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalRevenue
    FROM Categories C
    INNER JOIN Products P
        ON C.CategoryID = P.CategoryID
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY
        C.CategoryName,
        P.ProductID,
        P.ProductName
)
SELECT
    CategoryName,
    ProductName,
    TotalRevenue,
    AVG(TotalRevenue) OVER (
        PARTITION BY CategoryName
    ) AS CategoryAverageRevenue,
    TotalRevenue -
    AVG(TotalRevenue) OVER (
        PARTITION BY CategoryName
    ) AS RevenueDifference
FROM ProductRevenue
ORDER BY CategoryName, TotalRevenue DESC;



48	Find repeat customers who ordered in at least two different months.
SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(DISTINCT
        YEAR(O.OrderDate) * 100 +
        MONTH(O.OrderDate)
    ) AS DifferentMonths
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName
HAVING COUNT(DISTINCT
    YEAR(O.OrderDate) * 100 +
    MONTH(O.OrderDate)
) >= 2;



49	Identify products whose sales are consistently declining.
WITH MonthlySales AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        DATEFROMPARTS(
            YEAR(O.OrderDate),
            MONTH(O.OrderDate),
            1
        ) AS SalesMonth,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS MonthlyRevenue
    FROM Products P
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    INNER JOIN Orders O
        ON OI.OrderID = O.OrderID
    GROUP BY
        P.ProductID,
        P.ProductName,
        YEAR(O.OrderDate),
        MONTH(O.OrderDate)
),
MonthList AS
(
    SELECT DISTINCT SalesMonth
    FROM MonthlySales
),
ProductMonthlySales AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        M.SalesMonth,
        ISNULL(MS.MonthlyRevenue, 0) AS MonthlyRevenue
    FROM Products P
    CROSS JOIN MonthList M
    LEFT JOIN MonthlySales MS
        ON P.ProductID = MS.ProductID
        AND M.SalesMonth = MS.SalesMonth
),
SalesComparison AS
(
    SELECT *,
        LAG(MonthlyRevenue) OVER (
            PARTITION BY ProductID
            ORDER BY SalesMonth
        ) AS PreviousRevenue
    FROM ProductMonthlySales
)
SELECT
    ProductID,
    ProductName
FROM SalesComparison
GROUP BY ProductID, ProductName
HAVING COUNT(PreviousRevenue) = (
        SELECT COUNT(*) - 1
        FROM MonthList
    )
    AND SUM(
        CASE
            WHEN MonthlyRevenue < PreviousRevenue
            THEN 1
            ELSE 0
        END
    ) = (
        SELECT COUNT(*) - 1
        FROM MonthList
    );



50	Find the top 10% of customers based on total spending.
WITH CustomerSpending AS
(
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalSpending
    FROM Customers C
    INNER JOIN Orders O
        ON C.CustomerID = O.CustomerID
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY
        C.CustomerID,
        C.CustomerName
),
CustomerRanking AS
(
    SELECT *,
        NTILE(10) OVER (
            ORDER BY TotalSpending DESC
        ) AS SpendingGroup
    FROM CustomerSpending
)
SELECT
    CustomerID,
    CustomerName,
    TotalSpending
FROM CustomerRanking
WHERE SpendingGroup = 1;



Level 5 – Real-World Business Analysis (Q51–Q65)



51	Calculate overall company revenue, total orders and average order value (AOV).
WITH OrderRevenue AS
(
    SELECT
        O.OrderID,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS OrderAmount
    FROM Orders O
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY O.OrderID
)
SELECT
    SUM(OrderAmount) AS TotalRevenue,
    COUNT(*) AS TotalOrders,
    AVG(OrderAmount) AS AverageOrderValue
FROM OrderRevenue;



52	Calculate gross profit for every product after discounts.
SELECT
    P.ProductName,
    SUM(
        OI.Quantity *
        (
            OI.UnitPrice *
            (1 - OI.Discount / 100.0)
            - P.CostPrice
        )
    ) AS GrossProfit
FROM Products P
INNER JOIN OrderItems OI
    ON P.ProductID = OI.ProductID
GROUP BY
    P.ProductID,
    P.ProductName
ORDER BY GrossProfit DESC;


53	Calculate the return rate by product.
WITH ProductSales AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        SUM(OI.Quantity) AS TotalSold
    FROM Products P
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY P.ProductID, P.ProductName
),
ProductReturns AS
(
    SELECT
        OI.ProductID,
        SUM(R.ReturnQuantity) AS TotalReturned
    FROM OrderItems OI
    INNER JOIN Returns R
        ON OI.OrderItemID = R.OrderItemID
    GROUP BY OI.ProductID
)
SELECT
    PS.ProductName,
    PS.TotalSold,
    ISNULL(PR.TotalReturned, 0) AS TotalReturned,
    ROUND(
        ISNULL(PR.TotalReturned, 0) * 100.0 /
        NULLIF(PS.TotalSold, 0),
        2
    ) AS ReturnRatePercentage
FROM ProductSales PS
LEFT JOIN ProductReturns PR
    ON PS.ProductID = PR.ProductID
ORDER BY ReturnRatePercentage DESC;




54	Identify products with the highest return quantities.
SELECT TOP 1 WITH TIES
    P.ProductName,
    SUM(R.ReturnQuantity) AS TotalReturned
FROM Returns R
INNER JOIN OrderItems OI
    ON R.OrderItemID = OI.OrderItemID
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
GROUP BY
    P.ProductID,
    P.ProductName
ORDER BY TotalReturned DESC;



55	Calculate the order cancellation rate.
SELECT
    COUNT(*) AS TotalOrders,
    SUM(
        CASE
            WHEN OrderStatus = 'Cancelled' THEN 1
            ELSE 0
        END
    ) AS CancelledOrders,
    ROUND(
        SUM(
            CASE
                WHEN OrderStatus = 'Cancelled' THEN 1.0
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS CancellationRatePercentage
FROM Orders;



56	Calculate average delivery time in days.
SELECT
    AVG(
        CAST(DATEDIFF(DAY, ShipDate, DeliveryDate) AS DECIMAL(10,2))
    ) AS AverageDeliveryDays
FROM Shipments
WHERE DeliveryStatus = 'Delivered'
  AND ShipDate IS NOT NULL
  AND DeliveryDate IS NOT NULL;



57	Identify late deliveries.
SELECT
    ShipmentID,
    OrderID,
    ShipDate,
    DeliveryDate,
    DATEDIFF(DAY, ShipDate, DeliveryDate) AS DeliveryDays
FROM Shipments
WHERE DeliveryStatus = 'Delivered'
  AND ShipDate IS NOT NULL
  AND DeliveryDate IS NOT NULL
  AND DATEDIFF(DAY, ShipDate, DeliveryDate) > 3
ORDER BY DeliveryDays DESC;



58	Find the most profitable product category.
SELECT TOP 1 WITH TIES
    C.CategoryName,
    SUM(
        OI.Quantity *
        (
            OI.UnitPrice *
            (1 - OI.Discount / 100.0)
            - P.CostPrice
        )
    ) AS TotalProfit
FROM Categories C
INNER JOIN Products P
    ON C.CategoryID = P.CategoryID
INNER JOIN OrderItems OI
    ON P.ProductID = OI.ProductID
GROUP BY C.CategoryID, C.CategoryName
ORDER BY TotalProfit DESC;



59	Identify customers who have not ordered in the last 90 days.
SELECT
    C.CustomerID,
    C.CustomerName,
    MAX(O.OrderDate) AS LastOrderDate
FROM Customers C
LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName
HAVING MAX(O.OrderDate) IS NULL
    OR MAX(O.OrderDate) < DATEADD(DAY, -90, CAST(GETDATE() AS DATE));



60	Calculate customer lifetime value (CLV) based on available transactions.
SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(DISTINCT O.OrderID) AS TotalOrders,
    SUM(
        OI.Quantity * OI.UnitPrice *
        (1 - OI.Discount / 100.0)
    ) AS CustomerLifetimeValue
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
GROUP BY
    C.CustomerID,
    C.CustomerName
ORDER BY CustomerLifetimeValue DESC;




61	Identify the most popular payment method.
SELECT TOP 1 WITH TIES
    PaymentMethod,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalPaymentAmount
FROM Payments
GROUP BY PaymentMethod
ORDER BY COUNT(*) DESC;

WHERE PaymentStatus = 'Successful'



62	Calculate net sales after returns.
WITH Sales AS
(
    SELECT
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS GrossSales
    FROM OrderItems OI
),
ReturnValue AS
(
    SELECT
        SUM(
            R.ReturnQuantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalReturnValue
    FROM Returns R
    INNER JOIN OrderItems OI
        ON R.OrderItemID = OI.OrderItemID
)
SELECT
    S.GrossSales,
    ISNULL(R.TotalReturnValue, 0) AS TotalReturnValue,
    S.GrossSales - ISNULL(R.TotalReturnValue, 0) AS NetSales
FROM Sales S
CROSS JOIN ReturnValue R;



63	Identify high-revenue products with low stock.
WITH ProductRevenue AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        P.StockQuantity,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalRevenue
    FROM Products P
    INNER JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY
        P.ProductID,
        P.ProductName,
        P.StockQuantity
)
SELECT
    ProductName,
    StockQuantity,
    TotalRevenue
FROM ProductRevenue
WHERE StockQuantity < 50
  AND TotalRevenue >
  (
      SELECT AVG(TotalRevenue)
      FROM ProductRevenue
  )
ORDER BY TotalRevenue DESC;





64	Find customers who have made purchases across multiple categories.
SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(DISTINCT P.CategoryID) AS TotalCategories
FROM Customers C
INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
GROUP BY
    C.CustomerID,
    C.CustomerName
HAVING COUNT(DISTINCT P.CategoryID) > 1
ORDER BY TotalCategories DESC;



65	Create a monthly business performance report combining sales, profit, returns and orders.
WITH MonthlySales AS
(
    SELECT
        YEAR(O.OrderDate) AS SalesYear,
        MONTH(O.OrderDate) AS SalesMonth,

        COUNT(DISTINCT O.OrderID) AS TotalOrders,

        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS GrossSales,

        SUM(
            OI.Quantity *
            (
                OI.UnitPrice *
                (1 - OI.Discount / 100.0)
                - P.CostPrice
            )
        ) AS GrossProfit

    FROM Orders O
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    INNER JOIN Products P
        ON OI.ProductID = P.ProductID

    GROUP BY
        YEAR(O.OrderDate),
        MONTH(O.OrderDate)
),
MonthlyReturns AS
(
    SELECT
        YEAR(R.ReturnDate) AS SalesYear,
        MONTH(R.ReturnDate) AS SalesMonth,

        SUM(R.ReturnQuantity) AS ReturnedQuantity,

        SUM(
            R.ReturnQuantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS ReturnValue

    FROM Returns R
    INNER JOIN OrderItems OI
        ON R.OrderItemID = OI.OrderItemID

    GROUP BY
        YEAR(R.ReturnDate),
        MONTH(R.ReturnDate)
)
SELECT
    S.SalesYear,
    S.SalesMonth,
    S.TotalOrders,
    S.GrossSales,
    S.GrossProfit,

    ISNULL(R.ReturnedQuantity, 0) AS ReturnedQuantity,

    ISNULL(R.ReturnValue, 0) AS ReturnValue,

    S.GrossSales - ISNULL(R.ReturnValue, 0) AS NetSales

FROM MonthlySales S

LEFT JOIN MonthlyReturns R
    ON S.SalesYear = R.SalesYear
    AND S.SalesMonth = R.SalesMonth

ORDER BY
    S.SalesYear,
    S.SalesMonth;





Level 6 – Database Development and Optimization (Q66–Q75)



66	Create a view for overall sales performance.
CREATE VIEW vw_SalesPerformance
AS
SELECT
    O.OrderID,
    O.OrderDate,
    O.OrderStatus,
    C.CustomerName,
    C.City,
    P.ProductName,
    CAT.CategoryName,
    OI.Quantity,
    OI.UnitPrice,
    OI.Discount,

    OI.Quantity * OI.UnitPrice *
    (1 - OI.Discount / 100.0) AS SalesAmount,

    OI.Quantity *
    (
        OI.UnitPrice *
        (1 - OI.Discount / 100.0)
        - P.CostPrice
    ) AS GrossProfit

FROM Orders O
INNER JOIN Customers C
    ON O.CustomerID = C.CustomerID
INNER JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
INNER JOIN Products P
    ON OI.ProductID = P.ProductID
INNER JOIN Categories CAT
    ON P.CategoryID = CAT.CategoryID;
GO

SELECT * FROM vw_SalesPerformance;
SELECT *
FROM vw_SalesPerformance
WHERE OrderStatus = 'Delivered';


67	Create a stored procedure to retrieve sales by date range.
CREATE PROCEDURE sp_GetSalesByDateRange
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        O.OrderID,
        O.OrderDate,
        C.CustomerName,
        SUM(
            OI.Quantity * OI.UnitPrice *
            (1 - OI.Discount / 100.0)
        ) AS TotalSales
    FROM Orders O
    INNER JOIN Customers C
        ON O.CustomerID = C.CustomerID
    INNER JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    WHERE O.OrderDate >= @StartDate
      AND O.OrderDate < DATEADD(DAY, 1, @EndDate)
    GROUP BY
        O.OrderID,
        O.OrderDate,
        C.CustomerName
    ORDER BY O.OrderDate;
END;
GO

EXEC sp_GetSalesByDateRange
    @StartDate = '2025-01-01',
    @EndDate = '2025-03-31';




68	Create a function to calculate net order value.
CREATE FUNCTION fn_NetOrderValue
(
    @OrderID INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @NetValue DECIMAL(18,2);

    SELECT
        @NetValue = SUM(
            Quantity * UnitPrice *
            (1 - Discount / 100.0)
        )
    FROM OrderItems
    WHERE OrderID = @OrderID;

    RETURN ISNULL(@NetValue, 0);
END;
GO

SELECT
    OrderID,
    dbo.fn_NetOrderValue(OrderID) AS NetOrderValue
FROM Orders;


69	Create an index to improve order-date filtering.
CREATE NONCLUSTERED INDEX IX_Orders_OrderDate
ON Orders(OrderDate);
GO

SELECT
    OrderID,
    CustomerID,
    OrderDate,
    OrderStatus
FROM Orders
WHERE OrderDate BETWEEN '2025-01-01' AND '2025-03-31';

70	Create a trigger to maintain an audit log when order status changes.
CREATE TABLE OrderStatusAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    OldStatus VARCHAR(20),
    NewStatus VARCHAR(20),
    ChangedAt DATETIME2 DEFAULT SYSDATETIME()
);
GO

CREATE TRIGGER trg_OrderStatusAudit
ON Orders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO OrderStatusAudit
    (
        OrderID,
        OldStatus,
        NewStatus
    )
    SELECT
        I.OrderID,
        D.OrderStatus,
        I.OrderStatus
    FROM inserted I
    INNER JOIN deleted D
        ON I.OrderID = D.OrderID
    WHERE
        I.OrderStatus <> D.OrderStatus;
END;
GO

UPDATE Orders
SET OrderStatus = 'Pending'
WHERE OrderID = 1;

SELECT *
FROM OrderStatusAudit;



71	Use transactions to process an order and payment safely.
DECLARE
    @CustomerID INT = 1,
    @ProductID INT = 3,
    @Quantity INT = 1,
    @Discount DECIMAL(5,2) = 0,
    @PaymentMethod VARCHAR(30) = 'UPI',
    @OrderID INT,
    @UnitPrice DECIMAL(10,2),
    @Amount DECIMAL(12,2);

BEGIN TRY
    BEGIN TRANSACTION;

    -- Check customer
    IF NOT EXISTS
    (
        SELECT 1
        FROM Customers
        WHERE CustomerID = @CustomerID
    )
        THROW 50001, 'Customer does not exist.', 1;

    -- Get product price
    SELECT @UnitPrice = SellingPrice
    FROM Products
    WHERE ProductID = @ProductID;

    IF @UnitPrice IS NULL
        THROW 50002, 'Product does not exist.', 1;

    -- Reduce stock only if sufficient stock exists
    UPDATE Products
    SET StockQuantity = StockQuantity - @Quantity
    WHERE ProductID = @ProductID
      AND StockQuantity >= @Quantity;

    IF @@ROWCOUNT = 0
        THROW 50003, 'Insufficient product stock.', 1;

    -- Calculate payment amount
    SET @Amount =
        @Quantity * @UnitPrice *
        (1 - @Discount / 100.0);

    -- Create order
    INSERT INTO Orders
    (
        CustomerID,
        OrderDate,
        OrderStatus
    )
    VALUES
    (
        @CustomerID,
        CAST(GETDATE() AS DATE),
        'Pending'
    );

    SET @OrderID = SCOPE_IDENTITY();

    -- Insert order item
    INSERT INTO OrderItems
    (
        OrderID,
        ProductID,
        Quantity,
        UnitPrice,
        Discount
    )
    VALUES
    (
        @OrderID,
        @ProductID,
        @Quantity,
        @UnitPrice,
        @Discount
    );

    -- Insert payment
    INSERT INTO Payments
    (
        OrderID,
        PaymentDate,
        PaymentMethod,
        Amount,
        PaymentStatus
    )
    VALUES
    (
        @OrderID,
        CAST(GETDATE() AS DATE),
        @PaymentMethod,
        @Amount,
        'Successful'
    );

    COMMIT TRANSACTION;

    SELECT
        @OrderID AS NewOrderID,
        @Amount AS PaymentAmount,
        'Order processed successfully' AS Message;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;



72	Implement error handling using TRY...CATCH.
BEGIN TRY

    BEGIN TRANSACTION;

    INSERT INTO Customers
    (
        CustomerName,
        Email,
        Gender,
        City,
        State,
        RegistrationDate
    )
    VALUES
    (
        'Test Customer',
        'testcustomer@example.com',
        'Male',
        'Delhi',
        'Delhi',
        GETDATE()
    );

    COMMIT TRANSACTION;

    PRINT 'Customer inserted successfully';

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_LINE() AS ErrorLine;

END CATCH;



73	Identify duplicate customer records using SQL.
SELECT
    Email,
    COUNT(*) AS DuplicateCount
FROM Customers
GROUP BY Email
HAVING COUNT(*) > 1;

SELECT
    CustomerName,
    COUNT(*) AS DuplicateCount
FROM Customers
GROUP BY CustomerName
HAVING COUNT(*) > 1;

74	Analyse a slow query and improve its execution plan.
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT
    OrderID,
    CustomerID,
    OrderDate
FROM Orders
WHERE YEAR(OrderDate) = 2025
  AND MONTH(OrderDate) = 1;

  CREATE NONCLUSTERED INDEX IX_Orders_OrderDate
ON Orders(OrderDate);

75	Create a dynamic SQL report based on category selection.
CREATE PROCEDURE sp_CategorySalesReport
    @CategoryName VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX);

    SET @SQL = N'
        SELECT
            C.CategoryName,
            P.ProductName,
            SUM(OI.Quantity) AS TotalQuantitySold,

            SUM(
                OI.Quantity * OI.UnitPrice *
                (1 - OI.Discount / 100.0)
            ) AS TotalRevenue

        FROM Categories C

        INNER JOIN Products P
            ON C.CategoryID = P.CategoryID

        INNER JOIN OrderItems OI
            ON P.ProductID = OI.ProductID

        WHERE C.CategoryName = @Category

        GROUP BY
            C.CategoryName,
            P.ProductName

        ORDER BY TotalRevenue DESC;
    ';

    EXEC sp_executesql
        @SQL,
        N'@Category VARCHAR(100)',
        @Category = @CategoryName;
END;
GO

EXEC sp_CategorySalesReport
    @CategoryName = 'Electronics';

EXEC sp_CategorySalesReport
    @CategoryName = 'Clothing';

EXEC sp_CategorySalesReport
    @CategoryName = 'Beauty';