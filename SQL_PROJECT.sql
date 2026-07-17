select COUNT(*) AS Total_Record
FROM ecommerce.cleaned_dataset;

Q1.What is the total number of records in the dataset?
select COUNT(*) AS Total_Record
FROM ecommerce.cleaned_dataset;


Q2. What is the quantity and total price for each product sold?
SELECT
Product,
Quantity, 
TotalPrice
FROM ecommerce.cleaned_dataset;

Using WHERE
Filter records based on a condition.
Customers who paid by Credit Card,Debit Card,Gift Card,Online

Q2.Which products were purchased using a Credit Card, and what were their quantities and total prices?
SELECT 
Product,
Quantity, 
TotalPrice,
PaymentMethod
FROM ecommerce.cleaned_dataset
WHERE PaymentMethod = 'Credit Card';

Q3.Which products were purchased using a Debit Card, and what were their quantities and total prices?
SELECT 
Product,
Quantity, 
TotalPrice,
PaymentMethod
FROM ecommerce.cleaned_dataset
WHERE PaymentMethod = 'Debit Card';

Q4.Which products were purchased using a Cash,Gift Card ,Online,Debit Card and what were their quantities and total prices?
SELECT 
Product,
Quantity, 
TotalPrice,
PaymentMethod
FROM ecommerce.cleaned_dataset
WHERE PaymentMethod IN ("Cash","Gift Card","Online","Debit Card");

Q5.Which transactions were made on April 1, 2023?
SELECT *
FROM ecommerce.cleaned_dataset
WHERE Date= '2023-04-01';

Q6.How many transactions occurred on April 1, 2023?
SELECT 
COUNT(*) AS Transaction_Date
FROM ecommerce.cleaned_dataset
WHERE Date= '2023-04-01';

Q7.What was the total sales revenue on April 1, 2023?
SELECT
SUM(TotalPrice) AS total_sales_revenue
FROM ecommerce.cleaned_dataset
WHERE Date= '2023-04-01';

SELECT *
FROM ecommerce.cleaned_dataset
WHERE Date >= '2023-04-01'
AND Date < '2023-04-02';

SELECT *
FROM ecommerce.cleaned_dataset
WHERE Date >= '2023-04-01'
AND Date <= '2023-05-08';

Q8.What are the details of all cancelled orders?"
SELECT*
FROM ecommerce.cleaned_dataset
WHERE  OrderStatus="Cancelled"

Q.9 How many orders were cancelled?"
SELECT COUNT(*) AS Cancelled_Order
FROM ecommerce.cleaned_dataset
WHERE  OrderStatus="Cancelled";

10.How many orders were cancelled?"
SELECT 
Product,
OrderStatus
FROM ecommerce.cleaned_dataset
WHERE  OrderStatus IN ("cancelled","Returned");

11.What is the total number of cancelled and returned orders?
SELECT COUNT(*) AS Cancelled_Returned_Order
FROM ecommerce.cleaned_dataset
WHERE OrderStatus IN ('Cancelled', 'Returned');

SELECT 
Product,
OrderStatus,
COUNT(*) AS Total_Orders
FROM ecommerce.cleaned_dataset
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY OrderStatus;

SELECT 
    Product,
    OrderStatus,
    COUNT(*) AS Total_Orders
FROM ecommerce.cleaned_dataset
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY Product, OrderStatus;



SELECT *
FROM ecommerce.cleaned_dataset
ORDER BY TotalPrice DESC;

Q13.What are all the products arranged from the lowest to the highest unit price?"
SELECT *
FROM ecommerce.cleaned_dataset
ORDER BY UnitPrice ASC;

Q14.What are the completed orders, ranked from highest to lowest transaction value?"
SELECT* 
FROM ecommerce.cleaned_dataset
WHERE OrderStatus = 'Delivered'
ORDER BY TotalPrice DESC;

SELECT 
PaymentMethod, 
COUNT(*) AS TotalPayments
FROM ecommerce.cleaned_dataset
GROUP BY PaymentMethod;

SELECT Product,
SUM(TotalPrice) AS TotalSales
FROM ecommerce.cleaned_dataset
GROUP BY Product;

SELECT SUM(TotalPrice) AS TotalRevenue
FROM ecommerce.cleaned_dataset

SELECT SUM(Quantity) AS TotalQuantity
FROM ecommerce.cleaned_dataset

 
SELECT PaymentMethod, COUNT(*) AS Orders
FROM ecommerce.cleaned_dataset
GROUP BY PaymentMethod;

 
SELECT 
    PaymentMethod,
    SUM(TotalPrice) AS Total_Sales
FROM ecommerce.cleaned_dataset
GROUP BY PaymentMethod;
 
SELECT 
    CustomerID,
    COUNT(*) AS Total_Transactions
FROM ecommerce.cleaned_dataset
GROUP BY CustomerID
HAVING COUNT(*) < 2

SELECT *
FROM  ecommerce.cleaned_dataset
WHERE TotalPrice > 500;

SELECT AVG(TotalPrice) AS AverageOrderValue
FROM ecommerce.cleaned_dataset

SELECT AVG(UnitPrice) AS AverageUnitPrice
FROM ecommerce.cleaned_dataset

SELECT MAX(TotalPrice) AS HighestOrder
FROM ecommerce.cleaned_dataset;

SELECT MIN(TotalPrice) AS LowestOrder
FROM ecommerce.cleaned_dataset;

SELECT AVG(CustomerTotal) AS AverageCustomerSpend
FROM (
    SELECT CustomerID, SUM(TotalPrice) AS CustomerTotal
    FROM ecommerce.cleaned_dataset
    GROUP BY CustomerID
) AS CustomerSpending;