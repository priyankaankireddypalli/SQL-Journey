------------- ALTER COMMAND --------------
-- 1. Adding a column
/* 
Syntax:
ALTER TABLE table_name ADD column_name datatype;
*/

-- Add 'Email' column to the 'Students' table
ALTER TABLE Students ADD Email VARCHAR(100);

-- 2. Dropping a column
/* 
Syntax:
ALTER TABLE table_name DROP COLUMN column_name;
*/

-- Remove the 'Age' column
ALTER TABLE Students DROP COLUMN Age;

-- 3. Modifying a column's data type
/*
Syntax:
ALTER TABLE table_name ALTER COLUMN column_name new_datatype;
*/

-- Change 'Email' from VARCHAR(100) to VARCHAR(50);
ALTER TABLE Students ALTER COLUMN Email VARCHAR(50);


SELECT * FROM Students;

------- Basic Filtering --------------
-- Sample data setup:
-- Insert sample data for filtering rows
INSERT INTO Students VALUES
(5, 'David', 'Brown', '2023-10-01','david@email.com'),
(6, 'ALice', 'Green', '2023-09-05', NULL),
(7, 'Eve', 'White', '2023-08-20', 'eve@email.com');

SELECT * FROM Students;

/*
1. WHERE (SINGLE CONDITION)
Syntax:
SELECT * FROM table_name WHERE condition;
*/

--  Find students named 'Alice'
SELECT * FROM Students WHERE FirstName = 'Alice';

/*
2. AND (Multiple Conditions)
Syntax:
SELECT * FROM table_name
WHERE condition1 
AND condition2;
*/

-- Students named 'David' enrolled after sept 2023
SELECT * FROM Students
WHERE FirstName = 'David' AND EnrollmentDate > '2023-09-30';

/* 
3. OR (Either condition)
Syntax:
SELECT * FROM table_name
WHERE condition1
OR condition2;
*/

-- Students named 'Alice' OR with Null Emails
SELECT * FROM Students
WHERE FirstName = 'Alice'
OR Email IS NULL;

/*
4. NOT (Exclusion)
Syntax:
SELECT * FROM table_name
WHERE NOT condition
*/

-- All students except StudentID = 2
SELECT * FROM Students
WHERE NOT StudentID = 2;

-------------- Advanced filtering ----------------

/*
1. LIKE (Pattern Matching)
Syntax:
SELECT * FROM table_name 
WHERE column LIKE 'pattern';
*/

-- Names starting with 'A';
SELECT * FROM Students
WHERE FirstName LIKE 'A%'; -- % = 0 or any characters after 'A'

/*
2. BETWEEN (Range)
Syntax:
SELECT * FROM table_name
WHERE column BETWEEN value1 and value2;  -- Inclusive!
*/

-- Students enrolled between Aug and Sept 2023
SELECT * FROM Students
WHERE EnrollmentDate BETWEEN '2023-08-01' AND '2023-09-30';


/*
3. IN (Multiple Values)
Syntax:
SELECT * FROM table_name
WHERE column IN (value1, value2, value3, ...);
*/

-- Students with ID 1, 3, or 5
SELECT * FROM Students
WHERE StudentID IN (1, 3, 5);

/*
4. IS NULL (Handling Missing Data)
Syntax:
SELECT * FROM table_name
WHERE column IS NULL;
*/

-- Students with no Email
SELECT * FROM Students
WHERE Email IS NULL;

/*
5. IS NOT NULL 
Syntax:
SELECT * FROM table_name
WHERE column IS NOT NULL;
*/

-- Students with Email
SELECT * FROM Students
WHERE Email IS NOT NULL;

