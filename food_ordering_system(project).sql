-- Create the database
CREATE DATABASE OnlineFoodOrderingSystem;
USE OnlineFoodOrderingSystem;

-- Create the Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(255),
    LastName VARCHAR(255),
    Email VARCHAR(255),
    Phone VARCHAR(255),
    RegistrationDate DATE
);
-- inserting records
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Phone, RegistrationDate) VALUES
(1, 'Amit', 'Sharma', 'amit.sharma@example.com', '9876543210', '2023-01-10'),
(2, 'Sneha', 'Patil', 'sneha.patil@example.com', '9876543211', '2023-02-15'),
(3, 'Rohit', 'Verma', 'rohit.verma@example.com', '9876543212', '2023-03-20'),
(4, 'Priya', 'Nair', 'priya.nair@example.com', '9876543213', '2023-04-12'),
(5, 'Kunal', 'Joshi', 'kunal.joshi@example.com', '9876543214', '2023-05-18'),
(6, 'Neha', 'Kulkarni', 'neha.k@example.com', '9876543215', '2023-06-22'),
(7, 'Sarthak', 'Mane', 'sarthak.mane@example.com', '9876543216', '2023-07-30'),
(8, 'Pooja', 'Desai', 'pooja.desai@example.com', '9876543217', '2023-08-25'),
(9, 'Vikas', 'Shetty', 'vikas.shetty@example.com', '9876543218', '2023-09-14'),
(10, 'Ananya', 'Rao', 'ananya.rao@example.com', '9876543219', '2023-10-01'),
(11, 'Amit', 'Sharma', 'amit.sharma@example.com', '9876543210', '2023-01-10'),
(12, 'Sneha', 'Patil', 'sneha.patil@example.com', '9876543211', '2023-02-15'),
(13, 'Rohit', 'Verma', 'rohit.verma@example.com', '9876543212', '2023-03-20'),
(14, 'Priya', 'Nair', 'priya.nair@example.com', '9876543213', '2023-04-12'),
(15, 'Kunal', 'Joshi', 'kunal.joshi@example.com', '9876543214', '2023-05-18'),
(16, 'Amit', 'Sharma', 'amit@example.com', '9000010001', '2024-01-10'),
(17, 'Sneha', 'Patil', 'sneha@example.com', '9000010002', '2024-02-12'),
(18, 'Rohit', 'Verma', 'rohit@example.com', '9000010003', '2024-03-05'),
(19, 'Priya', 'Nair', 'priya@example.com', '9000010004', '2024-04-18'),
(20, 'Kunal', 'Joshi', 'kunal@example.com', '9000010005', '2024-05-22');


select * from Customers; -- to show inserted records

-- Create the Restaurants table
CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(255),
    Address VARCHAR(255),
    CuisineType VARCHAR(255)
);
-- inserting records
INSERT INTO Restaurants (RestaurantID, RestaurantName, Address, CuisineType) VALUES
(1, 'Spice Hub', 'Mumbai', 'Indian'),
(2, 'Pasta Palace', 'Pune', 'Italian'),
(3, 'Dragon Bowl', 'Bangalore', 'Chinese'),
(4, 'Burger Town', 'Delhi', 'Fast Food'),
(5, 'Tandoori Nights', 'Hyderabad', 'North Indian'),
(6, 'Sushi World', 'Chennai', 'Japanese'),
(7, 'Healthy Bites', 'Mumbai', 'Healthy'),
(8, 'BBQ Nation', 'Kolkata', 'Barbecue'),
(9, 'Ocean Dine', 'Goa', 'Seafood'),
(10, 'Veg Delight', 'Ahmedabad', 'Vegetarian'),
(11, 'Spice Hub', 'Mumbai', 'Indian'),
(12, 'Pasta Palace', 'Pune', 'Italian'),
(13, 'Dragon Bowl', 'Bangalore', 'Chinese'),
(14, 'Burger Town', 'Delhi', 'Fast Food'),
(15, 'Tandoori Nights', 'Hyderabad', 'North Indian'),
(16, 'Spice Hub', 'Mumbai', 'Indian'),
(17, 'Pasta Palace', 'Pune', 'Italian'),
(18, 'Dragon Bowl', 'Bangalore', 'Chinese'),
(19, 'Burger Town', 'Delhi', 'Fast Food'),
(20, 'Tandoori Nights', 'Hyderabad', 'North Indian'),
(21, 'Spice Corner', 'Mumbai', 'Indian'),
(22, 'Urban Noodles', 'Delhi', 'Chinese'),
(23, 'Grill House', 'Pune', 'BBQ'),
(24, 'Quick Bites', 'Bangalore', 'Fast Food'),
(25, 'Food Plaza', 'Chennai', 'Multi-Cuisine');

