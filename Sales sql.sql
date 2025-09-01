Create Schema vrinda;
use vrinda;
select count(*) from vrindastoredata;
SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    COUNT(OrderID) AS Total_Orders
FROM vrindastoredata
GROUP BY DATE_FORMAT(Date, '%Y-%m')
ORDER BY Month;
DESCRIBE vrindastoredata;
SHOW COLUMNS FROM vrindastoredata;
SELECT 
    Month,
    SUM(Amount) AS Total_Sales,
    COUNT(OrderID) AS Total_Orders
FROM vrindastoredata
GROUP BY Month
ORDER BY Month;
SELECT 
    Month,
    SUM(Amount) AS Total_Sales,
    COUNT(OrderID) AS Total_Orders
FROM vrindastoredata
GROUP BY Month
ORDER BY Total_Sales DESC
LIMIT 1;
SELECT 
    Gender,
    SUM(Amount) AS Total_Sales,
    COUNT(OrderID) AS Total_Orders
FROM vrindastoredata
WHERE YEAR(Date) = 2022
GROUP BY Gender;
SELECT 
    Status,
    COUNT(OrderID) AS Total_Orders
FROM vrindastoredata
WHERE YEAR(Date) = 2022
GROUP BY Status;
SELECT 
    ship_state,
    SUM(Amount) AS Total_Sales
    FROM vrindastoredata
    group by ship_state
    order by Total_sales desc
    limit 5;
    select
      AgeGroup, 
      Gender,
      COUNT(OrderID) AS Total_Orders
      FROM vrindastoredata
      group by AgeGroup, Gender;
      select
      channel,
        SUM(Amount) AS Total_Sales
         FROM vrindastoredata
         group by channel
         order by Total_sales desc;
         select
         Category,
         SUM(Amount) AS Total_Sales
         FROM vrindastoredata
         group by category
         order by Total_sales desc
         limit 1;
         
		
      
      
      
    
    
    
    






