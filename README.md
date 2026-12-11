# Student Database Analysis (SQL)

A college database project that analyzes student performance, attendance, and course enrollment using SQL.

## Objective
Design a relational database for a college and answer real questions about how students are doing: who performs best, who is at risk, which courses are hardest, and how attendance relates to marks.

## Database Schema

| Table | Columns |
|-------|---------|
| **Students** | Student_ID (PK), Name, Gender, Age, Department, Year, City |
| **Courses** | Course_ID (PK), Course_Name, Faculty, Credits |
| **Enrollments** | Enrollment_ID (PK), Student_ID (FK), Course_ID (FK), Semester |
| **Marks** | Student_ID + Course_ID (composite PK), Internal, External, Total |
| **Attendance** | Student_ID + Course_ID (composite PK), Attendance_Percentage |

## Sample Data

| Table | Rows |
|-------|------|
| Students | 60 |
| Courses | 12 |
| Enrollments | 215 |
| Marks | 215 |
| Attendance | 215 |

Data is synthetic (randomly generated) and meant for practice only.

## Analysis Queries (18)

- Student counts by department, city, and gender
- Average marks per student, top 3 performers, course-wise and faculty-wise averages
- Pass/fail status and failures per course
- Attendance shortage list (below 75%) and department-wise attendance
- Attendance vs. marks comparison
- Enrollment per course, semester-wise enrollment, students taking multiple courses
- Department-wise ranking using `RANK()` window function
- At-risk students: high attendance but low marks

## How to Run

1. Install MySQL (or MySQL Workbench).
2. Open `Student_Database_Analysis.sql`.
3. Run the whole script. It creates the `student_db` database, tables, data, and queries.
4. Run each query in Section 4 individually to see results.

Works on MySQL 8+. For PostgreSQL, remove `CREATE DATABASE IF NOT EXISTS` / `USE` and create the database separately.

## Tools Used
SQL (MySQL), joins, aggregate functions, GROUP BY / HAVING, CASE, window functions.

## Author
Suhas