select * from Restaurants;

-- Create the MenuItems table
CREATE TABLE MenuItems (
    MenuItemID INT PRIMARY KEY,
    RestaurantID INT,
    ItemName VARCHAR(255),
    Price DECIMAL(10, 2),
     Description TEXT,     -- used to store summary of the menu item
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);
-- used for problem statement in Q.6(1)
ALTER TABLE MenuItems 
ADD COLUMN IsVegetarian TINYINT(1) NOT NULL DEFAULT 1;-- getting error
ALTER TABLE MenuItems 
MODIFY COLUMN IsVegetarian TINYINT NOT NULL DEFAULT 1;


-- inserting records
INSERT INTO MenuItems (MenuItemID, RestaurantID, ItemName, Price, Description) VALUES
(1, 1, 'Chicken Biryani', 250.00, 'Aromatic rice with chicken'),
(2, 2, 'Creamy Alfredo Pasta', 300.00, 'Classic white sauce pasta'),
(3, 3, 'Veg Noodles', 180.00, 'Stir fried noodles with vegetables'),
(4, 4, 'Cheese Burger', 150.00, 'Juicy burger with cheese'),
(5, 5, 'Paneer Tikka', 220.00, 'Grilled cottage cheese'),
(6, 6, 'Sushi Roll', 450.00, 'Fresh sushi platter'),
(7, 7, 'Green Salad', 120.00, 'Healthy mixed salad'),
(8, 8, 'BBQ Chicken', 350.00, 'Barbequed spicy chicken'),
(9, 9, 'Fish Fry', 300.00, 'Crispy fried fish'),
(10, 10, 'Veg Thali', 200.00, 'Full Indian veg meal'),
(11, 11, 'Chicken Biryani', 250.00, 'Aromatic spiced rice'),
(12, 12, 'Alfredo Pasta', 300.00, 'Creamy pasta'),
(13, 13, 'Veg Noodles', 180.00, 'Stir-fried noodles'),
(14, 14, 'Cheese Burger', 150.00, 'Grilled burger'),
(15, 15, 'Paneer Tikka', 220.00, 'Grilled paneer'),
(16, 16, 'Chicken Biryani', 250.00, 'Spicy rice and chicken'),
(17, 17, 'Alfredo Pasta', 320.00, 'Creamy pasta'),
(18, 18, 'Veg Noodles', 180.00, 'Stir fried noodles'),
(19, 19, 'Cheese Burger', 150.00, 'Cheesy burger'),
(20, 20, 'Paneer Tikka', 220.00, 'Grilled paneer tikka'),
(21, 1, 'Paneer Tikka', 200.00, 'Grilled cottage cheese', 1),      
(22, 1, 'Chicken Biryani', 250.00, 'Spicy rice with chicken', 0), 
(23, 1, 'Veg Fried Rice', 180.00, 'Stir fried rice with veggies', 1); 
select * from MenuItems;

