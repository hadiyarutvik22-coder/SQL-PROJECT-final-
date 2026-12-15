[README.md](https://github.com/user-attachments/files/36361971/README.md)
# 🎓 University Course Management System (SQL)

A database project for managing university departments, students, courses, instructors, and student course enrollments.

## 📌 Project Overview

This project is designed around five main tables:

- **Departments** – stores department IDs and department names.
- **Students** – stores student details and enrollment dates.
- **Courses** – stores course names, department links, and credit values.
- **Instructors** – stores instructor details, department links, and salary values.
- **Enrollments** – connects students with the courses they take.

## 🧰 Technologies

- MySQL / SQL
- CSV data file

## 📁 Project Files

```text
University_Course_Management/
├── database.sql
├── 1(2).csv
├── README.md
└── screenshots/
    ├── 01_sql_project_overview.png
    └── 02_course_csv_preview.png
```

## 🖼️ Screenshots

### 1. SQL Project Overview

![SQL project overview](screenshots/01_sql_project_overview.png)

### 2. Course CSV Data Preview

![Course CSV preview](screenshots/02_course_csv_preview.png)

> These are designed project-preview images. The CSV preview reflects the uploaded CSV data. They are not genuine screenshots captured from a running MySQL session.

## ▶️ How to Open the Project

1. Open **MySQL Workbench**.
2. Open the SQL file `university_course_management _new.sql`.
3. Create/select the database named `UniversityCourseManagement`.
4. Review and correct the SQL statements before running the full script.
5. Execute the corrected script and inspect the table data using `SELECT` queries.

## ⚠️ Important SQL File Check

The uploaded SQL script currently contains naming and syntax inconsistencies, so it should **not be described as successfully executed yet**. Examples include:

- Table definitions use names such as `Dep_ID`, `Stu_ID`, and `Course_ID`, while later statements refer to `DepartmentID`, `StudentID`, and `CourseID`.
- The instructor foreign key refers to `DepartmentID`, although the table column is named `Dep_ID`.
- The enrollment table contains `int not nullL` and references column names that do not match its declared columns.
- Several `INSERT`, `UPDATE`, `DELETE`, and `SELECT` statements use column names that differ from the table definitions.

Fix these mismatches consistently before running the script. The README and preview images document the supplied project; they do not certify that the original SQL script runs without errors.

## 📊 CSV Data Included

The uploaded `1(2).csv` file contains the following course record:

| Course_ID | Course_Name | Dep_ID | Credits |
|---:|---|---:|---:|
| 106 | Physics Basics | 3 | 3 |

## 🎯 Learning Objectives

- Create relational database tables.
- Define primary keys and foreign keys.
- Insert, update, and delete records.
- Retrieve data with `SELECT`.
- Practice filtering, joins, grouping, aggregate functions, and subqueries.

---

**Project:** University Course Management System  
**Format:** SQL + CSV  
