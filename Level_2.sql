USE college_management

/* Level 2:- 

Focus: INNER JOIN, LEFT JOIN, multiple-table joins and table relationships.



Q1. Display student names along with their enrolled course names.
Q2. Display course names with their instructor names.
Q3. Display student names, course names and enrollment statuses.
Q4. Display all students and their payment details, including students without payment records.
Q5. Display every course and its total number of enrollments, including courses with zero enrollments.
Q6. Display instructor names and the courses they teach.
Q7. Display students enrolled in Machine Learning.
Q8. Display students and their successful payment amounts.
Q9. Display all students who have no enrollment.
Q10. Display all courses taught by instructors specializing in Data Science.
Q11. Display each payment with the corresponding student name and course name.
Q12. Display students enrolled after 15 February 2026, along with their course names.
Q13. Display each course with its instructor's specialization.
Q14. Display students who have at least one pending payment.
Q15. Display the students, courses, instructors and enrollment statuses in one report. */


/*  ------------ ANSWERS BEGIN FROM HERE: ------------  */


/*  ------------ ANSWER 1: ------------  */
SELECT students.student_name, courses.course_name
FROM students
JOIN enrollments ON enrollments.student_id = students.student_id
JOIN courses ON courses.course_id = enrollments.course_id;

/*  ------------ ANSWERS 2: ------------  */
SELECT courses.course_name,instructors.instructor_name
FROM courses
INNER JOIN instructors
ON courses.instructor_id = instructors.instructor_id;

/*  ------------ ANSWER 3: ------------  */
SELECT students.student_name, courses.course_name, enrollments.enrollment_status
FROM students
INNER JOIN enrollments
ON students.student_id = enrollments.student_id
INNER JOIN courses
ON enrollments.course_id = courses.course_id;


-- HAD SOME PROBLEM IN THE LAST QUESTION WHICH WAS SPELLING ERROR, BUT EVENTUALLY I CAME TO KNEW ABOUT SHORT FORM IN JOINTS AS: s.student_id --


/*  ------------ ANSWER 4: ------------  */
SELECT s.student_name, p.amount, p.payment_status, p.payment_method
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
LEFT JOIN payments p
    ON e.enrollment_id = p.enrollment_id;

/*  ------------ ANSWER 5: ------------  */
SELECT c.course_name, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

/*  ------------ ANSWER 6: ------------  */
SELECT i.instructor_name, c.course_name
FROM instructors i
INNER JOIN courses c
    ON c.instructor_id = i.instructor_id;

/*  ------------ ANSWER 7: ------------  */
SELECT s.student_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON c.course_id = e.course_id
WHERE c.course_name = "Machine Learning";

/*  ------------ ANSWER 8: ------------  */
SELECT s.student_name, p.amount
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON p.enrollment_id = e.enrollment_id
WHERE p.payment_status = "Successful";

/*  ------------ ANSWER 9: ------------  */
SELECT s.student_name
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

/*  ------------ ANSWER 10: ------------  */
SELECT c.course_name
FROM courses c
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id
WHERE i.specialization = "Data Science";

/*  ------------ ANSWER 11: ------------  */
SELECT p.amount, p.payment_id, p.payment_status, s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON e.enrollment_id = p.enrollment_id
INNER JOIN courses c
    ON e.course_id = c.course_id;

/*  ------------ ANSWER 12: ------------  */
SELECT s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON c.course_id = e.course_id
WHERE e.enrollment_date > '2026-02-15';

/*  ------------ ANSWER 13: ------------  */
SELECT c.course_name, i.specialization
FROM courses c
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id;

/*  ------------ ANSWER 14: ------------  */
SELECT s.student_name
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN payments p
    ON p.enrollment_id = e.enrollment_id
WHERE p.payment_status = "Pending";

/*  ------------ ANSWER 15: ------------  */
SELECT s.student_name,c.course_name,i.instructor_name,e.enrollment_status
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id
INNER JOIN instructors i
    ON c.instructor_id = i.instructor_id;