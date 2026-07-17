# ques 1 by using github copilot 
Create Database copilot;
use copilot;
CREATE TABLE SalesData (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    City VARCHAR(100),
    PurchaseAmount DECIMAL(10,2),
    PurchaseDate DATE
);
DELIMITER $$

CREATE PROCEDURE InsertSalesData()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 10000 DO

        INSERT INTO SalesData
        (CustomerID, Name, Age, City, PurchaseAmount, PurchaseDate)

        VALUES
        (
            i,

            CONCAT('Customer', i),

            FLOOR(18 + RAND() * 48),

            ELT(
                FLOOR(1 + RAND()*10),
                'Delhi',
                'Mumbai',
                'Kolkata',
                'Chennai',
                'Hyderabad',
                'Pune',
                'Lucknow',
                'Jaipur',
                'Ahmedabad',
                'Bengaluru'
            ),

            ROUND(100 + RAND() * 49900,2),

            DATE_ADD(
                '2023-01-01',
                INTERVAL FLOOR(RAND()*1095) DAY
            )
        );

        SET i = i + 1;

    END WHILE;

END $$

DELIMITER ;

# ques 2....
select * from SalesData;
CALL InsertSalesData();
SELECT * FROM SalesData LIMIT 10;

select city, SUM(PurchaseAmount) as total_sales
from salesData
group by City
ORDER BY total_sales DESc;

SELECT
    City,
    SUM(PurchaseAmount) AS Revenue
FROM SalesData
GROUP BY City
ORDER BY Revenue DESC
LIMIT 5;
# Find customers with purchases above average
SELECT *
FROM SalesData
WHERE PurchaseAmount > (SELECT AVG(PurchaseAmount) FROM SalesData);
