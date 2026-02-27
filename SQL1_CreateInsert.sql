--1. Creating a Database
--Syntax: CREATE DATABASE database_name;

-- Create a database named 'StudentManagement'
CREATE DATABASE StudentManagement;

--2. Using the Database
--Syntax: USE database_name

-- Switch to the 'StudentManagement' database
USE StudentManagement;

--3. Creating a Table
/*
Syntax:
	CREATE TABLE table_name(
		column1 datatype1,
		column2 datatype2,
		...
	);
*/


-- Create a 'Students' table
CREATE TABLE Students(
	StudentID INT PRIMARY KEY,
	FirstName VARCHAR(50),
	LastName VARCHAR(50),
	Age INT,
	EnrollmentDate DATE
);


SELECT * FROM Students;

--4. Inserting data
/*
Method 1: Insert into all columns
Syntax: 
INSERT INTO table_name
VALUES (value1, value2, ...);
*/

--  Insert a single row(order matches column definition)
INSERT INTO Students
VALUES (1, 'Priyanka', 'Ankireddy', 25, '2020-01-01');

/*
Method 2: Insert into specifc columns
Syntax:
INSERT INTO table_name (column1, column2, ...)
VALUES (value1, va;ue2, ...);
*/

-- Insert only StudentID and FirstName
INSERT INTO Students(StudentID, FirstName)
VALUES (2, 'Priya');


/*
Method 3: Insert multiple rows
Syntax: 
INSERT INTO table_name
VALUES
	(value1a, value1b, ...),
	(value2a, value2b, ...);
*/

-- Insert 2 rows at once
INSERT INTO Students
VALUES
	('3', 'Alice', 'Smith', 22, '2023-08-15'),
	('4', 'Bob', 'Johnson', 21, '2023-09-10');
