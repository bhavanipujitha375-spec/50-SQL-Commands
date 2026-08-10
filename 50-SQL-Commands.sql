Gf-- ==========================================
-- 50 SQL COMMANDS BASED ON TWO TABLES
-- ==========================================

-- TABLE 1: Students
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department VARCHAR(30),
    Marks INT,
    Age INT
);

-- TABLE 2: Courses
CREATE TABLE Courses (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Student_ID INT,
    Duration INT,
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID)
);


-- 1. Insert student
INSERT INTO Students VALUES (1, 'Pujitha', 'CSE', 85, 19);

-- 2
INSERT INTO Students VALUES (2, 'Anu', 'ECE', 78, 20);

-- 3
INSERT INTO Students VALUES (3, 'Priya', 'CSE', 92, 19);

-- 4
INSERT INTO Students VALUES (4, 'Ravi', 'EEE', 67, 21);

-- 5
INSERT INTO Students VALUES (5, 'Kiran', 'CSE', 74, 20);


-- 6. Insert courses
INSERT INTO Courses VALUES (101, 'Python', 1, 3);

-- 7
INSERT INTO Courses VALUES (102, 'Java', 2, 4);

-- 8
INSERT INTO Courses VALUES (103, 'SQL', 3, 3);

-- 9
INSERT INTO Courses VALUES (104, 'Web Development', 4, 5);

-- 10
INSERT INTO Courses VALUES (105, 'Data Science', 5, 6);


-- 11. Display all students
SELECT * FROM Students;

-- 12. Display all courses
SELECT * FROM Courses;

-- 13. Display student names
SELECT Student_Name FROM Students;

-- 14. Display CSE students
SELECT * FROM Students
WHERE Department = 'CSE';

-- 15. Students with marks greater than 80
SELECT * FROM Students
WHERE Marks > 80;

-- 16. Students with marks less than 80
SELECT * FROM Students
WHERE Marks < 80;

-- 17. Students between 70 and 90 marks
SELECT * FROM Students
WHERE Marks BETWEEN 70 AND 90;

-- 18. Students aged 19
SELECT * FROM Students
WHERE Age = 19;

-- 19. Students not from CSE
SELECT * FROM Students
WHERE Department <> 'CSE';

-- 20. Students whose name starts with P
SELECT * FROM Students
WHERE Student_Name LIKE 'P%';


-- 21. Sort students by marks
SELECT * FROM Students
ORDER BY Marks;

-- 22. Sort students by marks descending
SELECT * FROM Students
ORDER BY Marks DESC;

-- 23. Display distinct departments
SELECT DISTINCT Department FROM Students;

-- 24. Count students
SELECT COUNT(*) AS Total_Students
FROM Students;

-- 25. Find highest marks
SELECT MAX(Marks) AS Highest_Marks
FROM Students;

-- 26. Find lowest marks
SELECT MIN(Marks) AS Lowest_Marks
FROM Students;

-- 27. Find average marks
SELECT AVG(Marks) AS Average_Marks
FROM Students;

-- 28. Find total marks
SELECT SUM(Marks) AS Total_Marks
FROM Students;

-- 29. Count students department-wise
SELECT Department, COUNT(*) AS Student_Count
FROM Students
GROUP BY Department;

-- 30. Average marks department-wise
SELECT Department, AVG(Marks) AS Average_Marks
FROM Students
GROUP BY Department;


-- 31. Departments with average marks greater than 75
SELECT Department, AVG(Marks) AS Average_Marks
FROM Students
GROUP BY Department
HAVING AVG(Marks) > 75;

-- 32. Update student marks
UPDATE Students
SET Marks = 88
WHERE Student_ID = 1;

-- 33. Update department
UPDATE Students
SET Department = 'IT'
WHERE Student_ID = 4;

-- 34. Display updated student
SELECT * FROM Students
WHERE Student_ID = 1;

-- 35. Delete a student
DELETE FROM Students
WHERE Student_ID = 5;

-- 36. Display courses with duration greater than 3
SELECT * FROM Courses
WHERE Duration > 3;

-- 37. Sort courses by duration
SELECT * FROM Courses
ORDER BY Duration DESC;

-- 38. Count courses
SELECT COUNT(*) AS Total_Courses
FROM Courses;

-- 39. Find maximum course duration
SELECT MAX(Duration) AS Maximum_Duration
FROM Courses;

-- 40. Find minimum course duration
SELECT MIN(Duration) AS Minimum_Duration
FROM Courses;


-- 41. INNER JOIN
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
INNER JOIN Courses
ON Students.Student_ID = Courses.Student_ID;

-- 42. LEFT JOIN
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
LEFT JOIN Courses
ON Students.Student_ID = Courses.Student_ID;

-- 43. Join with department
SELECT Students.Student_Name,
       Students.Department,
       Courses.Course_Name
FROM Students
INNER JOIN Courses
ON Students.Student_ID = Courses.Student_ID;

-- 44. Students enrolled in Python
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
INNER JOIN Courses
ON Students.Student_ID = Courses.Student_ID
WHERE Courses.Course_Name = 'Python';

-- 45. Students enrolled in courses of duration 3
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
INNER JOIN Courses
ON Students.Student_ID = Courses.Student_ID
WHERE Courses.Duration = 3;


-- 46. Students having marks above average
SELECT *
FROM Students
WHERE Marks > (
    SELECT AVG(Marks)
    FROM Students
);

-- 47. Student with highest marks
SELECT *
FROM Students
WHERE Marks = (
    SELECT MAX(Marks)
    FROM Students
);

-- 48. Students from CSE or ECE
SELECT * FROM Students
WHERE Department IN ('CSE', 'ECE');

-- 49. Students aged 19 or marks above 80
SELECT * FROM Students
WHERE Age = 19 OR Marks > 80;

-- 50. Final combined report
SELECT
    Students.Student_ID,
    Students.Student_Name,
    Students.Department,
    Students.Marks,
    Courses.Course_Name,
    Courses.Duration
FROM Students
INNER JOIN Courses
ON Students.Student_ID = Courses.Student_ID;