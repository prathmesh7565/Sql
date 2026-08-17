1. Database Basics

मराठी: Database म्हणजे data व्यवस्थित साठवण्याची जागा.
English: A database is a place where data is stored and managed.

शिका:

Database
Table
Row
Column
Primary Key
Foreign Key

उदा. Employees table:

id	name	salary	department
1	Amit	30000	IT
2	Rahul	40000	HR
3	Priya	50000	IT
2. SELECT ⭐⭐⭐

मराठी: Database मधून data पाहण्यासाठी SELECT वापरतो.
English: SELECT is used to retrieve data.

SELECT * FROM employees;

फक्त काही columns:

SELECT name, salary
FROM employees;
3. WHERE ⭐⭐⭐

मराठी: Specific condition नुसार data शोधण्यासाठी.
English: WHERE filters records based on a condition.

SELECT *
FROM employees
WHERE salary > 30000;

महत्त्वाचे operators:

= > < >= <= <>

4. AND / OR / NOT
SELECT *
FROM employees
WHERE salary > 30000
AND department = 'IT';

AND: दोन्ही conditions true पाहिजेत.
OR: कोणतीही एक condition true असली तरी चालते.
NOT: condition उलट करते.

5. ORDER BY ⭐⭐

मराठी: Data ascending किंवा descending order मध्ये लावण्यासाठी.

SELECT *
FROM employees
ORDER BY salary DESC;
ASC = Small → Large
DESC = Large → Small
6. DISTINCT

मराठी: Duplicate values काढून unique values दाखवते.

SELECT DISTINCT department
FROM employees;
7. LIKE ⭐⭐

मराठी: Pattern शोधण्यासाठी.
English: LIKE is used for pattern matching.

SELECT *
FROM employees
WHERE name LIKE 'A%';

A% = A ने सुरू होणारे names.

WHERE name LIKE '%a';

%a = a ने संपणारे names.

8. IN आणि BETWEEN
SELECT *
FROM employees
WHERE department IN ('IT', 'HR');

IN: अनेक values पैकी value शोधण्यासाठी.

SELECT *
FROM employees
WHERE salary BETWEEN 30000 AND 50000;

BETWEEN: दोन values मधील data शोधण्यासाठी.

9. NULL ⭐⭐

मराठी: NULL म्हणजे value उपलब्ध नाही/unknown आहे.
English: NULL means a missing or unknown value.

SELECT *
FROM employees
WHERE salary IS NULL;

लक्षात ठेवा:

IS NULL
IS NOT NULL

= NULL वापरू नका.

10. Aggregate Functions ⭐⭐⭐

या functions interview साठी खूप important आहेत.

COUNT
SELECT COUNT(*)
FROM employees;

मराठी: किती records आहेत ते मोजते.

SUM
SELECT SUM(salary)
FROM employees;

मराठी: Total salary.

AVG
SELECT AVG(salary)
FROM employees;

मराठी: Average salary.

MAX / MIN
SELECT MAX(salary)
FROM employees;


SELECT MIN(salary)
FROM employees;
11. GROUP BY ⭐⭐⭐

मराठी: Similar data groups मध्ये divide करण्यासाठी.

English: GROUP BY groups rows having the same values.

SELECT department, COUNT(*)
FROM employees
GROUP BY department;

उदा. result:

department	count
IT	2
HR	1
12. HAVING ⭐⭐⭐

मराठी: Group केलेल्या data वर condition लावण्यासाठी.

English: HAVING filters grouped results.

SELECT department, COUNT(*)
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;
WHERE vs HAVING
WHERE → individual rows filter करते.
HAVING → groups filter करते.

हा interview मध्ये खूप common question आहे.

13. JOINS ⭐⭐⭐⭐⭐

SQL Job साठी सर्वात महत्त्वाच्या topics पैकी एक.

समजा दोन tables आहेत:

Employees

id	name	dept_id
1	Amit	10
2	Rahul	20

Departments

dept_id	dept_name
10	IT
20	HR
INNER JOIN

दोन्ही tables मध्ये match असलेला data.

SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
LEFT JOIN

Left table मधील सगळा data, आणि matching right-table data.

SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;

तुम्ही नक्की शिका:

INNER JOIN ⭐⭐⭐
LEFT JOIN ⭐⭐⭐
RIGHT JOIN ⭐⭐
FULL OUTER JOIN ⭐
14. Subquery ⭐⭐⭐

मराठी: एका query च्या आत दुसरी query.

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

English: A subquery is a query inside another query.

15. INSERT

नवीन record add करण्यासाठी.

INSERT INTO employees
(id, name, salary, department)
VALUES
(4, 'Suresh', 35000, 'IT');
16. UPDATE

Existing data बदलण्यासाठी.

UPDATE employees
SET salary = 40000
WHERE id = 4;

⚠️ WHERE विसरल्यास अनेक/सर्व records update होऊ शकतात.

17. DELETE

Record delete करण्यासाठी.

DELETE FROM employees
WHERE id = 4;

⚠️ WHERE विसरू नका.

18. Constraints

Basic level ला हे समजून घ्या:

PRIMARY KEY → प्रत्येक record uniquely identify करते.
FOREIGN KEY → दुसऱ्या table शी relationship.
NOT NULL → value रिकामी ठेवता येत नाही.
UNIQUE → duplicate values टाळते.
DEFAULT → default value देते.
19. SQL Functions

Basic functions:

String functions
Date functions
Numeric functions

उदा.:

SELECT UPPER(name)
FROM employees;

UPPER: नाव uppercase मध्ये दाखवते.

20. SQL for Software Testing ⭐⭐⭐⭐⭐

तुम्ही Software Testing/QA मध्ये जायचा विचार करत असल्यामुळे हा भाग विशेष महत्त्वाचा आहे.

Tester म्हणून SQL चा उपयोग:

UI मध्ये:
Customer balance = ₹5000

Database मध्ये:
Customer balance = ₹5000

Tester SQL वापरून दोन्ही data verify करू शकतो.

तुम्ही शिकले पाहिजे:

Data verification
Data validation
Duplicate data checking
Missing data checking
NULL checking
UI vs Database comparison
Insert/update/delete verification
Joins वापरून data verification
21. SQL Interview Questions

तुम्हाला खालील questions नक्की तयार करता आले पाहिजेत:

What is SQL?
What is a database?
What is a table?
What is a primary key?
What is a foreign key?
What is the difference between WHERE and HAVING?
What is GROUP BY?
What is a JOIN?
Difference between INNER JOIN and LEFT JOIN?
What is NULL?
Difference between DELETE, DROP and TRUNCATE?
What is a subquery?
What is DISTINCT?
What is the difference between UNION and UNION ALL?
How do you find duplicate records?
How do you find the second-highest salary?
How do you count employees department-wise?
How do you find employees whose salary is greater than average?
