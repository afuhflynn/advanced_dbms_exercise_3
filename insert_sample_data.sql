USE HITBAMAS;

-- 1. Seed Institution
INSERT  INTO Institution (
  school_id,
  school_name,
  address,
  phone,
  email,
  established_date,
  accreditation_no
)
VALUES                   (1, 'Higher Institute of Technology, Business and Management Sciences (HITBAMAS)', 'Simbock, Yaounde, Centre Region, Cameroon', '+237 677 10 20 30', 'info@hitbamas.edu.cm', '2015-09-01', 'MINESUP-ACCR-2015-084');

-- 2. Seed Management
INSERT  INTO Management (
  member_id,
  school_id,
  fullname,
  role_title,
  date_of_birth,
  email,
  phone,
  hire_date
)
VALUES                  (1, 1, 'Prof. Emmanuel Ndi Mbuh', 'Rector & Chief Academic Officer', '1972-04-18 00:00:00', 'rector@hitbamas.edu.cm', '+237 677 11 22 33', '2015-09-01'),
                        (2, 1, 'Dr. Beatrice Bih Fon', 'Director of Academic Affairs', '1978-11-05 00:00:00', 'academic.director@hitbamas.edu.cm', '+237 677 22 33 44', '2017-01-15'),
                        (3, 1, 'Mr. Samuel Tanyi Orock', 'Director of Finance & Operations', '1980-07-22 00:00:00', 'finance.director@hitbamas.edu.cm', '+237 677 33 44 55', '2018-03-10');

-- 3. Seed Administration
INSERT  INTO Administration (
  member_id,
  school_id,
  fullname,
  job_title,
  date_of_birth,
  email,
  phone,
  office_room
)
VALUES                      (1, 1, 'Mrs. Clarisse Ngo Bilong', 'Chief Admissions & Records Officer', '1985-02-14 00:00:00', 'admissions@hitbamas.edu.cm', '+237 699 10 11 12', 'ADMIN-101'),
                            (2, 1, 'Mr. Patrick Abanda Etoa', 'Examinations Coordinator', '1988-09-30 00:00:00', 'exams@hitbamas.edu.cm', '+237 699 20 21 22', 'ADMIN-104'),
                            (3, 1, 'Ms. Nadine Mbah Fru', 'Student Affairs & Welfare Officer', '1991-06-12 00:00:00', 'studentaffairs@hitbamas.edu.cm', '+237 699 30 31 32', 'ADMIN-108');

-- 4. Seed Department
INSERT  INTO Department (
  dept_id,
  school_id,
  dept_name,
  office_location,
  budget
)
VALUES                  (1, 1, 'Computer Engineering & Software Systems', 'Block A, 2nd Floor - Room A201', 45000000.00),
                        (2, 1, 'Business Administration & Finance', 'Block B, 1st Floor - Room B102', 32000000.00),
                        (3, 1, 'Electrical & Telecommunications Engineering', 'Block C, Ground Floor - Room C005', 38500000.00);

-- 5. Seed Teacher
INSERT  INTO Teacher (
  teacher_id,
  dept_id,
  fullname,
  date_of_birth,
  email,
  phone,
  qualification,
  hire_date
)
VALUES               (1, 1, 'Dr. Jean-Paul Kamga', '1982-03-19 00:00:00', 'jp.kamga@hitbamas.edu.cm', '+237 670 41 52 63', 'PhD in Computer Science', '2019-10-01'),
                     (2, 1, 'Eng. Marie-Claire Che', '1987-08-25 00:00:00', 'mc.che@hitbamas.edu.cm', '+237 670 52 63 74', 'MEng in Software Engineering', '2021-09-15'),
                     (3, 2, 'Dr. Alphonse Tabi', '1979-12-03 00:00:00', 'a.tabi@hitbamas.edu.cm', '+237 670 63 74 85', 'PhD in Accounting & Finance', '2018-10-01'),
                     (4, 3, 'Eng. Victorine Ngwa', '1986-05-11 00:00:00', 'v.ngwa@hitbamas.edu.cm', '+237 670 74 85 96', 'MSc in Network & Telecom Systems', '2020-11-01');

