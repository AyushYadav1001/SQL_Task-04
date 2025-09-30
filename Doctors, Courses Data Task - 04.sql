CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(50),
    specialization VARCHAR(50),
    experience INT
);

SELECT * FROM Doctors;

INSERT INTO Doctors (doctor_id, name, specialization, experience) 
VALUES
(1, 'Dr. Aarti Sharma', 'Cardiology', 15),
(2, 'Dr. Rahul Mehta', 'Neurology', 12),
(3, 'Dr. Priya Verma', 'Pediatrics', 8),
(4, 'Dr. Sameer Rao', 'Orthopedics', 10),
(5, 'Dr. Neha Kapoor', 'Dermatology', 7),
(6, 'Dr. Vikram Singh', 'General Surgery', 18),
(7, 'Dr. Kavita Joshi', 'Gynecology', 14),
(8, 'Dr. Rohan Das', 'Ophthalmology', 9),
(9, 'Dr. Anil Nair', 'ENT', 11),
(10, 'Dr. Meera Iyer', 'Psychiatry', 13);

SELECT * FROM Doctors;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    duration_weeks INT
);

SELECT * FROM Courses;

INSERT INTO Courses (course_id, title, instructor, duration_weeks) 
VALUES
(1, 'Introduction to Computer Science', 'Dr. Amit Sharma', 12),
(2, 'Data Structures and Algorithms', 'Dr. Priya Verma', 10),
(3, 'Database Management Systems', 'Dr. Rahul Singh', 8),
(4, 'Web Development with JavaScript', 'Dr. Neha Patel', 6),
(5, 'Machine Learning Basics', 'Dr. Vikram Rao', 14),
(6, 'Software Engineering Principles', 'Dr. Sneha Iyer', 10),
(7, 'Operating Systems', 'Dr. Rohan Das', 12),
(8, 'Artificial Intelligence', 'Dr. Kavita Joshi', 16),
(9, 'Cybersecurity Fundamentals', 'Dr. Anil Mehta', 8),
(10, 'Cloud Computing Essentials', 'Dr. Meera Nair', 6);

SELECT * FROM Courses;

SELECT d.name AS doctor, c.title AS course
FROM Doctors d
JOIN Courses c ON d.name = c.instructor;