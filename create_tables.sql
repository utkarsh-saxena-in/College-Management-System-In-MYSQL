USE college_management;

/* CREATING TABLE 1 NAMED: students */

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age INT NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(100),
    admission_date DATE NOT NULL
);


/* CREATING TABLE 2 NAMED: instructors */

CREATE TABLE IF NOT EXISTS instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    specialization VARCHAR(100),
    salary DECIMAL(10,2) NOT NULL
);


/* CREATING TABLE 3 NAMED: courses */

CREATE TABLE IF NOT EXISTS courses(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT  NULL,
    course_fee DECIMAL(10,2) NOT NULL,
    duration_months INT NOT NULL,
    instructor_id INT,

    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE CASCADE
);


/* CREATING TABLE 4 NAMED: enrollments */

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    enrollment_status ENUM(
        'Active',
        'Completed',
        'Withdrawn'
    ) DEFAULT 'Active',

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id),

    UNIQUE (student_id, course_id)
);


/* CREATING TABLE 5 NAMED: payments */

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,

    payment_status ENUM(
        'Successful',
        'Pending',
        'Failed'
    ) NOT NULL,

    payment_method ENUM(
        'UPI',
        'Cash',
        'Card',
        'Bank Transfer'
    ) NOT NULL,

    CHECK (amount > 0),

    FOREIGN KEY (enrollment_id)
        REFERENCES enrollments(enrollment_id)
);