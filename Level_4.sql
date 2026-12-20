USE college_management;

/* Level 4:- 

Focus: subqueries, EXISTS, NOT EXISTS, CTEs, CASE, window functions and analytical queries.



Q1. Find students who have enrolled in more than one course.
Q2. Find courses whose fees are higher than the average course fee.
Q3. Find students who have never made a successful payment.
Q4. Find the instructor who teaches the highest number of courses.
Q5. Find the second-highest course fee.
Q6. Find students enrolled in the same course as student ID 1.
Q7. Categorize courses based on their fees.
Q8. Find students whose total successful payments are greater than ₹15,000.
Q9. Display the total number of enrollments and rank courses from highest to lowest enrollment count.
Q10. Find the most expensive course taught by each instructor.
Q11. Find students whose age is greater than the average student age.
Q12. Find the percentage of successful payments out of all payment records.
Q13. Find the total number of successful, pending and failed payments for every course.
Q14. Find the top three students based on their total successful payment amount.
Q15. Generate a course-wise report showing instructor name, enrollment count and successful payment amount.

*/


/* ------------ ANSWERS BEGIN FROM HERE: ------------ */


/* ------------ ANSWER 1: ------------ */
SELECT s.student_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.course_id) > 1;


/* ------------ ANSWER 2: ------------ */
SELECT c.course_name
FROM courses c
WHERE c.course_fee > (
    SELECT AVG(course_fee)
    FROM courses
);


/* ------------ ANSWER 3: ------------ */
SELECT s.student_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    INNER JOIN payments p
        ON p.enrollment_id = e.enrollment_id
    WHERE e.student_id = s.student_id
      AND p.payment_status = 'Successful'
);


/* ------------ ANSWER 4: ------------ */
SELECT
    i.instructor_name,
    COUNT(c.course_id) AS total_courses
FROM instructors i
INNER JOIN courses c
    ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.instructor_name
ORDER BY total_courses DESC
LIMIT 1;


/* ------------ ANSWER 5: ------------ */
SELECT MAX(course_fee) AS second_highest_fee
FROM courses
WHERE course_fee < (
    SELECT MAX(course_fee)
    FROM courses
);


/* ------------ ANSWER 6: ------------ */
SELECT DISTINCT s.student_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.course_id IN (
    SELECT course_id
    FROM enrollments
    WHERE student_id = 1
)
  AND s.student_id != 1;


/* ------------ ANSWER 7: ------------ */
SELECT
    course_name,
    course_fee,
    CASE
        WHEN course_fee >= 20000 THEN 'Expensive'
        WHEN course_fee >= 10000 THEN 'Moderate'
        ELSE 'Affordable'
    END AS fee_category
FROM courses;


/* ------------ ANSWER 8: ------------ */
SELECT
    s.student_name,
    SUM(p.amount) AS total_paid
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON p.enrollment_id = e.enrollment_id
WHERE p.payment_status = 'Successful'
GROUP BY s.student_id, s.student_name
HAVING SUM(p.amount) > 15000;


/* ------------ ANSWER 9: ------------ */
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments,
    RANK() OVER (ORDER BY COUNT(e.enrollment_id) DESC) AS course_rank
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;


/* ------------ ANSWER 10: ------------ */
SELECT
    i.instructor_name,
    c.course_name,
    c.course_fee
FROM instructors i
INNER JOIN courses c
    ON i.instructor_id = c.instructor_id
WHERE c.course_fee = (
    SELECT MAX(c2.course_fee)
    FROM courses c2
    WHERE c2.instructor_id = i.instructor_id
);


/* ------------ ANSWER 11: ------------ */
SELECT
    student_name,
    age
FROM students
WHERE age > (
    SELECT AVG(age)
    FROM students
);


/* ------------ ANSWER 12: ------------ */
SELECT
    ROUND(
        (SUM(CASE WHEN payment_status = 'Successful' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS successful_percentage
FROM payments;


/* ------------ ANSWER 13: ------------ */
SELECT
    c.course_name,
    SUM(CASE WHEN p.payment_status = 'Successful' THEN 1 ELSE 0 END) AS successful_payments,
    SUM(CASE WHEN p.payment_status = 'Pending' THEN 1 ELSE 0 END) AS pending_payments,
    SUM(CASE WHEN p.payment_status = 'Failed' THEN 1 ELSE 0 END) AS failed_payments
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
LEFT JOIN payments p
    ON p.enrollment_id = e.enrollment_id
GROUP BY c.course_id, c.course_name;


/* ------------ ANSWER 14: ------------ */
SELECT
    s.student_name,
    SUM(p.amount) AS total_paid
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON p.enrollment_id = e.enrollment_id
WHERE p.payment_status = 'Successful'
GROUP BY s.student_id, s.student_name
ORDER BY total_paid DESC
LIMIT 3;


/* ------------ ANSWER 15: ------------ */
SELECT
    c.course_name,
    i.instructor_name,
    COUNT(DISTINCT e.enrollment_id) AS enrollment_count,
    COALESCE(SUM(CASE WHEN p.payment_status = 'Successful' THEN p.amount ELSE 0 END), 0) AS successful_amount
FROM courses c
LEFT JOIN instructors i
    ON c.instructor_id = i.instructor_id
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
LEFT JOIN payments p
    ON p.enrollment_id = e.enrollment_id
GROUP BY c.course_id, c.course_name, i.instructor_name;