-- Create the Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);
-- inserting records
INSERT INTO Orders (OrderID, CustomerID, RestaurantID, OrderDate, TotalAmount) VALUES
(1, 1, 1, '2023-11-10', 250.00),
(2, 2, 2, '2023-11-11', 300.00),
(3, 3, 3, '2023-11-15', 180.00),
(4, 4, 4, '2023-11-18', 150.00),
(5, 5, 5, '2023-11-20', 220.00),
(6, 6, 6, '2023-11-21', 450.00),
(7, 7, 7, '2023-11-22', 120.00),
(8, 8, 8, '2023-11-23', 350.00),
(9, 9, 9, '2023-11-25', 300.00),
(10, 10, 10, '2023-11-26', 200.00),
(11, 11, 11, '2023-11-10', 250.00),
(12,12, 12, '2023-11-11', 300.00),
(13, 13, 13, '2023-11-15', 180.00),
(14, 14, 14, '2023-11-18', 150.00),
(15, 15, 15, '2023-11-20', 220.00),
(16, 16, 16, '2024-12-01', 250.00),
(17, 17, 17, '2024-12-15', 320.00),
(18, 18, 18, '2025-01-10', 180.00),
(19, 19, 19, '2025-02-05', 150.00),
(20, 20, 20, '2025-02-18', 220.00),
(21, 1, 1, '2025-07-05', 450.00),
(22, 2, 3, '2025-07-18', 320.00),
(23, 4, 5, '2025-08-03', 280.00),
(24, 3, 2, '2025-09-10', 150.00),
(25, 5, 4, '2025-09-28', 500.00);

select * from Orders;


-- Create the OrderDetails table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    MenuItemID INT,
    Quantity INT,
    ItemPrice DECIMAL(10, 2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID)
);
-- inserting records
INSERT INTO OrderDetails (OrderDetailID, OrderID, MenuItemID, Quantity, ItemPrice) VALUES
(1, 1, 1, 1, 250.00),
(2, 2, 2, 1, 300.00),
(3, 3, 3, 1, 180.00),
(4, 4, 4, 1, 150.00),
(5, 5, 5, 1, 220.00),
(6, 6, 6, 1, 450.00),
(7, 7, 7, 1, 120.00),
(8, 8, 8, 1, 350.00),
(9, 9, 9, 1, 300.00),
(10, 10, 10, 1, 200.00),
(11, 11, 11, 1, 250.00),
(12, 12, 12, 1, 300.00),
(13, 13, 13, 1, 180.00),
(14, 14, 14, 1, 150.00),
(15, 15, 15, 1, 220.00),
(16, 16, 16, 1, 250.00),
(17, 17, 17, 1, 320.00),
(18, 18, 18, 1, 180.00),
(19, 19, 19, 1, 150.00),
(20, 20, 20, 1, 220.00);

select * from OrderDetails;

SELECT COUNT(OrderID) FROM Orders; -- to cheak count of records

-- Create the Reviews table
CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY,
    RestaurantID INT,
    CustomerID INT,
    ReviewDate DATE,
    Rating DECIMAL(3, 2),
    Comments TEXT, -- used to store a customer's textual feedback
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
-- inserting records
INSERT INTO Reviews (ReviewID, RestaurantID, CustomerID, ReviewDate, Rating, Comments) VALUES
(1, 1, 1, '2023-11-12', 4.5, 'Great taste and fast delivery'),
(2, 2, 2, '2023-11-13', 4.0, 'Loved the pasta'),
(3, 3, 3, '2023-11-16', 3.8, 'Good but a bit spicy'),
(4, 4, 4, '2023-11-18', 4.2, 'Burger was tasty'),
(5, 5, 5, '2023-11-21', 4.7, 'Excellent paneer tikka'),
(6, 6, 6, '2023-11-22', 4.9, 'Fresh and delicious sushi'),
(7, 7, 7, '2023-11-23', 4.1, 'Healthy and fresh'),
(8, 8, 8, '2023-11-24', 3.5, 'BBQ chicken was average'),
(9, 9, 9, '2023-11-26', 4.3, 'Good seafood'),
(10, 10, 10, '2023-11-27', 4.8, 'Best veg thali!'),
(11, 11, 11, '2023-11-12', 4.8, 'Excellent biryani'),
(12, 12, 12, '2023-11-13', 4.5, 'Amazing pasta'),
(13, 13, 13, '2023-11-16', 4.0, 'Good noodles'),
(14, 14, 14, '2023-11-18', 3.5, 'Burger was average'),
(15, 15, 15, '2023-11-21', 4.7, 'Paneer tikka was superb'),
(16, 16, 16, '2024-12-02', 4.5, 'Great food'),
(17, 17, 17, '2024-12-16', 4.2, 'Very tasty'),
(18, 18, 18, '2025-01-11', 3.8, 'Good'),
(19, 19, 19, '2025-02-06', 3.5, 'Satisfactory'),
(20, 20, 20, '2025-02-19', 4.8, 'Excellent'),
(21, 21, 1, '2025-01-01', 2.0, 'Cold food'),
(22, 21, 2, '2025-01-03', 2.5, 'Not great'),
(23, 21, 3, '2025-01-04', 1.8, 'Too salty'),
(24, 21, 4, '2025-01-07', 2.2, 'Average'),
(25, 22, 1, '2025-01-05', 2.5, 'Could be better'),
(26, 22, 2, '2025-01-06', 1.9, 'Not fresh'),
(27, 22, 3, '2025-01-08', 2.0, 'Mediocre'),
(28, 23, 4, '2025-01-09', 1.5, 'Burnt food'),
(29, 23, 5, '2025-01-10', 2.4, 'Dry and tasteless'),
(30, 24, 1, '2025-01-09', 2.8, 'Too oily'),
(31, 24, 2, '2025-01-11', 2.5, 'Not crispy'),
(32, 25, 3, '2025-01-12', 1.9, 'Very poor quality'),
(401, 1, 1, '2025-01-20', 2.5, 'Food arrived late and was not fresh'),
(402, 2, 2, '2025-01-22', 3.0, 'Delivery was delayed due to traffic'),
(33, 3, 1, '2025-01-25', 1.8, 'Staff was very rude and unhelpful'),
(34, 4, 2, '2025-01-27', 2.0, 'Service was slow and the staff acted unprofessional');
select * from reviews;

