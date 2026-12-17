CREATE DATABASE student_grades;

USE student_grades;
CREATE TABLE grades (
    RecordID INT PRIMARY KEY,
    StudentID VARCHAR(20),
    CourseID VARCHAR(20),
    Department VARCHAR(50),
    ExamDate DATE,
    Grade INT
);
use student_grades;

-- section 1 basic Questions 

-- Q1
select count(*)
from grades;


-- Q2
select avg(grade) 
from grades;

-- Q3
select max(grade)
from grades;


-- Q4
select min(grade)
from grades;

-- Q5
SELECT COUNT(DISTINCT StudentID)
FROM grades;

-- Q6
SELECT CourseID, AVG(Grade)
FROM grades
GROUP BY CourseID;

-- Q7
SELECT Department, COUNT(DISTINCT StudentID)
FROM grades
GROUP BY Department;


-- Q8
SELECT CourseID, MAX(Grade)
FROM grades
GROUP BY CourseID;


-- Q9
	SELECT Department, MIN(Grade)
FROM grades
GROUP BY Department;

-- Q10
SELECT Department, MIN(Grade)
FROM grades
GROUP BY Department;

-- section 2 
-- Intermediate Questions

-- Q1
SELECT CourseID, AVG(Grade) AS AverageGrade
FROM grades
GROUP BY CourseID
HAVING AVG(Grade) > 75;

-- Q2
SELECT StudentID, COUNT(DISTINCT CourseID) AS TotalCourses
FROM grades
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) > 3;

-- Q5
SELECT CourseID, COUNT(DISTINCT StudentID) AS TotalStudents
FROM grades
GROUP BY CourseID
HAVING COUNT(DISTINCT StudentID) >= 20;

-- section 3
-- ADVANCED QUESTIONS

-- َQ1
SELECT StudentID,
       COUNT(DISTINCT CourseID) AS TotalCourses,
       AVG(Grade) AS AverageGrade
FROM grades
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) >= 4
AND AVG(Grade) > 80;

-- q2

SELECT Department,
       MAX(Grade) AS HighestGrade,
       AVG(Grade) AS AverageGrade
FROM grades
GROUP BY Department
HAVING MAX(Grade) >= 2 * AVG(Grade);
-- q3
	SELECT CourseID, AVG(Grade) AS AverageGrade
FROM grades
GROUP BY CourseID
HAVING AVG(Grade) > (
    SELECT AVG(Grade)
    FROM grades
);