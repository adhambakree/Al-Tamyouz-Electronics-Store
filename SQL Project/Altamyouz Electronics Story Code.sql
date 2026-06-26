Create table Customers (
CustomerID int not null PRIMARY KEY,
CustomerName varchar(50),
Country varchar(50),
SignupDate Date

)

Create table Products (
ProductID int not null PRIMARY KEY,
ProductName varchar(50),
Category varchar(50),
Price DECIMAL
)

Create table Sales (
SaleID int not null PRIMARY KEY,
CustomerID int,
ProductID int,
Quantity int,
SaleDate Date
)


INSERT INTO Customers (CustomerID, CustomerName, Country, SignupDate)
VALUES 
(1, 'Ahmed Ali', 'Egypt', '2026-01-15'),
(2, 'Sara John', 'USA', '2026-01-20'),
(3, 'Fatma Hassan', 'KSA', '2026-02-01'),
(4, 'Michael Smith', 'UK', '2026-02-12'),
(5, 'Omar Mansour', 'UAE', '2026-03-05'),
(6, 'Mona Sami', 'Egypt', '2026-03-18'),
(7, 'John Doe', 'Canada', '2026-04-02'),
(8, 'Youssef Tariq', 'Jordan', '2026-04-15'),
(9, 'Amal Abdullah', 'KSA', '2026-05-01'),
(10, 'David Miller', 'Australia', '2026-05-20');

INSERT INTO Products (ProductID, ProductName, Category, Price)
VALUES 
(101, 'Laptop Dell', 'Electronics', 899.99),
(102, 'iPhone 15', 'Electronics', 1099.50),
(103, 'Wireless Mouse', 'Accessories', 25.00),
(104, 'Mechanical Keyboard', 'Accessories', 75.25),
(105, 'Running Shoes', 'Clothing', 120.00),
(106, 'Leather Jacket', 'Clothing', 210.00),
(107, 'Coffee Maker', 'Home Appliances', 85.99),
(108, 'Smart Watch', 'Electronics', 199.99),
(109, 'Backpack', 'Accessories', 45.00),
(110, 'Blender', 'Home Appliances', 60.50);

INSERT INTO Sales (SaleID, CustomerID, ProductID, Quantity, SaleDate)
VALUES 
(1001, 1, 101, 1, '2026-02-01'),  -- أحمد اشترى لابتوب
(1002, 2, 103, 2, '2026-02-15'),  -- سارة اشترت 2 ماوس
(1003, 3, 102, 1, '2026-03-01'),
(1004, 4, 105, 1, '2026-03-10'),
(1005, 5, 107, 1, '2026-03-22'),
(1006, 6, 104, 1, '2026-04-05'),
(1007, 7, 108, 2, '2026-04-18'),
(1008, 8, 106, 1, '2026-05-02'),
(1009, 9, 109, 3, '2026-05-15'),
(1010, 10, 110, 1, '2026-06-01');



-- (Q1&2) Full Transaction Report & Revenue Calculation

CREATE NONCLUSTERED INDEX NCX_Sales_CustomerID 
ON Sales(CustomerID);

CREATE NONCLUSTERED INDEX NCX_Sales_ProductID 
ON Sales(ProductID);

select CustomerName , ProductName , Category , Price , Quantity , (Price*Quantity) As Revenue from Customers inner join sales on Customers.CustomerID = sales.CustomerID
inner join Products on sales.ProductID = Products.ProductID

-- (Q3) Category Performance 

select Category , (Price*Quantity) As Revenue from Products 
inner join sales on Products.ProductID = sales.ProductID

-- (Q4)  Customer Targeting (Electronics)
CREATE NONCLUSTERED INDEX NCX_Products_Category
ON Products(Category)
INCLUDE (ProductName, Price);

select CustomerName , Category from Customers 
inner join sales on Customers.CustomerID = Sales.CustomerID 
inner join Products on Sales.ProductID = Products.ProductID
where Category = 'Tech'

-- (Q5) HighValue Products (.-Find all products that have a price higher than the average price of all products (using a Subquery)

select ProductName from Products 
WHERE price > (select AVG(Price) from Products)

-- (Q6) Data Cleaning
select upper(trim(ProductName)) AS New_ProductName from Products 

-- (Q7) Time Analysis
CREATE NONCLUSTERED INDEX NCX_Sales_SaleDate 
ON Sales(SaleDate);

select SaleID,DATEDIFF(day,SaleDate,getdate()) Diffrence_Of_Days from Sales

-- (Q8) Customer Ranking

select CustomerName ,
    DENSE_RANK() OVER (ORDER BY price DESC) AS Customer_Ranking
from Customers join Sales on Customers.CustomerID = Sales.CustomerID
join products on Sales.productID = products.productID

-- (Q9) Handling Missing Data
select coalesce(Category,'Null') AS New_Category from Products