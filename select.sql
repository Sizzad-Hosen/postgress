
CREATE TABLE students(
    student_id SERIAL PRIMARY KEY,
    fist_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    grade VARCHAR(2),
    course VARCHAR(100),
    email VARCHAR(100),
    dob DATE,
    blood_grpup VARCHAR(50),
    country VARCHAR(50)
);
INSERT INTO students(fist_name,last_name,age,grade,course,email,dob,blood_grpup,country)
VALUES
 ('sizzad', 'hosen',22,'A+','cse','sizzadhosen@gmail.com','2003-10-12','O+','Bangladesh'),
 ('jamal', 'hosen',20,'A+','cse','jamal@gmail.com','2003-2-9','O+','Bangladesh'),
 ('rakib', 'hosen',62,'A+','cse','rakib@gmail.com','2003-6-6','O+','Bangladesh'),
 ('a', 'hosen',21,'A-','cse','a@gmail.com','2003-9-3','O+','Bangladesh'),
 ('b', 'hosen',25,'A','cse','b@gmail.com','2003-9-2','O+','Bangladesh'),
 ('c', 'hosen',26,'A+','cse','c@gmail.com','2003-9-8','O+','Bangladesh'),
 ('xyz', 'hosen',29,'C+','cse','xyz@gmail.com','2003-2-10','O+','Bangladesh'),
 ('abc', 'hosen',32,'B+','cse','abc@gmail.com','2003-10-11','O+','Bangladesh');


 SELECT email FROM students;
SELECT *FROM students  ORDER BY fist_name ASC;
SELECT *FROM students  ORDER BY fist_name DESC;

-- Filteration
SELECT *FROM students WHERE
age>20 AND grade='A+';

-- scalar function
-- upper() convert a string to uppercase
-- lower() convert a string to lowercase
-- length() return length of a string
-- concat() combine two or more strings


-- agregate function
-- count() return number of rows
-- sum() return sum of a numeric column
-- avg() return average value of a numeric column
-- min() return minimum value of a numeric column
-- max() return maximum value of a numeric column


SELECT length(fist_name) from students;
SELECT upper(fist_name) from students;
SELECT avg(age) from students;
SELECT sum(age) from students;


-- null coaslesce
SELECT COALESCE(email,'Email No found') from students;


-- In operator
SELECT *FROM students WHERE age IN (20,21,22);
-- Between operator
SELECT *FROM students WHERE age BETWEEN 20 AND 25;
-- Like operator
SELECT *FROM students WHERE fist_name LIKE 's%';

-- Aliases
SELECT fist_name AS first, last_name AS last FROM students;

-- Limit and Offset
SELECT *FROM students LIMIT 5 OFFSET 5*0;
-- Pagination
-- page 1: OFFSET 0 LIMIT 5
-- page 2: OFFSET 5 LIMIT 5
-- page 3: OFFSET 10 LIMIT 5
SELECT *FROM students LIMIT 5 OFFSET 5;

-- delete
DELETE FROM students WHERE student_id=8;

-- update
UPDATE students SET grade='A+',age=30 WHERE student_id=6;


-- Join
CREATE TABLE courses(
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    credit_hours INT NOT NULL
);
INSERT INTO courses(course_name,course_code,credit_hours)
VALUES
('Database System','CSE405',3),
('Data Structure','CSE204',3),
('Algorithm','CSE305',3),
('Computer Network','CSE406',3),
('Operating System','CSE404',3);
SELECT students.fist_name, students.last_name, courses.course_name
FROM students
JOIN courses
ON students.course = courses.course_name;
