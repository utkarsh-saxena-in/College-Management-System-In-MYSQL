# 🎓 College Management System | SQL Project

<p align="center">
  <strong>A Relational Database Management System built using MySQL</strong>
  <br>
  Database Design • SQL Queries • Joins • Aggregations • Data Analysis
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL%208.0-blue?logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Language-SQL-orange" />
  <img src="https://img.shields.io/badge/Level-Beginner%20to%20Intermediate-success" />
  <img src="https://img.shields.io/badge/Queries-60-purple" />
  <img src="https://img.shields.io/badge/Status-Completed-brightgreen" />
</p>

---

## 📌 Project Overview

The **College Management System** is a relational database project developed using **MySQL** to manage and analyze academic and administrative information within a college environment.

The project focuses on designing a structured database, establishing relationships between multiple tables, maintaining data integrity, and extracting meaningful information using SQL queries.

It simulates a simplified college management environment where student records, instructors, courses, enrollments, and payment transactions are stored and managed through a relational database.

Rather than focusing only on basic CRUD operations, this project emphasizes practical SQL problem-solving through **60 carefully structured SQL questions divided into four progressive difficulty levels**.

The questions cover everything from basic data retrieval to multi-table joins, aggregate analysis, subqueries, Common Table Expressions (CTEs), conditional logic, and window functions.

### 🎯 Project Objectives

- Design a relational database with multiple interconnected tables.
- Understand primary keys, foreign keys, and database constraints.
- Store and manage student, instructor, course, enrollment, and payment information.
- Practise SQL queries using realistic scenarios.
- Understand relationships between database tables.
- Perform data analysis using aggregate functions.
- Generate meaningful reports using multi-table joins.
- Solve progressively challenging SQL problems.
- Develop practical database management and analytical skills.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL 8.0+ | Relational database management |
| SQL | Database creation, manipulation and querying |
| MySQL Workbench | SQL development and database visualization |
| Git | Version control |
| GitHub | Project hosting and documentation |

---

## 🗄️ Database Architecture

The project contains **five relational tables**.

| Table | Description |
|---|---|
| `students` | Stores student information and admission details. |
| `instructors` | Stores instructor information, specialization and salary. |
| `courses` | Stores available courses, fees, duration and assigned instructors. |
| `enrollments` | Connects students with courses and stores enrollment information. |
| `payments` | Stores payment transactions associated with enrollments. |

### Database Relationships

1. **Students → Enrollments:** One student can have multiple enrollments.
2. **Courses → Enrollments:** One course can have multiple enrollments.
3. **Instructors → Courses:** One instructor can teach multiple courses.
4. **Enrollments → Payments:** One enrollment can have multiple payment records.

The `enrollments` table acts as a junction table between `students` and `courses`, implementing a many-to-many relationship.

### Database Schema

```text
                  INSTRUCTORS
                 ┌──────────────┐
                 │ instructor_id│ PK
                 │ name         │
                 │ email        │
                 │ specialization
                 │ salary       │
                 └──────┬───────┘
                        │ 1
                        │
                        │ M
                    COURSES
                 ┌──────────────┐
                 │ course_id    │ PK
                 │ course_name  │
                 │ course_fee   │
                 │ duration     │
                 │ instructor_id│ FK
                 └──────┬───────┘
                        │ 1
                        │
                        │ M
STUDENTS             ENROLLMENTS              PAYMENTS
┌─────────────┐     ┌──────────────┐       ┌──────────────┐
│ student_id  │ 1──M│ enrollment_id│ 1──M  │ payment_id   │
│ name        │     │ student_id   │       │ enrollment_id│
│ age         │     │ course_id    │       │ amount       │
│ email       │     │ enrollment_date       │ payment_date │
│ city        │     │ status       │       │ status       │
│ admission_date    └──────────────┘       │ method       │
└─────────────┘                            └──────────────┘
```

*PK = Primary Key | FK = Foreign Key*

---

## 📊 Sample Dataset

The database uses a manageable sample dataset to demonstrate different SQL operations.

| Dataset | Number of Records |
|---|---:|
| Students | 20 |
| Instructors | 4 |
| Courses | 6 |
| Enrollments | 20 |
| Payments | 12 |
| **Total** | **62** |

The sample records include:

- Students from different cities.
- Multiple courses with different fees and durations.
- Instructors with different specializations.
- Different enrollment statuses.
- Successful, pending, and failed payments.
- Different payment methods, including UPI, Cash, Card, and Bank Transfer.

The dataset is intentionally small enough to inspect manually while still supporting meaningful SQL queries.

---

# 🧠 SQL Practice: 60 Questions and Solutions

The project contains **60 SQL questions**, organized into four progressive levels.

Every question includes its SQL solution below it, so visitors can explore the problems and their answers directly in this README.

> **Note:** The solutions use MySQL 8.0+ syntax. The table and column names should match the database creation scripts in the repository.

---

<details>
<summary><strong>🟢 Level 1: Basic SQL Queries (15 Questions)</strong></summary>

### Focus Areas

`SELECT` • `WHERE` • `ORDER BY` • `DISTINCT` • `LIKE` • `BETWEEN` • `IN` • `LIMIT`

### Q1. Display all students.

```sql
SELECT *
FROM students;
```

### Q2. Find all students who belong to Dehradun.

```sql
SELECT *
FROM students
WHERE city = 'Dehradun';
```

### Q3. Display students whose age is greater than 19.

```sql
SELECT *
FROM students
WHERE age > 19;
```

### Q4. Display all courses costing more than ₹14,000.

```sql
SELECT *
FROM courses
WHERE course_fee > 14000;
```

### Q5. Display students in descending order of their admission date.

```sql
SELECT *
FROM students
ORDER BY admission_date DESC;
```

### Q6. Display only student names and email addresses.

```sql
SELECT student_name, email
FROM students;
```

### Q7. Find students whose age is exactly 20.

```sql
SELECT *
FROM students
WHERE age = 20;
```

### Q8. Find students who are from Dehradun or Delhi.

```sql
SELECT *
FROM students
WHERE city IN ('Dehradun', 'Delhi');
```

### Q9. Find courses whose fees are between ₹10,000 and ₹18,000.

```sql
SELECT *
FROM courses
WHERE course_fee BETWEEN 10000 AND 18000;
```

### Q10. Display all unique cities represented in the student table.

```sql
SELECT DISTINCT city
FROM students;
```

### Q11. Find students whose names start with the letter A.

```sql
SELECT *
FROM students
WHERE student_name LIKE 'A%';
```

### Q12. Find students whose email addresses contain Gmail.

```sql
SELECT *
FROM students
WHERE email LIKE '%gmail%';
```

### Q13. Display courses in ascending order of their fees.

```sql
SELECT *
FROM courses
ORDER BY course_fee ASC;
```

### Q14. Find courses that have a duration of three months.

```sql
SELECT *
FROM courses
WHERE duration = 3;
```

### Q15. Display the five most recently admitted students.

```sql
SELECT *
FROM students
ORDER BY admission_date DESC
LIMIT 5;
```

### Learning Outcome

Developed a foundation in retrieving, filtering, sorting, and selecting specific information from relational database tables.

</details>

---

<details>
<summary><strong>🔵 Level 2: SQL Joins (15 Questions)</strong></summary>

### Focus Areas

`INNER JOIN` • `LEFT JOIN` • Multiple-table joins • Table aliases • Foreign keys • NULL handling

### Q1. Display student names along with their enrolled course names.

```sql
SELECT
    s.student_name,
    c.course_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id;
```

### Q2. Display course names with their instructor names.

```sql
SELECT
    c.course_name,
    i.instructor_name
FROM courses c
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id;
```

### Q3. Display student names, course names and enrollment statuses.

```sql
SELECT
    s.student_name,
    c.course_name,
    e.status
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id;
```

### Q4. Display all students and their payment details, including students without payment records.

```sql
SELECT
    s.student_name,
    p.payment_id,
    p.amount,
    p.payment_status,
    p.payment_method
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
LEFT JOIN payments p
    ON e.enrollment_id = p.enrollment_id;
```

### Q5. Display every course and its total number of enrollments, including courses with zero enrollments.

```sql
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
```

### Q6. Display instructor names and the courses they teach.

```sql
SELECT
    i.instructor_name,
    c.course_name
FROM instructors i
INNER JOIN courses c
    ON i.instructor_id = c.instructor_id;
```

### Q7. Display students enrolled in Machine Learning.

```sql
SELECT
    s.student_name,
    c.course_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id
WHERE c.course_name = 'Machine Learning';
```

### Q8. Display students and their successful payment amounts.

