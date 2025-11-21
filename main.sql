
/*1. Tables Creation:*/

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


  /*2. Getting Sample Entry:*/
     
INSERT INTO students VALUES
(1, 'Amit Sharma', 'CSE'),
(2, 'Riya Sen', 'ECE'),
(3, 'Kunal Mehta', 'ME');

INSERT INTO courses VALUES
(101, 'Database Systems', 4),
(102, 'Operating Systems', 3),
(103, 'Digital Electronics', 3);

INSERT INTO enrollments VALUES
(501, 1, 101, 'Sem1', 85),
(502, 1, 102, 'Sem1', 78),
(503, 2, 103, 'Sem2', 92),
(504, 3, 101, 'Sem1', 67);

   /*3. Problem Solving:*/


     /*1. List every student:*/
SELECT * FROM students;

     /*2. List every courses:*/
SELECT * FROM courses;

     /*3. Show every enrollments:*/
SELECT * FROM enrollments;

     /*4. Show student and the courses they enrolled in:*/
SELECT 
    students.name,
    courses.course_name
FROM enrollments
JOIN students ON enrollments.student_id = students.student_id
JOIN courses ON enrollments.course_id = courses.course_id;

    /*5. Getting average marks for each course:*/
SELECT 
    courses.course_name,
    AVG(enrollments.marks) AS average_marks
FROM enrollments
JOIN courses ON enrollments.course_id = courses.course_id
GROUP BY courses.course_name;

    /*6. Showing students who scored more than 80:*/
SELECT 
    students.name,
    enrollments.marks
FROM enrollments
JOIN students ON enrollments.student_id = students.student_id
WHERE enrollments.marks > 80;
