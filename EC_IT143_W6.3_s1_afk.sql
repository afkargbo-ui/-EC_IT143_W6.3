/*****************************************************************************************************************
NAME:    EC_IT143_W6.3_s1_afk.sql
PURPOSE: This Purpose of this script is to Analyze the query execution plans, Identify the missing index recommendations, 
Create an indexes based on recommendations, Compare a query performance before and after indexing.
MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/06/2022   AFKARGBO       1. Built this script for EC IT143


RUNTIME: 
 Xs

NOTES: 
This script is design to Analyze the query execution plans, Identify the missing index recommendations, 
Create an indexes based on recommendations, Compare a query performance before and after indexing....
******************************************************************************************************************/

USE AdventureWorks2022;

-- Q1:
SELECT *
FROM Person.Person
WHERE FirstName = 'Ken';

-- EST Subtree Cost:  0.161091
-- Missing Index. (83.8054%).
-- CREATE NONCLUSTERED INDEX [IX_Person_FirstName] ON [Person].[Person] ([FirstName]);
/*
-- Missing Index Details from SQLQuery7.sql - localhost.AdventureWorks2022 (AFKARGBO\afkar (103))
-- The Query Processor estimates that implementing the following index could improve the query cost by 83.8054%.
*/

USE AdventureWorks2022;
GO

CREATE NONCLUSTERED INDEX [IX_Person_FirstName]
ON [Person].[Person] ([FirstName]);
GO

-- EST Subtree Cost: 0.0255088


