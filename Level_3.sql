USE college_management;

/* Level 3:- 

Focus: COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING and conditional aggregation.



Q1. Count the total number of students.
Q2. Calculate the average instructor salary.
Q3. Calculate the total amount received through successful payments.
Q4. Count the number of enrollments in each course.
Q5. Find courses with more than two enrollments.
Q6. Find the highest course fee.
Q7. Find the lowest course fee.
Q8. Calculate the total salary paid to all instructors.
Q9. Count the number of students in each city.
Q10. Calculate the average course fee.
Q11. Count successful, pending and failed payments separately.
Q12. Calculate the total amount collected through each payment method.
Q13. Find instructors whose average assigned course fee is greater than ₹15,000.
Q14. Calculate the successful payment amount for every student.
Q15. Find courses with total successful payments greater than ₹20,000. */



/* ------------ ANSWERS BEGIN FROM HERE: ------------ */


/* ------------ ANSWER 1: ------------ */
SELECT COUNT(*) AS total_students FROM students;

/* ------------ ANSWER 2: ------------ */
SELECT AVG(salary) AS avg_instructor_salary FROM instructors;

/* ------------ ANSWER 3: ------------ */
SELECT SUM(amount) AS total_amount FROM payments WHERE payment_status = "Successful";

/* ------------ ANSWER 4: ------------ */
SELECT course_id, COUNT(*) AS total_enrollments FROM enrollments
GROUP BY course_id;

/* ------------ ANSWER 5: ------------ */
SELECT course_id FROM enrollments GROUP BY course_id 
HAVING COUNT(*) > 2;

/* ------------ ANSWER 6: ------------ */
SELECT MAX(course_fee) AS highest_course_fee FROM courses;

/* ------------ ANSWER 7: ------------ */
SELECT MIN(course_fee) AS lowest_course_fee FROM courses;

/* ------------ ANSWER 8: ------------ */
SELECT SUM(salary) AS total_paid_to_instructors FROM instructors;

/* ------------ ANSWER 9: ------------ */
SELECT COUNT(student_id) FROM students GROUP BY city;

/* ------------ ANSWER 10: ------------ */
SELECT AVG(course_fee) AS average_course_fee FROM courses;

/* ------------ ANSWER 11: ------------ */
SELECT payment_status, COUNT(payment_status) AS total_payments FROM payments GROUP BY payment_status;

/* ------------ ANSWER 12: ------------ */
SELECT payment_method, SUM(amount) AS total_amount_collected FROM payments GROUP BY payment_method;

/* ------------ ANSWER 13: ------------ */
SELECT i.instructor_name
FROM instructors i
INNER JOIN courses c
    ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id
HAVING AVG(course_fee) > 15000;

/* ------------ ANSWER 14: ------------ */
SELECT s.student_name, COALESCE(SUM(p.amount), 0) AS total_paid
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN payments p ON e.enrollment_id = p.enrollment_id AND p.payment_status = 'Successful'
GROUP BY s.student_id, s.student_name;

/* ------------ ANSWER 15: ------------ */
SELECT c.course_name, SUM(p.amount) AS total_paid
FROM courses c
INNER JOIN enrollments e
    ON c.course_id = e.course_id
INNER JOIN payments p
    ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Successful'
GROUP BY c.course_id, c.course_name
HAVING SUM(p.amount) > 20000;