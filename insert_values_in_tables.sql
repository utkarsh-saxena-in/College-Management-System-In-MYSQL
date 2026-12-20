USE college_management;

/* I TOOK THE EXAMPLE DATA FOR ALL THE TABLES FROM CHATGPT FOR SAVING TIME */

INSERT INTO students VALUES
(1, 'Aarav Sharma', 19, 'aarav@gmail.com', 'Dehradun', '2026-01-05'),
(2, 'Ananya Verma', 20, 'ananya@gmail.com', 'Delhi', '2026-01-06'),
(3, 'Rohan Gupta', 18, 'rohan@gmail.com', 'Dehradun', '2026-01-07'),
(4, 'Priya Singh', 21, 'priya.s@gmail.com', 'Lucknow', '2026-01-08'),
(5, 'Kabir Mehta', 19, 'kabir@gmail.com', 'Jaipur', '2026-01-09'),
(6, 'Ishita Rao', 20, 'ishita@gmail.com', 'Mumbai', '2026-01-10'),
(7, 'Arjun Nair', 22, 'arjun@gmail.com', 'Dehradun', '2026-01-11'),
(8, 'Meera Joshi', 18, 'meera@gmail.com', 'Pune', '2026-01-12'),
(9, 'Vivaan Patel', 19, 'vivaan@gmail.com', 'Delhi', '2026-01-13'),
(10, 'Sanya Kapoor', 21, 'sanya@gmail.com', 'Hyderabad', '2026-01-14'),
(11, 'Dev Mishra', 20, 'dev@gmail.com', 'Dehradun', '2026-01-15'),
(12, 'Aditi Sharma', 19, 'aditi@gmail.com', 'Jaipur', '2026-01-16'),
(13, 'Reyansh Das', 22, 'reyansh@gmail.com', 'Mumbai', '2026-01-17'),
(14, 'Kiara Malhotra', 18, 'kiara@gmail.com', 'Delhi', '2026-01-18'),
(15, 'Advik Joshi', 20, 'advik@gmail.com', 'Pune', '2026-01-19'),
(16, 'Diya Patel', 21, 'diya@gmail.com', 'Lucknow', '2026-01-20'),
(17, 'Ishaan Rao', 19, 'ishaan@gmail.com', 'Dehradun', '2026-01-21'),
(18, 'Myra Singh', 20, 'myra@gmail.com', 'Hyderabad', '2026-01-22'),
(19, 'Atharv Gupta', 18, 'atharv@gmail.com', 'Delhi', '2026-01-23'),
(20, 'Sara Khan', 21, 'sara@gmail.com', 'Jaipur', '2026-01-24');


INSERT INTO instructors VALUES
(1, 'Rahul Sharma', 'rahul@college.edu', 'Python Programming', 65000),
(2, 'Priya Mehta', 'priya@college.edu', 'Data Science', 72000),
(3, 'Amit Verma', 'amit@college.edu', 'Web Development', 60000),
(4, 'Neha Kapoor', 'neha@college.edu', 'Database Management', 68000);


INSERT INTO courses VALUES
(1, 'Python Programming', 12000, 3, 1),
(2, 'Data Science', 18000, 4, 2),
(3, 'Web Development', 15000, 3, 3),
(4, 'SQL and Database Management', 10000, 2, 4),
(5, 'Machine Learning', 22000, 5, 2),
(6, 'Advanced Python', 14000, 3, 1);


INSERT INTO enrollments VALUES
(1, 1, 1, '2026-02-01', 'Active'),
(2, 2, 2, '2026-02-02', 'Active'),
(3, 3, 1, '2026-02-03', 'Completed'),
(4, 4, 3, '2026-02-04', 'Active'),
(5, 5, 4, '2026-02-05', 'Completed'),
(6, 6, 2, '2026-02-06', 'Active'),
(7, 7, 5, '2026-02-07', 'Active'),
(8, 8, 3, '2026-02-08', 'Withdrawn'),
(9, 9, 4, '2026-02-09', 'Active'),
(10, 10, 5, '2026-02-10', 'Active'),
(11, 11, 1, '2026-02-11', 'Completed'),
(12, 12, 2, '2026-02-12', 'Active'),
(13, 13, 6, '2026-02-13', 'Active'),
(14, 14, 3, '2026-02-14', 'Completed'),
(15, 15, 4, '2026-02-15', 'Active'),
(16, 16, 5, '2026-02-16', 'Active'),
(17, 17, 6, '2026-02-17', 'Active'),
(18, 18, 2, '2026-02-18', 'Withdrawn'),
(19, 19, 1, '2026-02-19', 'Active'),
(20, 20, 3, '2026-02-20', 'Active');


INSERT INTO payments VALUES
(1, 1, 12000, '2026-02-05', 'Successful', 'UPI'),
(2, 2, 10000, '2026-02-06', 'Successful', 'Card'),
(3, 3, 12000, '2026-02-07', 'Successful', 'Cash'),
(4, 4, 5000, '2026-02-08', 'Pending', 'UPI'),
(5, 5, 10000, '2026-02-09', 'Successful', 'Bank Transfer'),
(6, 6, 18000, '2026-02-10', 'Successful', 'UPI'),
(7, 7, 10000, '2026-02-11', 'Pending', 'Card'),
(8, 8, 15000, '2026-02-12', 'Failed', 'UPI'),
(9, 9, 10000, '2026-02-13', 'Successful', 'Cash'),
(10, 10, 22000, '2026-02-14', 'Successful', 'Card'),
(11, 11, 12000, '2026-02-15', 'Successful', 'UPI'),
(12, 12, 8000, '2026-02-16', 'Pending', 'Bank Transfer');


/* EVERYTIME AFTER INSERTING DATA, ITS A GOOD PRACTISE TO CHECK WHETHER DATA WAS INSERTED CORRECTLY OR NOT, TO CHECK USE: */
SELECT COUNT(*) FROM students;
SELECT COUNT(*) FROM instructors;
SELECT COUNT(*) FROM courses;
SELECT COUNT(*) FROM enrollments;
SELECT COUNT(*) FROM payments;