-- 6. Seed Class
INSERT  INTO Class (
  class_id,
  dept_id,
  class_name,
  room_number,
  capacity,
  academic_year
)
VALUES             (1, 1, 'HND Software Engineering - Level 2', 'LAB-A204', 45, '2025/2026'),
                   (2, 1, 'HND Network & Security - Level 1', 'ROOM-A103', 50, '2025/2026'),
                   (3, 2, 'HND Accountancy & Management - Level 2', 'ROOM-B201', 60, '2025/2026'),
                   (4, 3, 'HND Telecommunications - Level 2', 'LAB-C102', 40, '2025/2026');

-- 7. Seed Student
INSERT  INTO Student (
  stud_id,
  class_id,
  fullname,
  date_of_birth,
  phone,
  email,
  address,
  enrollment_date
)
VALUES               (1, 1, 'Afuh Flynn Tembeng', '2005-10-10 00:00:00', '+237 671 80 90 01', 'afuh.flynn@student.hitbamas.edu.cm', 'Mendong, Yaounde', '2025-10-06'),
                     (2, 1, 'Fombele Laura Nengu', '2005-06-14 00:00:00', '+237 671 80 90 02', 'fombele.laura@student.hitbamas.edu.cm', 'Biyem-Assi, Yaounde', '2025-10-06'),
                     (3, 1, 'Brandon Suh Chia', '2004-11-28 00:00:00', '+237 671 80 90 03', 'brandon.chia@student.hitbamas.edu.cm', 'Simbock, Yaounde', '2025-10-07'),
                     (4, 2, 'Vanessa Eyong Bessem', '2006-02-09 00:00:00', '+237 671 80 90 04', 'vanessa.bessem@student.hitbamas.edu.cm', 'Ngoa-Ekelle, Yaounde', '2025-10-08'),
                     (5, 3, 'Kevin Fotso Wambo', '2004-07-17 00:00:00', '+237 671 80 90 05', 'kevin.wambo@student.hitbamas.edu.cm', 'Melen, Yaounde', '2025-10-08'),
                     (6, 4, 'Miriam Ayuk Tabe', '2005-04-21 00:00:00', '+237 671 80 90 06', 'miriam.tabe@student.hitbamas.edu.cm', 'Obili, Yaounde', '2025-10-09');

-- 8. Seed Courses
INSERT  INTO Courses (
  course_id,
  course_title,
  teacher_id,
  class_id,
  dept_id,
  credits
)
VALUES               (1, 'Advanced Database Management Systems', 1, 1, 1, 4),
                     (2, 'Full-Stack Web Application Engineering', 2, 1, 1, 4),
                     (3, 'Computer Networks & Routing Protocols', 4, 2, 3, 3),
                     (4, 'Corporate Financial Accounting', 3, 3, 2, 3),
                     (5, 'Digital Signal Processing & Fiber Optics', 4, 4, 3, 4);

-- 9. Seed Student_Enrollment
INSERT  INTO Student_Enrollment (
  enrollment_id,
  stud_id,
  course_id,
  class_id,
  enrollment_date,
  grade
)
VALUES                          (1, 1, 1, 1, '2025-10-15', 'A'),
                                (2, 1, 2, 1, '2025-10-15', 'A'),
                                (3, 2, 1, 1, '2025-10-15', 'A'),
                                (4, 2, 2, 1, '2025-10-15', 'A-'),
                                (5, 3, 1, 1, '2025-10-16', 'B+'),
                                (6, 4, 3, 2, '2025-10-16', 'A'),
                                (7, 5, 4, 3, '2025-10-17', 'B'),
                                (8, 6, 5, 4, '2025-10-17', 'A-');
