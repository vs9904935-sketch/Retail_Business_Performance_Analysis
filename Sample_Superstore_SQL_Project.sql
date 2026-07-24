SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Sample - Superstore';

SELECT COUNT(*) AS Total_Records
FROM [Sample - Superstore];

SELECT
    Row_ID,
    Order_ID,
    Order_Date,
    Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    Sales,
    Quantity,
    Discount,
    Profit,
    COUNT(*) AS Duplicate_Count
FROM [Sample - Superstore]
GROUP BY
    Row_ID,
    Order_ID,
    Order_Date,
    Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    Sales,
    Quantity,
    Discount,
    Profit
HAVING COUNT(*) > 1;

SELECT
SUM(CASE WHEN Row_ID IS NULL THEN 1 ELSE 0 END) AS RowID_Null,
SUM(CASE WHEN Order_ID IS NULL THEN 1 ELSE 0 END) AS OrderID_Null,
SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS OrderDate_Null,
SUM(CASE WHEN Ship_Date IS NULL THEN 1 ELSE 0 END) AS ShipDate_Null,
SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS CustomerID_Null,
SUM(CASE WHEN Customer_Name IS NULL THEN 1 ELSE 0 END) AS CustomerName_Null,
SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Sales_Null,
SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Profit_Null
FROM [Sample - Superstore];

SELECT *
FROM [Sample - Superstore]
WHERE
Customer_Name = ''
OR City = ''
OR State = ''
OR Category = ''
OR Product_Name = '';

SELECT
MIN(Order_Date) AS First_Order,
MAX(Order_Date) AS Last_Order,
MIN(Ship_Date) AS First_Ship,
MAX(Ship_Date) AS Last_Ship
FROM [Sample - Superstore];

SELECT
MIN(Sales) AS Min_Sales,
MAX(Sales) AS Max_Sales,
AVG(Sales) AS Avg_Sales,
MIN(Profit) AS Min_Profit,
MAX(Profit) AS Max_Profit,
AVG(Profit) AS Avg_Profit,
MIN(Quantity) AS Min_Quantity,
MAX(Quantity) AS Max_Quantity
FROM [Sample - Superstore];

SELECT SUM(Sales) AS Total_Sales
FROM [Sample - Superstore];

SELECT SUM(Profit) AS Total_Profit
FROM [Sample - Superstore];

SELECT COUNT(DISTINCT Order_ID) AS Total_Orders
FROM [Sample - Superstore];

SELECT COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM [Sample - Superstore];

SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM [Sample - Superstore]
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    Sub_Category,
    SUM(Sales) AS Total_Sales
FROM [Sample - Superstore]
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM [Sample - Superstore]
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
    State,
    SUM(Sales) AS Total_Sales
FROM [Sample - Superstore]
GROUP BY State
ORDER BY Total_Sales DESC;

SELECT TOP 10
    Customer_Name,
    SUM(Sales) AS Total_Sales
FROM [Sample - Superstore]
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;

SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM [Sample - Superstore]
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

SELECT
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month,
    SUM(Sales) AS Total_Sales
FROM [Sample - Superstore]
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;

SELECT
    Category,
    SUM(Profit) AS Total_Profit
FROM [Sample - Superstore]
GROUP BY Category
ORDER BY Total_Profit DESC;