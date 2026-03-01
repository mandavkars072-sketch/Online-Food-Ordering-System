Project Overview :

The Online Food Ordering System is a relational database project built using MySQL to simulate real-world food delivery platform operations.

This project not only focuses on database creation but also performs advanced business analysis using SQL queries such as customer behavior tracking, restaurant performance evaluation, revenue analysis, and customer satisfaction insights.

Technologies Used :
MySQL
Relational Database Design
SQL (DDL & DML)
Aggregate Functions
Joins & Subqueries
Date Functions
CASE Statements
Pattern Matching

# Database Schema :
The system consists of the following tables:

1️⃣ Customers
Stores customer details and registration information.
CustomerID (Primary Key)
FirstName
LastName
Email
Phone
RegistrationDate

2️⃣ Restaurants
Stores restaurant information and cuisine types.
RestaurantID (Primary Key)
RestaurantName
Address
CuisineType

3️⃣ MenuItems
Stores menu details for each restaurant.
MenuItemID (Primary Key)
RestaurantID (Foreign Key)
ItemName
Price
Description
IsVegetarian (1 = Vegetarian, 0 = Non-Vegetarian)

4️⃣ Orders
Stores order transactions.
OrderID (Primary Key)
CustomerID (Foreign Key)
RestaurantID (Foreign Key)
OrderDate
TotalAmount

5️⃣ OrderDetails
Stores item-level details for each order.
OrderDetailID (Primary Key)
OrderID (Foreign Key)
MenuItemID (Foreign Key)
Quantity
ItemPrice

6️⃣ Reviews
Stores customer feedback and ratings.
ReviewID (Primary Key)
RestaurantID (Foreign Key)
CustomerID (Foreign Key)
ReviewDate
Rating
Comments

Key Insights Generated :
Identified loyal and high-value customers
Detected underperforming restaurants
Compared quarterly revenue performance
Identified recurring service issues from reviews
Analyzed cuisine popularity trends
Evaluated vegetarian vs non-vegetarian revenue contribution
