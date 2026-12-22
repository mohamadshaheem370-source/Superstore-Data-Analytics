SELECT
    Region,
    SUM(CAST(Sales AS REAL)) AS Total_Sales
FROM Orders_clean
GROUP BY Region
ORDER BY Total_Sales DESC;



SELECT
    Product_Category,
    SUM(CAST(Profit AS REAL)) AS Total_Profit
FROM Orders_clean
WHERE Product_Category <> 'Product_Category'
GROUP BY Product_Category
ORDER BY Total_Profit DESC;

SELECT
    Discount,
    ROUND(AVG(CAST(Profit AS REAL)), 2) AS Average_Profit,
    COUNT(*) AS Total_Orders
FROM Orders_clean
WHERE Discount <> 'Discount'
GROUP BY Discount
ORDER BY CAST(Discount AS REAL);


SELECT
    strftime('%Y-%m', Order_Date) AS Sales_Month,
    ROUND(SUM(CAST(Sales AS REAL)), 2) AS Monthly_Sales
FROM Orders_clean
WHERE Order_Date <> 'Order_Date'
GROUP BY Sales_Month
ORDER BY Monthly_Sales DESC;