```sql
SELECT
    s.student_name,
    p.amount
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Successful';
```

### Q9. Display all students who have no enrollment.

```sql
SELECT
    s.student_id,
    s.student_name
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;
```

### Q10. Display all courses taught by instructors specializing in Data Science.

```sql
SELECT
    c.course_name,
    i.instructor_name,
    i.specialization
FROM courses c
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id
WHERE i.specialization = 'Data Science';
```

### Q11. Display each payment with the corresponding student name and course name.

```sql
SELECT
    p.payment_id,
    s.student_name,
    c.course_name,
    p.amount,
    p.payment_status
FROM payments p
INNER JOIN enrollments e
    ON p.enrollment_id = e.enrollment_id
INNER JOIN students s
    ON e.student_id = s.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id;
```

### Q12. Display students enrolled after 15 February 2026, along with their course names.

```sql
SELECT
    s.student_name,
    c.course_name,
    e.enrollment_date
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id
WHERE e.enrollment_date > '2026-02-15';
```

### Q13. Display each course with its instructor's specialization.

```sql
SELECT
    c.course_name,
    i.specialization
FROM courses c
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id;
```

### Q14. Display students who have at least one pending payment.

```sql
SELECT DISTINCT
    s.student_id,
    s.student_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Pending';
```

### Q15. Display the students, courses, instructors and enrollment statuses in one report.

```sql
SELECT
    s.student_name,
    c.course_name,
    i.instructor_name,
    e.status AS enrollment_status
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id;
```

### Learning Outcome

Understood how relational database tables connect through primary and foreign keys, and how JOIN operations combine information from multiple tables.

Also gained experience using table aliases to write cleaner and more readable SQL queries.

</details>

---

<details>
<summary><strong>🟣 Level 3: Aggregate Functions and Grouping (15 Questions)</strong></summary>

### Focus Areas

`COUNT()` • `SUM()` • `AVG()` • `MIN()` • `MAX()` • `GROUP BY` • `HAVING` • `COALESCE()` • `CASE`

### Q1. Count the total number of students.

```sql
SELECT COUNT(*) AS total_students
FROM students;
```

### Q2. Calculate the average instructor salary.

```sql
SELECT AVG(salary) AS average_salary
FROM instructors;
```

### Q3. Calculate the total amount received through successful payments.

```sql
SELECT SUM(amount) AS total_amount_received
FROM payments
WHERE payment_status = 'Successful';
```

### Q4. Count the number of enrollments in each course.

```sql
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
```

### Q5. Find courses with more than two enrollments.

```sql
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
INNER JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.enrollment_id) > 2;
```

### Q6. Find the highest course fee.

```sql
SELECT MAX(course_fee) AS highest_course_fee
FROM courses;
```

### Q7. Find the lowest course fee.

```sql
SELECT MIN(course_fee) AS lowest_course_fee
FROM courses;
```

### Q8. Calculate the total salary paid to all instructors.

```sql
SELECT SUM(salary) AS total_instructor_salary
FROM instructors;
```

### Q9. Count the number of students in each city.

```sql
SELECT
    city,
    COUNT(student_id) AS total_students
FROM students
GROUP BY city;
```

### Q10. Calculate the average course fee.

```sql
SELECT AVG(course_fee) AS average_course_fee
FROM courses;
```

### Q11. Count successful, pending and failed payments separately.

```sql
SELECT
    COUNT(CASE WHEN payment_status = 'Successful' THEN 1 END)
        AS successful_payments,
    COUNT(CASE WHEN payment_status = 'Pending' THEN 1 END)
        AS pending_payments,
    COUNT(CASE WHEN payment_status = 'Failed' THEN 1 END)
        AS failed_payments
FROM payments;
```

### Q12. Calculate the total amount collected through each payment method.

```sql
SELECT
    payment_method,
    SUM(amount) AS total_amount_collected
FROM payments
WHERE payment_status = 'Successful'
GROUP BY payment_method;
```

### Q13. Find instructors whose average assigned course fee is greater than ₹15,000.

```sql
SELECT
    i.instructor_name,
    AVG(c.course_fee) AS average_course_fee
FROM instructors i
INNER JOIN courses c
    ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.instructor_name
HAVING AVG(c.course_fee) > 15000;
```

### Q14. Calculate the successful payment amount for every student.

