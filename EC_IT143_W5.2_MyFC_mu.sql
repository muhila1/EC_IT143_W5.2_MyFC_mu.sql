/*****************************************************************************************************************
NAME:    MyFC Dataset
PURPOSE: My script purpose is to analyze and understand data from the MyFC.
The goal is to identify important information about player performance, team statistics, salaries, 
to support better undestanding and decision making.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     05/23/2022   JJAUSSI       1. Built this script for EC IT143


RUNTIME: 
Xm Xs

NOTES: 
The SQL queries use SELECT, JOIN, SUM, AVG, COUNT, GROUP BY, and ORDER BY to retrieve, combine, calculate, and organize
data. The MyFC database focuses on football players, teams, positions, and monthly salaries.
******************************************************************************************************************/
-- Q1: Which player have the highest performance statistics?
-- Author: Malia Uhila
-- A1: Question goes on the previous line, intoduction to the answer goes on this line...

USE MyFC;
GO

SELECT TOP 1
     pl.pl_name AS Player_Name,
     pf.mtd_salary AS Monthly_Salary
FROM tblPlayerFact AS pf
INNER JOIN tblPlayerDim AS pl
     ON pf.pl_id = pl.pl_id
ORDER BY pf.mtd_salary DESC;

-- Q2: Which team have the highest number of players?
-- Author: Malia Uhila
-- A2: Question goes on the previous line, intoduction to the answer goes on this line...

USE MyFC;
GO

SELECT TOP 1 WITH TIES
    t.t_code AS Team,
    COUNT(pl.pl_id) AS Number_of_Players
FROM tblTeamDim AS t
INNER JOIN tblPlayerDim AS pl
    ON t.t_id = pl.t_id
GROUP BY t.t_code
ORDER BY Number_of_Players DESC;

-- Q3: Which player positions have the most players?
-- Author: Malia Uhila
-- A3: Question goes on the previous line, intoduction to the answer goes on this line...

USE MyFC;
GO

SELECT TOP 1 WITH TIES
    pos.p_name,
    COUNT(pl.pl_id) AS Number_of_Players
FROM dbo.tblPlayerDim AS pl
JOIN dbo.tblPositionDim AS pos
    ON pl.p_id = pos.p_id
GROUP BY pos.p_name
ORDER BY Number_of_Players DESC;

-- Q4: Which playing position has the highest average monthly salary, and does that change from team to team?
-- Author: Josiah Marshal Bassey
-- A4: Question goes on the previous line, intoduction to the answer goes on this line...

USE MyFC;
GO

SELECT TOP 1 WITH TIES
    pos.p_name AS Playing_Position,
    AVG(pf.mtd_salary) AS Average_Monthly_Salary
FROM dbo.tblPlayerFact AS pf
INNER JOIN dbo.tblPlayerDim AS pl
    ON pf.pl_id = pl.pl_id
INNER JOIN dbo.tblPositionDim AS pos
    ON pl.p_id = pos.p_id
GROUP BY pos.p_name
ORDER BY Average_Monthly_Salary DESC;

USE MyFC;
GO

WITH PositionSalary AS
(
    SELECT
        t.t_code AS Team,
        pos.p_name AS Playing_Position,
        AVG(pf.mtd_salary) AS Average_Monthly_Salary
    FROM dbo.tblPlayerFact AS pf
    INNER JOIN dbo.tblPlayerDim AS pl
        ON pf.pl_id = pl.pl_id
    INNER JOIN dbo.tblPositionDim AS pos
        ON pl.p_id = pos.p_id
    INNER JOIN dbo.tblTeamDim AS t
        ON pl.t_id = t.t_id
    GROUP BY
        t.t_code,
        pos.p_name
),
RankedPositions AS
(
    SELECT *,
        RANK() OVER (
            PARTITION BY Team
            ORDER BY Average_Monthly_Salary DESC
        ) AS Salary_Rank
    FROM PositionSalary
)
SELECT
    Team,
    Playing_Position,
    Average_Monthly_Salary
FROM RankedPositions
WHERE Salary_Rank = 1
ORDER BY Team;

