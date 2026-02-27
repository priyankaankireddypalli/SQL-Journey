---------------- UPDATE ----------------
-- Updating Records
/*
Syntax:
UPDATE table_name
SET column1 = new_value1, column2 = new_value2, ...
WHERE condition; -- Critical! Wiithout WHERE, ALL ROWS ARE UPDATED.
*/

SELECT * FROM Students;

-- add email for StudentID 1
UPDATE Students
SET Email = 'priyanka@email.com'
WHERE StudentID = 1;

--------------- DISTINCT ---------------
/*
Distinct: REMOVES DUPLICATES

Syntax:
SELECT DISTINCT column1, column2, ...
FROM table_name;
*/

-- Select distinct firstnames
SELECT DISTINCT FirstName FROM Students;


--------- NULL ---------------
/*
What is a NULL value?
A NULL value is different from a zero or a field that contains spaces.
A filed with a NULL value is one that has been left blank during record creation!
*/


-- Students who haven't provided an Email
SELECT * FROM Students
WHERE Email IS NULL;

-- Students who have provided an Email
SELECT * FROM Students
WHERE Email IS NOT NULL;