/*****************************************************************************************************************
NAME:    Simpsons Datasets
PURPOSE: My script purpose is to analyze and understand data from the Simpsons databases.
The goal is to identify important information about family spending, and customer transactions to support better
undestanding and decision making.


MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     05/23/2022   JJAUSSI       1. Built this script for EC IT143


RUNTIME: 
Xm Xs

NOTES: 
This is where I talk about the Simpsons database focuses on family spending, customer transactions, highest 
transaction amounts, and spending categories. These queries help identify useful patterns and summarize the 
results from database.
******************************************************************************************************************/

SELECT GETDATE() AS my_date;
-- Q1: Which family members have the highest total spending, and what transactions are they making? 
-- Author: Malia Uhila
-- A1: Question goes on the previous line, intoduction to the answer goes on this line...
USE Simpsons;
GO

SELECT TOP 1 WITH TIES
    Member_Name,
    SUM(Debit) AS Total_Spending
FROM dbo.FBS_Viza_Costmo
GROUP BY Member_Name
ORDER BY Total_Spending DESC;

USE Simpsons;
GO

WITH FamilySpending AS
(
    SELECT
        Member_Name,
        SUM(Debit) AS Total_Spending
    FROM dbo.FBS_Viza_Costmo
    GROUP BY Member_Name
),
TopSpenders AS
(
    SELECT TOP 1 WITH TIES
        Member_Name,
        Total_Spending
    FROM FamilySpending
    ORDER BY Total_Spending DESC
)
SELECT
    ts.Member_Name,
    ts.Total_Spending,
    f.Description,
    f.Debit,
    f.Date
FROM TopSpenders AS ts
INNER JOIN dbo.FBS_Viza_Costmo AS f
    ON ts.Member_Name = f.Member_Name
ORDER BY f.Debit DESC;

-- Q2: Which planet express employees or customers have the highest number of transactions?
-- Author: Malia Uhila
-- A2: Question goes on the previous line, intoduction to the answer goes on this line...
USE Simpsons;
GO

SELECT TOP 1 WITH TIES
    Card_Member,
    COUNT(*) AS Number_of_Transactions
FROM dbo.Planet_Express
GROUP BY Card_Member
ORDER BY Number_of_Transactions DESC;

SELECT
    Card_Member,
    COUNT(*) AS Number_of_Transactions
FROM dbo.Planet_Express
GROUP BY Card_Member
ORDER BY Number_of_Transactions DESC;

-- Q3: What is the TOP 3 transaction have the highest amounts, and which family members or customers are associated with them?
-- Author: Malia Uhila
-- A3: Question goes on the previous line, intoduction to the answer goes on this line...
USE Simpsons;
GO

SELECT TOP 3
    Card_Member,
    Description,
    Category,
    Amount,
    Date
FROM dbo.Planet_Express
ORDER BY Amount DESC;

-- Q4: What is the total Amount spent for each Category, ordered from highest to lowest?
-- Author: Malia Uhila
-- A4: Question goes on the previous line, intoduction to the answer goes on this line...
USE Simpsons;
GO

SELECT
    Category,
    SUM(Amount) AS Total_Amount_Spent
FROM dbo.Planet_Express
GROUP BY Category
ORDER BY Total_Amount_Spent DESC;




SELECT GETDATE() AS my_date;