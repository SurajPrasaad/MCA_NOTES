-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 3
-- Oracle SQL Solutions
-- ============================================================================

-- 1. Create the above three tables along with key constraints.
CREATE TABLE STUDENT (
    rollno    NUMBER(5) CONSTRAINT pk_student PRIMARY KEY,
    name      VARCHAR2(50) NOT NULL,
    class     VARCHAR2(20),
    birthdate DATE
);

CREATE TABLE COURSE (
    courseno   NUMBER(5) CONSTRAINT pk_course PRIMARY KEY,
    coursename VARCHAR2(50) NOT NULL,
    max_marks  NUMBER(3),
    pass_marks NUMBER(3)
);

-- Created without composite PK first (see step 4)
CREATE TABLE SC (
    rollno   NUMBER(5) CONSTRAINT fk_sc_student REFERENCES STUDENT (rollno),
    courseno NUMBER(5) CONSTRAINT fk_sc_course REFERENCES COURSE (courseno),
    marks    NUMBER(3)
);

-- 2. Insert script using substitution variables (run in SQL*Plus / SQL Developer)
-- INSERT INTO STUDENT VALUES (&rollno, '&name', '&class', TO_DATE('&birthdate', 'YYYY-MM-DD'));
-- INSERT INTO COURSE VALUES (&courseno, '&coursename', &max_marks, &pass_marks);
-- INSERT INTO SC VALUES (&rollno, &courseno, &marks);

-- Sample data insertion:
INSERT INTO STUDENT VALUES (1, 'Aarav', 'MCA-1', DATE '1980-04-12');
INSERT INTO STUDENT VALUES (2, 'Diya', 'MCA-1', DATE '1982-09-25');
INSERT INTO STUDENT VALUES (3, 'Kabir', 'MCA-1', DATE '1999-01-15');
INSERT INTO STUDENT VALUES (4, 'Meera', 'MCA-2', DATE '1980-11-30');
INSERT INTO STUDENT VALUES (5, 'Rohan', 'MCA-2', DATE '2000-06-18');

INSERT INTO COURSE VALUES (101, 'Database Management System', 100, 40);
INSERT INTO COURSE VALUES (102, 'Computer Networks', 100, 40);
INSERT INTO COURSE VALUES (103, 'Operating Systems', 100, 35);

INSERT INTO SC VALUES (1, 101, 85);
INSERT INTO SC VALUES (1, 102, 78);
INSERT INTO SC VALUES (2, 101, 65);
INSERT INTO SC VALUES (2, 102, 75);
INSERT INTO SC VALUES (3, 102, 82);
INSERT INTO SC VALUES (3, 103, 30); -- Failed in OS
INSERT INTO SC VALUES (4, 101, 90);
COMMIT;

-- 3. Add a constraint that the marks entered should strictly be between 0 and 100.
ALTER TABLE SC ADD CONSTRAINT chk_sc_marks CHECK (marks > 0 AND marks < 100);

-- 4. Add the forgotten composite primary key to SC table.
ALTER TABLE SC ADD CONSTRAINT pk_sc PRIMARY KEY (rollno, courseno);

-- 5. Display details of students who take the 'Database Management System' course.
SELECT s.*
FROM STUDENT s
JOIN SC sc ON s.rollno = sc.rollno
JOIN COURSE c ON sc.courseno = c.courseno
WHERE c.coursename = 'Database Management System';

-- 6. Display names of students who scored > 70% in Computer Networks and have not failed in any subject.
SELECT s.name
FROM STUDENT s
JOIN SC sc ON s.rollno = sc.rollno
JOIN COURSE c ON sc.courseno = c.courseno
WHERE c.coursename = 'Computer Networks'
  AND (sc.marks / c.max_marks) * 100 > 70
  AND s.rollno NOT IN (
      SELECT sc2.rollno
      FROM SC sc2
      JOIN COURSE c2 ON sc2.courseno = c2.courseno
      WHERE sc2.marks < c2.pass_marks
  );

-- 7. Display the average marks obtained by each student.
SELECT s.rollno, s.name, ROUND(AVG(sc.marks), 2) AS avg_marks
FROM STUDENT s
JOIN SC sc ON s.rollno = sc.rollno
GROUP BY s.rollno, s.name;

-- 8. Select all courses where passing marks are more than 30% of average maximum mark.
SELECT *
FROM COURSE
WHERE pass_marks > 0.30 * (SELECT AVG(max_marks) FROM COURSE);

-- 9. Display details of students who were born in 1980 or 1982.
SELECT *
FROM STUDENT
WHERE EXTRACT(YEAR FROM birthdate) IN (1980, 1982);

-- 10. Create a view that displays student courseno and its corresponding marks.
CREATE OR REPLACE VIEW vw_student_marks AS
SELECT rollno, courseno, marks
FROM SC;
