CREATE TABLE Student (
    S_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    dept VARCHAR(50) NOT NULL
);
CREATE TABLE Mark (
    marks_id INT PRIMARY KEY,
    S_id INT,
    Subject VARCHAR(50) NOT NULL,
    marks INT CHECK (marks BETWEEN 0 AND 100),
    FOREIGN KEY (S_id) REFERENCES Students(S_id)
);
INSERT INTO Student (S_id, name, dept) VALUES
(1, 'Vivek', 'IT'),
(2, 'Vidhan', 'IT'),
(3, 'Sagar', 'CSE'),
(4, 'Chetan', 'CSE'),
(5, 'Akshit', 'Automobile');

INSERT INTO Mark (marks_id, S_id, Subject, marks) VALUES
(1, 1, 'ADBMS', 75),
(2, 1, 'DAA', 70),
(3, 2, 'Java', 80),
(4, 3, 'Full Stack', 60),
(5, 3, 'COA', 65),
(6, 4, 'Operating System', 55),
(7, 5, 'Computer Networks', 85),
(8, 5, 'Cloud Computing', 90);
CREATE VIEW ScoreHigh AS
SELECT s.S_id, s.name, s.dept, m.Subject, m.marks
FROM Student s
JOIN Mark m ON s.S_id = m.S_id
WHERE m.marks > 80;
SELECT 
    dept,
    COUNT(*) AS ScoreHigh_count,
    AVG(marks) AS Avg_marks
FROM ScoreHigh
GROUP BY dept;