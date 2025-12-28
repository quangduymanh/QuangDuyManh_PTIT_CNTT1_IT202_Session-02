DROP TABLE IF EXISTS Student;
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    CONSTRAINT uq_student_id UNIQUE (student_id)
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    CONSTRAINT uq_subject_id UNIQUE (subject_id),
    CONSTRAINT chk_credits CHECK (credits > 0)
);