```sql
SELECT
    s.student_id,
    s.student_name,
    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Successful'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS total_successful_payment
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
LEFT JOIN payments p
    ON e.enrollment_id = p.enrollment_id
GROUP BY s.student_id, s.student_name;
```

### Q15. Find courses with total successful payments greater than ₹20,000.

```sql
SELECT
    c.course_name,
    SUM(p.amount) AS total_successful_payments
FROM courses c
INNER JOIN enrollments e
    ON c.course_id = e.course_id
INNER JOIN payments p
    ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Successful'
GROUP BY c.course_id, c.course_name
HAVING SUM(p.amount) > 20000;
```

### Learning Outcome

Learned to summarize records, group information into meaningful categories, calculate totals and averages, and filter aggregated results using HAVING.

</details>

---

<details>
<summary><strong>🔴 Level 4: Intermediate SQL and Analytical Queries (15 Questions)</strong></summary>

### Focus Areas

Subqueries • Nested queries • `EXISTS` • `NOT EXISTS` • CTEs • `CASE` • Window Functions • `RANK()` • `DENSE_RANK()` • `ROW_NUMBER()`

### Q1. Find students who have enrolled in more than one course.

```sql
SELECT
    s.student_id,
    s.student_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.enrollment_id) > 1;
```

### Q2. Find courses whose fees are higher than the average course fee.

```sql
SELECT
    course_name,
    course_fee
FROM courses
WHERE course_fee > (
    SELECT AVG(course_fee)
    FROM courses
);
```

### Q3. Find students who have never made a successful payment.

```sql
SELECT
    s.student_id,
    s.student_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    INNER JOIN payments p
        ON e.enrollment_id = p.enrollment_id
    WHERE e.student_id = s.student_id
      AND p.payment_status = 'Successful'
);
```

### Q4. Find the instructor who teaches the highest number of courses.

```sql
SELECT
    i.instructor_id,
    i.instructor_name,
    COUNT(c.course_id) AS total_courses
FROM instructors i
INNER JOIN courses c
    ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.instructor_name
ORDER BY total_courses DESC
LIMIT 1;
```

### Q5. Find the second-highest course fee.

```sql
SELECT MAX(course_fee) AS second_highest_fee
FROM courses
WHERE course_fee < (
    SELECT MAX(course_fee)
    FROM courses
);
```

### Q6. Find students enrolled in the same course as student ID 1.

```sql
SELECT DISTINCT
    s.student_id,
    s.student_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.course_id IN (
    SELECT course_id
    FROM enrollments
    WHERE student_id = 1
)
AND s.student_id <> 1;
```

### Q7. Categorize courses based on their fees.

```sql
SELECT
    course_name,
    course_fee,
    CASE
        WHEN course_fee <= 10000 THEN 'Budget'
        WHEN course_fee <= 15000 THEN 'Standard'
        ELSE 'Premium'
    END AS fee_category
FROM courses;
```

### Q8. Find students whose total successful payments are greater than ₹15,000.

```sql
SELECT
    s.student_id,
    s.student_name,
    SUM(p.amount) AS total_successful_payment
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Successful'
GROUP BY s.student_id, s.student_name
HAVING SUM(p.amount) > 15000;
```

### Q9. Display the total number of enrollments and rank courses from highest to lowest enrollment count.

```sql
WITH CourseEnrollment AS (
    SELECT
        c.course_id,
        c.course_name,
        COUNT(e.enrollment_id) AS total_enrollments
    FROM courses c
    LEFT JOIN enrollments e
        ON c.course_id = e.course_id
    GROUP BY c.course_id, c.course_name
)
SELECT
    course_name,
    total_enrollments,
    RANK() OVER (
        ORDER BY total_enrollments DESC
    ) AS course_rank
FROM CourseEnrollment;
```

### Q10. Find the most expensive course taught by each instructor.

```sql
WITH RankedCourses AS (
    SELECT
        i.instructor_name,
        c.course_name,
        c.course_fee,
        RANK() OVER (
            PARTITION BY i.instructor_id
            ORDER BY c.course_fee DESC
        ) AS course_rank
    FROM instructors i
    INNER JOIN courses c
        ON i.instructor_id = c.instructor_id
)
SELECT
    instructor_name,
    course_name,
    course_fee
FROM RankedCourses
WHERE course_rank = 1;
```

### Q11. Find students whose age is greater than the average student age.

