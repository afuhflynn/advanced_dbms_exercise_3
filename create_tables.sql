USE HITBAMAS;

-- 1. Root Entity: Institution
CREATE TABLE Institution (
    school_id INT AUTO_INCREMENT PRIMARY KEY,
    school_name VARCHAR(150) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(30) NOT NULL UNIQUE,
    email VARCHAR(80) NOT NULL UNIQUE,
    established_date DATE NOT NULL,
    accreditation_no VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Management (Links to Institution)
CREATE TABLE Management (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    school_id INT NOT NULL,
    fullname VARCHAR(150) NOT NULL,
    role_title VARCHAR(100) NOT NULL,
    date_of_birth DATETIME NOT NULL,
    email VARCHAR(80) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    CONSTRAINT fk_management_institution
        FOREIGN KEY (school_id) REFERENCES Institution(school_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 3. Administration (Links to Institution)
CREATE TABLE Administration (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    school_id INT NOT NULL,
    fullname VARCHAR(150) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    date_of_birth DATETIME NOT NULL,
    email VARCHAR(80) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    office_room VARCHAR(20) NOT NULL,
    CONSTRAINT fk_administration_institution
        FOREIGN KEY (school_id) REFERENCES Institution(school_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 4. Department (Links to Institution)
CREATE TABLE Department (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    school_id INT NOT NULL,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    office_location VARCHAR(100) NOT NULL,
    budget DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_department_institution
        FOREIGN KEY (school_id) REFERENCES Institution(school_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 5. Teacher (Links to Department)
CREATE TABLE Teacher (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_id INT NOT NULL,
    fullname VARCHAR(150) NOT NULL,
    date_of_birth DATETIME NOT NULL,
    email VARCHAR(80) NOT NULL UNIQUE,
    phone VARCHAR(80) NOT NULL UNIQUE,
    qualification VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    CONSTRAINT fk_teacher_department
        FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 6. Class (Links to Department)
CREATE TABLE Class (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_id INT NOT NULL,
    class_name VARCHAR(150) NOT NULL UNIQUE,
    room_number VARCHAR(50) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    academic_year VARCHAR(20) NOT NULL,
    CONSTRAINT fk_class_department
        FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 7. Student (Links to Class)
CREATE TABLE Student (
    stud_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id INT NOT NULL,
    fullname VARCHAR(150) NOT NULL,
    date_of_birth DATETIME NOT NULL,
    phone VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(80) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id) REFERENCES Class(class_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 8. Courses (Links to Teacher, Class, and Department)
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_title VARCHAR(80) NOT NULL UNIQUE,
    teacher_id INT NOT NULL,
    class_id INT NOT NULL,
    dept_id INT NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    CONSTRAINT fk_courses_teacher
        FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_courses_class
        FOREIGN KEY (class_id) REFERENCES Class(class_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_courses_department
        FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 9. Student_Enrollment (Junction/Associative Table linking Student, Courses, and Class)
CREATE TABLE Student_Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    stud_id INT NOT NULL,
    course_id INT NOT NULL,
    class_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    grade VARCHAR(5) DEFAULT NULL,
    CONSTRAINT uq_student_course_class UNIQUE (stud_id, course_id, class_id),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (stud_id) REFERENCES Student(stud_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_class
        FOREIGN KEY (class_id) REFERENCES Class(class_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

