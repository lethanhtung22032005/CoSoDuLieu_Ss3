INSERT INTO Student (full_name, birth_date, gender, phone)
VALUES ('Nguyễn Văn An', '2004-06-15', 'Nam', '0987654321');
INSERT INTO Enrollment (student_id, subject_id)
VALUES
(3, 1),
(3, 2);
INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(3, 1, 7.0, 8.0),
(3, 2, 6.5, 7.5);
UPDATE Score
SET final_score = 8.5
WHERE student_id = 3
  AND subject_id = 2;
DELETE FROM Enrollment
WHERE student_id = 3
  AND subject_id = 1;
SELECT
    s.student_id,
    s.full_name,
    sub.subject_name,
    sc.mid_score,
    sc.final_score
FROM Student s
JOIN Score sc ON s.student_id = sc.student_id
JOIN Subject sub ON sc.subject_id = sub.subject_id
ORDER BY s.student_id;
