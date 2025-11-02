-- 1. Tạo database
CREATE DATABASE SchoolDB;

-- 2. Tạo schema
CREATE SCHEMA school;

-- 3. Tạo bảng Students
CREATE TABLE school.students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE
);

-- 4. Tạo bảng Courses
CREATE TABLE school.courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INTEGER CHECK (credits > 0)
);

-- 5. Tạo bảng Enrollments
CREATE TABLE school.enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    grade CHAR(1) CHECK (grade IN ('A', 'B', 'C', 'D', 'F')),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id)
        REFERENCES school.students(student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id)
        REFERENCES school.courses(course_id)
        ON DELETE CASCADE
);
