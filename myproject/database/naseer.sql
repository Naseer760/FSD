-- Create database
CREATE DATABASE IF NOT EXISTS college_db_naseer;

-- Select database
USE college_db;

-- Create departments table
CREATE TABLE IF NOT EXISTS departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

-- Create students table
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    dept_id INT,

    FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
);

-- Insert department records
INSERT INTO departments (department_name)
VALUES
('Computer Science'),
('Electronics'),
('Mechanical');

-- Insert student records
INSERT INTO students
(student_name, email, dept_id)
VALUES
('Naseer', 'naseer@gmail.com', 2),
('Himaja', 'himaja@gmail.com', 1),
('Teja', 'teja@gmail.com', 3);

-- Display records
SELECT * FROM departments;

SELECT * FROM students;