-- ------------------Problems---------------------------------
-- Problem statements :
-- *Customer Behavior & Engagement
-- 1. Identify customers who have placed the highest number of orders. What does this
-- indicate about their loyalty or engagement?
-- > identify the top 5 customers with the most orders.
SELECT
 C.CustomerID,
 C.FirstName,
 C.LastName,
 COUNT(O.OrderID) AS NumberOfOrders
 FROM Customers C
 JOIN Orders O ON C.CustomerID = O.CustomerID
 GROUP BY C.CustomerID,
          C.FirstName,
		  C.LastName
 ORDER BY NumberOfOrders DESC
 LIMIT 5;
 
-- 2. Find customers who haven’t placed any orders in the last 3 months. How can the
-- platform re-engage them?
-- > identify customers whose last order was more than 3 months ago (or who have never ordered). 

SELECT 
    C.CustomerID, 
    C.FirstName, 
    C.LastName,
    MAX(O.OrderDate) AS LastOrderDate
FROM 
    Customers C
LEFT JOIN 
    Orders O ON C.CustomerID = O.CustomerID
GROUP BY 
    C.CustomerID, C.FirstName, C.LastName
HAVING 
    MAX(O.OrderDate) IS NULL OR MAX(O.OrderDate) < DATE_SUB(CURDATE(), INTERVAL 3 MONTH);

-- 3. Determine the average order value per customer. What does this reveal about spending
-- habits?
-- > calculate the average amount spent per order for each customer.
 SELECT 
    C.CustomerID, 
    C.FirstName, 
    C.LastName, 
    AVG(O.TotalAmount) AS AverageOrderValue
FROM 
    Customers C
 left join 
    Orders O ON C.CustomerID = O.CustomerID
GROUP BY 
    C.CustomerID, C.FirstName, C.LastName
ORDER BY 
    AverageOrderValue DESC;
-- -------------------------------------------------------------------------------------------------------------------------
-- * Restaurant Performance Analysis *
-- 1. Identify the top 5 restaurants with the highest average ratings. What factors might contribute to their success?
-- > This query identifies the top 5 restaurants based on their average rating across all customer reviews.
SELECT 
    R.RestaurantName, 
    AVG(Rev.Rating) AS AverageRating,
    COUNT(Rev.ReviewID) AS TotalReviews
FROM 
    Restaurants R
JOIN 
    Reviews Rev ON R.RestaurantID = Rev.RestaurantID
GROUP BY 
    R.RestaurantID, R.RestaurantName
ORDER BY 
    AverageRating DESC, TotalReviews DESC
LIMIT 5;

-- 2. Find restaurants with the lowest number of orders despite being active. What could be causing low performance?
-- > identify the 5 active restaurants that have received the fewest orders.
SELECT 
    R.RestaurantName, 
    COUNT(O.OrderID) AS TotalOrders
