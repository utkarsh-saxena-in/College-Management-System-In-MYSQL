USE college_management;

-- Test 1: Duplicate email

INSERT INTO students
VALUES (
    21,
    'Test Student',
    20,
    'aarav@gmail.com',
    'Delhi',
    '2026-03-01'
);


-- Test 2: Invalid student age

INSERT INTO students
VALUES (
    21,
    'Test Student',
    12,
    'test@example.com',
    'Delhi',
    '2026-03-01'
);


-- Test 3: Invalid instructor ID

INSERT INTO courses
VALUES (
    7,
    'SQL Advanced',
    15000,
    3,
    999
);


-- Test 4: Duplicate enrollment

INSERT INTO enrollments
VALUES (
    21,
    1,
    1,
    '2026-03-01',
    'Active'
);


-- Test 5: Negative payment

INSERT INTO payments
VALUES (
    13,
    1,
    -500,
    '2026-03-01',
    'Failed',
    'UPI'
);