```sql
SELECT
    student_id,
    student_name,
    age
FROM students
WHERE age > (
    SELECT AVG(age)
    FROM students
);
```

### Q12. Find the percentage of successful payments out of all payment records.

```sql
SELECT
    ROUND(
        COUNT(CASE
            WHEN payment_status = 'Successful' THEN 1
        END) * 100.0 / COUNT(*),
        2
    ) AS successful_payment_percentage
FROM payments;
```

### Q13. Find the total number of successful, pending and failed payments for every course.

```sql
SELECT
    c.course_name,
    COUNT(CASE
        WHEN p.payment_status = 'Successful' THEN 1
    END) AS successful_payments,
    COUNT(CASE
        WHEN p.payment_status = 'Pending' THEN 1
    END) AS pending_payments,
    COUNT(CASE
        WHEN p.payment_status = 'Failed' THEN 1
    END) AS failed_payments
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
LEFT JOIN payments p
    ON e.enrollment_id = p.enrollment_id
GROUP BY c.course_id, c.course_name;
```

### Q14. Find the top three students based on their total successful payment amount.

```sql
WITH StudentPayments AS (
    SELECT
        s.student_id,
        s.student_name,
        SUM(p.amount) AS total_successful_payment
    FROM students s
    INNER JOIN enrollments e
        ON s.student_id = e.student_id
    INNER JOIN payments p
        ON e.enrollment_id = p.enrollment_id
    WHERE p.payment_status = 'Successful'
    GROUP BY s.student_id, s.student_name
),
RankedStudents AS (
    SELECT
        student_id,
        student_name,
        total_successful_payment,
        DENSE_RANK() OVER (
            ORDER BY total_successful_payment DESC
        ) AS payment_rank
    FROM StudentPayments
)
SELECT
    student_id,
    student_name,
    total_successful_payment,
    payment_rank
FROM RankedStudents
WHERE payment_rank <= 3;
```

### Q15. Generate a course-wise report showing instructor name, enrollment count and successful payment amount.

```sql
WITH EnrollmentSummary AS (
    SELECT
        course_id,
        COUNT(*) AS total_enrollments
    FROM enrollments
    GROUP BY course_id
),
PaymentSummary AS (
    SELECT
        e.course_id,
        SUM(
            CASE
                WHEN p.payment_status = 'Successful'
                THEN p.amount
                ELSE 0
            END
        ) AS successful_payment_amount
    FROM enrollments e
    LEFT JOIN payments p
        ON e.enrollment_id = p.enrollment_id
    GROUP BY e.course_id
)
SELECT
    c.course_name,
    i.instructor_name,
    COALESCE(es.total_enrollments, 0) AS total_enrollments,
    COALESCE(ps.successful_payment_amount, 0)
        AS successful_payment_amount
FROM courses c
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id
LEFT JOIN EnrollmentSummary es
    ON c.course_id = es.course_id
LEFT JOIN PaymentSummary ps
    ON c.course_id = ps.course_id;
```

### Learning Outcome

Developed the ability to write advanced SQL queries, use nested queries, perform conditional calculations, rank records, and generate analytical reports.

</details>

---

## 📈 Skills Demonstrated

| Category | Concepts |
|---|---|
| Database Design | Tables, relationships, primary keys, foreign keys |
| Constraints | NOT NULL, UNIQUE, CHECK, ENUM |
| Data Retrieval | SELECT, WHERE, DISTINCT |
| Filtering | IN, BETWEEN, LIKE |
| Sorting | ORDER BY, LIMIT |
| Joins | INNER JOIN, LEFT JOIN |
| Aggregation | COUNT, SUM, AVG, MIN, MAX |
| Grouping | GROUP BY, HAVING |
| Conditional Logic | CASE, COALESCE |
| Subqueries | Nested SELECT, correlated subqueries |
| Advanced Filtering | EXISTS, NOT EXISTS |
| Query Organization | CTEs |
| Window Functions | RANK, DENSE_RANK, ROW_NUMBER |
| Data Analysis | Ranking, percentages, financial summaries |

---

## 🚀 Getting Started

Follow these steps to run the project locally.

### Prerequisites

- MySQL Server 8.0 or later.
- MySQL Workbench.
- Git (optional, for cloning the repository).

### 1. Clone the Repository

```bash
git clone https://github.com/utkarsh-saxena-in/college-management-system-sql.git
```

Navigate to the project directory:

