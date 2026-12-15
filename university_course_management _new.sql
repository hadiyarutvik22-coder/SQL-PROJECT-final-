Use UniversityCourseManagement;

Create Table Departments (
    Dep_ID int primary key,
    Dep_Name varchar(100) not null unique
);

Create table Students (
    Stu_ID int primary key,
    First_Name varchar(50) not null,
    Last_Name varchar(50) not null,
    Email varchar(120) not null unique,
    Birth_Date Date,
    Enrollment_Date Date not null
);

Create table Courses (
    Course_ID int primary key,
    Course_Name varchar(120) not null,
    Dep_ID int not null,
    Credits int not null,
    Constraint fk_courses_department
        foreign key (Dep_ID) references Departments(Dep_ID)
);        


Create table Instructors (
    Ins_ID INT primary key,
    First_Name varchar(50) not null,
    Last_Name varchar(50) not null,
    Email varchar(120) not null unique,
    Dep_ID int not null,
    Salary Decimal(10,2) not null default 0.00,
    constraint fk_instructors_department
        foreign key(DepartmentID) references Departments(Dep_ID)
);

Create table Enrollments (
    Enr_ID int not null,
    Stu_ID int not null,
    Course_ID int not nullL,
    Enr_Date date not null,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    CONSTRAINT uq_student_course UNIQUE (StudentID, CourseID)
);


INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Aarav', 'Patel', 'aarav.patel@email.com', '2002-03-10', '2023-07-15'),
(4, 'Diya', 'Shah', 'diya.shah@email.com', '2001-11-20', '2020-08-01'),
(5, 'Ravi', 'Mehta', 'ravi.mehta@email.com', '2000-06-05', '2019-08-01'),
(6, 'Mira', 'Desai', 'mira.desai@email.com', '2003-02-14', '2024-08-01');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Database Systems', 1, 3),
(104, 'Calculus', 2, 4),
(105, 'Computer Networks', 1, 3);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 65000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 62000.00),
(3, 'Neha', 'Patel', 'neha.patel@univ.com', 1, 72000.00);

INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 1, 103, '2022-08-05'),
(4, 2, 101, '2021-08-05'),
(5, 3, 101, '2023-07-15'),
(6, 3, 102, '2023-07-16'),
(7, 4, 103, '2020-08-01'),
(8, 5, 104, '2019-08-01'),
(9, 6, 105, '2024-08-01');


INSERT INTO Departments VALUES (3, 'Physics');
INSERT INTO Students VALUES
(7, 'Test', 'Student', 'test.student@univ.com', '2004-04-04', '2025-08-01');
INSERT INTO Courses VALUES (106, 'Physics Basics', 3, 3);
INSERT INTO Instructors VALUES
(4, 'Test', 'Teacher', 'test.teacher@univ.com', 3, 50000.00);
INSERT INTO Enrollments VALUES (10, 7, 106, '2025-08-01');


SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;


UPDATE Students SET LastName = 'Patel' WHERE StudentID = 7;
UPDATE Courses SET Credits = 4 WHERE CourseID = 106;
UPDATE Instructors SET Salary = 52000.00 WHERE InstructorID = 4;
UPDATE Enrollments SET EnrollmentDate = '2025-08-05' WHERE EnrollmentID = 10;
UPDATE Departments SET DepartmentName = 'Applied Physics' WHERE DepartmentID = 3;


DELETE FROM Enrollments WHERE EnrollmentID = 10;
DELETE FROM Instructors WHERE InstructorID = 4;
DELETE FROM Courses WHERE CourseID = 106;
DELETE FROM Students WHERE StudentID = 7;
DELETE FROM Departments WHERE DepartmentID = 3;


SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';


SELECT c.CourseID, c.CourseName, c.DepartmentID, c.Credits
FROM Courses AS c
JOIN Departments AS d ON d.DepartmentID = c.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseID
LIMIT 5;


SELECT c.CourseID, c.CourseName, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Courses AS c
JOIN Enrollments AS e ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;


SELECT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e ON e.StudentID = s.StudentID
JOIN Courses AS c ON c.CourseID = e.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e ON e.StudentID = s.StudentID
JOIN Courses AS c ON c.CourseID = e.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');


SELECT AVG(Credits) AS AverageCredits
FROM Courses;


SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors AS i
JOIN Departments AS d ON d.DepartmentID = i.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


SELECT d.DepartmentID, d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS EnrolledStudentCount
FROM Departments AS d
LEFT JOIN Courses AS c ON c.DepartmentID = d.DepartmentID
LEFT JOIN Enrollments AS e ON e.CourseID = c.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;


SELECT s.StudentID, s.FirstName, s.LastName, c.CourseID, c.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e ON e.StudentID = s.StudentID
INNER JOIN Courses AS c ON c.CourseID = e.CourseID
ORDER BY s.StudentID, c.CourseID;


SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students AS s
LEFT JOIN Enrollments AS e ON e.StudentID = s.StudentID
LEFT JOIN Courses AS c ON c.CourseID = e.CourseID
ORDER BY s.StudentID, c.CourseName;


SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e ON e.StudentID = s.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);

SELECT StudentID, FirstName, LastName,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;


SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors;


SELECT c.CourseID, c.CourseName,
       COUNT(e.EnrollmentID) AS CourseEnrollmentCount,
       SUM(COUNT(e.EnrollmentID)) OVER (
           ORDER BY c.CourseID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotal
FROM Courses AS c
LEFT JOIN Enrollments AS e ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY c.CourseID;


SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate <= DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
               THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;


