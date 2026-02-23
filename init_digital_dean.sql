-- ============================================
-- DIGITAL DEAN – DATABASE INITIALIZATION
-- ============================================

DROP TABLE IF EXISTS grades CASCADE;
DROP TABLE IF EXISTS enrollments CASCADE;
DROP TABLE IF EXISTS courses CASCADE;
DROP TABLE IF EXISTS students CASCADE;
DROP TABLE IF EXISTS teachers CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- ============================================
-- USERS (Authentication)
-- ============================================

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('student','teacher','dean'))
);

-- ============================================
-- STUDENTS
-- ============================================

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    full_name VARCHAR(150) NOT NULL,
    group_name VARCHAR(20) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- ============================================
-- TEACHERS
-- ============================================

CREATE TABLE teachers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    full_name VARCHAR(150) NOT NULL,
    department VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- ============================================
-- COURSES
-- ============================================

CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    credits INTEGER NOT NULL CHECK (credits > 0),
    teacher_id INTEGER REFERENCES teachers(id)
);

-- ============================================
-- ENROLLMENTS
-- ============================================

CREATE TABLE enrollments (
    id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(id) ON DELETE CASCADE,
    course_id INTEGER REFERENCES courses(id) ON DELETE CASCADE,
    UNIQUE(student_id, course_id)
);

-- ============================================
-- GRADES
-- ============================================

CREATE TABLE grades (
    id SERIAL PRIMARY KEY,
    enrollment_id INTEGER UNIQUE REFERENCES enrollments(id) ON DELETE CASCADE,
    grade INTEGER CHECK (grade BETWEEN 0 AND 100),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- INDEXES
-- ============================================

CREATE INDEX idx_students_group ON students(group_name);
CREATE INDEX idx_courses_teacher ON courses(teacher_id);
CREATE INDEX idx_enrollment_student ON enrollments(student_id);

-- ============================================
-- INITIAL USERS
-- NOTE: Password = "password123" (bcrypt pre-generated example)
-- ============================================

INSERT INTO users (username, password_hash, role) VALUES
('student1', '$2b$12$examplehashstudent1xxxxxxxxxxxxxxxxxxxxxxxx', 'student'),
('student2', '$2b$12$examplehashstudent2xxxxxxxxxxxxxxxxxxxxxxxx', 'student'),
('teacher1', '$2b$12$examplehashteacher1xxxxxxxxxxxxxxxxxxxxxxx', 'teacher'),
('dean',     '$2b$12$examplehashdeanxxxxxxxxxxxxxxxxxxxxxxxxxxxx', 'dean');

-- ============================================
-- STUDENTS
-- ============================================

INSERT INTO students (user_id, full_name, group_name, email) VALUES
(1, 'Іван Петренко', 'CS-21', 'ivan.petrenko@univ.edu'),
(2, 'Марія Шевченко', 'CS-21', 'maria.shevchenko@univ.edu');

-- ============================================
-- TEACHERS
-- ============================================

INSERT INTO teachers (user_id, full_name, department, email) VALUES
(3, 'Д-р Олександр Коваль', 'Комп''ютерні науки', 'koval@univ.edu');

-- ============================================
-- COURSES
-- ============================================

INSERT INTO courses (title, credits, teacher_id) VALUES
('Безпека інформаційних систем', 4, 1),
('Бази даних', 5, 1);

-- ============================================
-- ENROLLMENTS
-- ============================================

INSERT INTO enrollments (student_id, course_id) VALUES
(1, 1),
(1, 2),
(2, 1);

-- ============================================
-- GRADES
-- ============================================

INSERT INTO grades (enrollment_id, grade) VALUES
(1, 95),
(2, 88),
(3, 91);

-- ============================================
-- DATABASE ROLES (RBAC for labs)
-- ============================================

CREATE ROLE student_role;
CREATE ROLE teacher_role;
CREATE ROLE dean_role;

GRANT SELECT ON students TO student_role;
GRANT SELECT ON courses TO student_role;

GRANT SELECT, UPDATE ON grades TO teacher_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO dean_role;

-- ============================================
-- END OF FILE
-- ============================================