```bash
cd college-management-system-sql
```

### 2. Open MySQL Workbench

Connect to your local MySQL server.

### 3. Create the Database

Run:

```sql
CREATE DATABASE college_management;

USE college_management;
```

### 4. Create the Tables

Execute:

```text
sql/02_create_tables.sql
```

This creates the five relational tables.

### 5. Insert Sample Data

Execute:

```text
sql/03_insert_sample_data.sql
```

This populates the database with the sample records.

### 6. Run the SQL Practice Levels

Execute the following files individually:

```text
sql/level_1_basic_queries.sql
sql/level_2_joins.sql
sql/level_3_aggregations.sql
sql/level_4_intermediate_queries.sql
```

Each file contains 15 questions followed by their SQL solutions.

**Important:** Execute the database creation, table creation, and sample data scripts before running the level files.

The questions and solutions are also included in this README, so visitors can explore the project without opening the individual SQL files.

---

## 💡 Key Challenges and Learnings

During the development of this project, I worked through several practical SQL challenges.

### 1. Understanding Table Relationships

Working with multiple related tables required understanding how primary keys and foreign keys connect records.

Using table aliases such as `s`, `e`, `c`, and `i` made queries shorter and easier to read.

### 2. Working with Multiple JOIN Operations

Combining information from students, enrollments, courses, instructors, and payments required understanding how multiple JOIN operations work together.

### 3. Understanding LEFT JOIN

One important learning experience was retrieving all records from a primary table even when matching records did not exist in another table.

This helped me understand how NULL values appear in joined results.

### 4. Understanding GROUP BY and HAVING

I learned the difference between filtering individual records using WHERE and filtering grouped results using HAVING.

### 5. Working with Subqueries

Subqueries helped solve problems involving average values, second-highest values, and comparisons against other records.

### 6. Learning Table Aliases

While writing JOIN queries, I encountered a spelling-related issue and learned how aliases simplify references to tables and their columns.

For example:

```sql
SELECT s.student_name
FROM students s;
```

Here, `s` is an alias for the `students` table.

### 7. Exploring Window Functions

Working with ranking functions introduced me to analytical SQL operations such as ranking courses based on enrollment counts.

---

## 🔍 Database Integrity and Testing

The database uses constraints to maintain data consistency.

Examples include:

- Primary keys to uniquely identify records.
- Foreign keys to maintain relationships between tables.
- UNIQUE constraints to prevent duplicate email addresses.
- NOT NULL constraints for required fields.
- CHECK constraints to validate values such as age, salary, and payment amount.

These constraints help prevent invalid records from entering the database.

---

## 📂 Repository Structure

```text
college-management-system-sql/
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   ├── level_1_basic_queries.sql
│   ├── level_2_joins.sql
│   ├── level_3_aggregations.sql
│   └── level_4_intermediate_queries.sql
│
├── README.md
└── .gitignore
```

---

## 🔮 Future Improvements

The current project focuses on database design and SQL querying. It can be extended with additional functionality in the future.

Potential improvements include:

- Add a marks and grades management module.
- Add attendance tracking.
- Introduce additional student academic records.
- Build a Python-based interface using MySQL connectivity.
- Generate automated student and payment reports.
- Develop a dashboard using Streamlit.
- Add more realistic and larger datasets.

These improvements can turn the database into a more complete college management application.

---

## 🎓 What This Project Represents

This project is part of my journey toward developing strong programming, database management, and data analysis skills.

It helped me move beyond learning SQL syntax and start applying SQL to a structured, practical database scenario.

Through its four levels and 60 questions, I practised progressively more complex database operations while learning how to organize, retrieve, combine, and analyze relational data.

**The goal was not simply to write queries, but to understand how relational databases work and how SQL can be used to extract useful information from them.**

---

## 👨‍💻 Author

**Utkarsh Saxena**

B.Tech Student | Data Science & Artificial Intelligence

Interested in:

- Artificial Intelligence
- Data Science
- Machine Learning
- Python Development
- Database Management
- Software Engineering

### Connect With Me

- GitHub: [utkarsh-saxena-in](https://github.com/utkarsh-saxena-in)
- LinkedIn: [Utkarsh Saxena](https://www.linkedin.com/in/utkarsh-saxena-in/)

---

<p align="center">
  <strong>Built with curiosity, consistency, and SQL. 🚀</strong>
</p>