FROM 
    Restaurants R
LEFT JOIN 
    Orders O ON R.RestaurantID = O.RestaurantID
GROUP BY 
    R.RestaurantID, R.RestaurantName
ORDER BY 
    TotalOrders ASC
LIMIT 5;

-- 3. Determine which cuisine types receive the most and least orders. How can marketing focus be adjusted accordingly?
-- > have to count the total orders for each cuisine type.
SELECT 
    R.CuisineType, 
    COUNT(O.OrderID) AS TotalOrders
FROM 
    Restaurants R
JOIN 
    Orders O ON R.RestaurantID = O.RestaurantID
GROUP BY 
    R.CuisineType
ORDER BY 
    TotalOrders DESC;
-- -------------------------------------------------------------------------------------------------
-- * Revenue & Business Metrics *
-- 1. Calculate the total revenue generated in the last quarter. How does it compare to the previous one?
-- > calculate the total revenue for the last two quarters.
-- Last Quarter's Revenue ( Q3 2025: July 1 - Sept 30)
SELECT 
    SUM(TotalAmount) AS LastQuarterRevenue
FROM 
    Orders
WHERE 
    OrderDate >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH) 
    AND OrderDate < CURDATE();
 -- Previous Quarter's Revenue ( Q2 2025: April 1 - June 30)
SELECT 
    SUM(TotalAmount) AS PreviousQuarterRevenue
FROM 
    Orders
WHERE 
    OrderDate >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) 
    AND OrderDate < DATE_SUB(CURDATE(), INTERVAL 3 MONTH);
    
-- 2. Identify the top 3 most ordered menu items across all restaurants. Should these items be promoted further?
-- > have to find the menu items that have been ordered the most frequently by quantity.
SELECT 
    MI.ItemName, 
    SUM(OD.Quantity) AS TotalQuantityOrdered
FROM 
    OrderDetails OD
JOIN 
    MenuItems MI ON OD.MenuItemID = MI.MenuItemID
GROUP BY 
    MI.MenuItemID, MI.ItemName
ORDER BY 
    TotalQuantityOrdered DESC
LIMIT 3;


-- 3. Analyze the revenue contribution of each restaurant. Which ones are the most profitable?
-- > have to calculate the total revenue generated through each restaurant on the platform.
SELECT 
    R.RestaurantName, 
    SUM(O.TotalAmount) AS TotalRevenueGenerated
FROM 
    Restaurants R
JOIN 
    Orders O ON R.RestaurantID = O.RestaurantID
GROUP BY 
    R.RestaurantID, R.RestaurantName
ORDER BY 
    TotalRevenueGenerated DESC;
 -- --------------------------------------------------------------------------------------   
-- * Operational Efficiency *
-- 1. Determine the average number of items per order. How can order processing be optimized?
-- have to calculate the average quantity of menu items per order by finding the total quantity ordered for each order, and then averaging those totals across all orders.
SELECT AVG(ItemsPerOrder) AS AverageItemsPerOrder
FROM (
    SELECT OrderID, SUM(Quantity) AS ItemsPerOrder
    FROM OrderDetails
    GROUP BY OrderID
) AS ItemsPerOrderSubquery;

-- 2. Identify orders where the total amount was less than a certain threshold (e.g., ₹200).
-- Should minimum order charges be introduced?
-- we have to select all order details for orders where the final TotalAmount record in the Orders table is less than ₹200.00.
SELECT
    o.OrderID,
    o.TotalAmount,
    o.OrderDate,
    c.FirstName,
    c.LastName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE o.TotalAmount < 200.00;

-- 3. Find restaurants that receive the most reviews but have average ratings below 3.0. What corrective actions could be taken?
-- we have to identify restaurants with an average rating below 3.0, sorted by the total count of reviews they received. 

SELECT
    r.RestaurantName,
    COUNT(rev.ReviewID) AS ReviewCount,
    AVG(rev.Rating) AS AverageRating
