    USE college_management;

    /* Level 1:- 

    Focus: SELECT, WHERE, ORDER BY, DISTINCT, LIKE, BETWEEN, IN and basic filtering.



    Q1. Display all students.
    Q2. Find all students who belong to Dehradun.
    Q3. Display students whose age is greater than 19.
    Q4. Display all courses costing more than ₹14,000.
    Q5. Display students in descending order of their admission date.
    Q6. Display only student names and email addresses. 
    Q7. Find students whose age is exactly 20.
    Q8. Find students who are from Dehradun or Delhi.
    Q9. Find courses whose fees are between ₹10,000 and ₹18,000.
    Q10. Display all unique cities represented in the student table.
    Q11. Find students whose names start with the letter A.
    Q12. Find students whose email addresses contain email.
    Q13. Display courses in ascending order of their fees.
    Q14. Find courses that have a duration of three months.
    Q15. Display the five most recently admitted students. */


    /*  ------------ ANSWERS BEGIN FROM HERE: ------------  */


    /*  ------------ ANSWER 1: ------------  */
    SELECT * FROM students;


    /*  ------------ ANSWER 2: ------------  */
    SELECT * FROM students WHERE city = 'Dehradun';


    /*  ------------ ANSWER 3: ------------  */
    SELECT * FROM students WHERE age >19;


    /*  ------------ ANSWER 4: ------------  */
    SELECT * FROM courses WHERE course_fee > 14000.00;


    /*  ------------ ANSWER 5: ------------  */
    SELECT * FROM students ORDER BY admission_date DESC;


    /*  ------------ ANSWER 6: ------------  */
    SELECT student_name, email FROM students;


    /*  ------------ ANSWER 7: ------------  */
    SELECT * FROM students WHERE age = 20;


    /*  ------------ ANSWER 8: ------------  */
    SELECT * FROM students WHERE city = 'Dehradun' OR city ='Delhi';


    /*  ------------ ANSWER 9: ------------ */
    SELECT * FROM courses WHERE course_fee BETWEEN 10000 AND 18000;


    /*  ------------ ANSWER 10: ------------  */
    SELECT DISTINCT city FROM students;


    /*  ------------ ANSWER 11: ------------  */
    SELECT * FROM students WHERE LOWER(student_name) LIKE 'a%';


    /*  ------------ ANSWER 12: ------------  */
    SELECT * FROM students WHERE LOWER(email) LIKE '%gmail%';


    /*  ------------ ANSWER 13: ------------  */
    SELECT * FROM courses ORDER BY course_fee ASC;


    /*  ------------ ANSWER 14: ------------  */
    SELECT * FROM courses WHERE duration_months = 3;


    /*  ------------ ANSWER 15: ------------  */
    SELECT * FROM students ORDER BY admission_date DESC LIMIT 5;