FROM Restaurants r
JOIN Reviews rev ON r.RestaurantID = rev.RestaurantID
GROUP BY r.RestaurantID, r.RestaurantName
HAVING AVG(rev.Rating) < 3.0
ORDER BY ReviewCount DESC;
-- ---------------------------------------------------------------------------------------------------------
-- * Customer Satisfaction & Feedback *
-- 1. Analyze the distribution of customer ratings. How many reviews are 4 stars or above?
-- Query 1a: Full Distribution of Ratings
SELECT
    Rating,
    COUNT(ReviewID) AS NumberOfReviews
FROM Reviews
GROUP BY Rating
ORDER BY Rating DESC;

-- Query 1b: Count of reviews that are 4 stars or above (>= 4.0)
SELECT
    COUNT(ReviewID) AS Reviews_4StarsOrAbove
FROM Reviews
WHERE Rating >= 4.0;

-- 2. Identify customers who frequently leave low ratings. Could this indicate dissatisfaction or unrealistic expectations?
--  identify customers who have left more than a specified number of reviews
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    AVG(r.Rating) AS AverageRatingGiven,
    COUNT(r.ReviewID) AS TotalReviewsGiven
FROM Customers c
JOIN Reviews r ON c.CustomerID = r.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
-- Filter for customers who have left multiple reviews (e.g., > 3) 
-- AND have a consistently low average rating (e.g., < 2.5)
HAVING COUNT(r.ReviewID) > 3 AND AVG(r.Rating) < 2.5
ORDER BY AverageRatingGiven ASC, TotalReviewsGiven DESC;

-- 3. Find patterns in review comments to detect recurring issues (e.g., “cold food,” “late
-- delivery”).
-- Count mentions of "cold food"
SELECT COUNT(ReviewID) AS Count_ColdFoodIssues
FROM Reviews
WHERE Comments LIKE '%cold%' AND Comments LIKE '%food%';

-- Count mentions of "late delivery" or "delayed"
 select COUNT(ReviewID) AS Count_LateDeliveryIssues
FROM Reviews
WHERE Comments LIKE '%late%' OR Comments LIKE '%delayed%';

-- Count mentions of "rude" staff
SELECT COUNT(ReviewID) AS Count_RudeStaffIssues
FROM Reviews
WHERE Comments LIKE '%rude%' OR Comments LIKE '%unprofessional%';

-- -----------------------------------------------------------------------------------------------------------
-- * Comparative & Predictive Analysis *
-- 1. Compare total revenue from vegetarian vs non-vegetarian menu items. Should the company invest more in one category?
-- To solve this we need IsVegetarian column
--  (as a boolean/integer where 1 = Veg, 0 = Non-Veg) in the MenuItems table.

SELECT
    CASE
        WHEN mi.IsVegetarian = 1 THEN 'Vegetarian'
        ELSE 'Non-Vegetarian'
    END AS Category,
    SUM(od.Quantity * od.ItemPrice) AS TotalRevenue
FROM OrderDetails od
JOIN MenuItems mi ON od.MenuItemID = mi.MenuItemID
GROUP BY Category;

-- 2. Predict which customers are likely to become inactive based on order frequency and last order date.
-- identify customers who haven't placed an order in a specific period 
-- (e.g., the last 90 days) and (e.g., fewer than 3orders total). 
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    MAX(o.OrderDate) AS LastOrderDate,
    COUNT(o.OrderID) AS TotalOrders
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING 
(
MAX(o.OrderDate) < date_sub(CURDATE(), interval 90 DAY)
 OR MAX(o.OrderDate) IS NULL
) -- Customers inactive for the last 90 days
   AND COUNT(o.OrderID) < 3; --  Filter for low frequency
   
-- 3. Analyze order trends between weekends and weekdays. Should dynamic pricing or promotions be introduced on low-order days?
--  categorize each order date as either 'Weekend' (Saturday/Sunday) or 'Weekday' 
-- and sums up the total orders and revenue for each category.
SELECT
    CASE
        WHEN WEEKDAY(OrderDate) IN (5, 6) THEN 'Weekend'
        ELSE 'Weekday'
    END AS DayType,
    COUNT(OrderID) AS TotalOrders,
    SUM(TotalAmount) AS TotalRevenue,
    AVG(TotalAmount) AS AverageOrderValue
FROM Orders
GROUP BY DayType;



