USE placement_analytics_test;

-- 1. Show students with their applied jobs and application status
SELECT 
    Student.name,
    Student.branch,
    Job.job_title,
    Application.status
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
INNER JOIN Job
    ON Application.job_id = Job.job_id;


-- 2. Show students whose application status is Selected
SELECT 
    Student.name,
    Student.branch,
    Application.status
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
WHERE Application.status = 'Selected';


-- 3. Find the job with the highest package
SELECT 
    job_title,
    package
FROM Job
WHERE package = (
    SELECT MAX(package)
    FROM Job
);


-- 4. Find average package applied for by each branch
SELECT 
    Student.branch,
    AVG(Job.package) AS average_package
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
INNER JOIN Job
    ON Application.job_id = Job.job_id
GROUP BY Student.branch;


-- 5. Find the most applied-for job
SELECT 
    job_id,
    COUNT(application_id) AS application_count
FROM Application
GROUP BY job_id
ORDER BY application_count DESC
LIMIT 1;


-- 6. Find the most applied-for company
SELECT 
    Company.company_name,
    COUNT(Application.application_id) AS application_count
FROM Company
INNER JOIN Job
    ON Company.company_id = Job.company_id
INNER JOIN Application
    ON Job.job_id = Application.job_id
GROUP BY Company.company_name
ORDER BY application_count DESC
LIMIT 1;


-- 7. Find the branch with the highest number of selected applications
SELECT 
    Student.branch,
    COUNT(Application.student_id) AS selected_count
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
WHERE Application.status = 'Selected'
GROUP BY Student.branch
ORDER BY selected_count DESC
LIMIT 1;


-- 8. Find students who applied for more than one job
SELECT 
    student_id,
    COUNT(application_id) AS application_count
FROM Application
GROUP BY student_id
HAVING COUNT(application_id) > 1;


-- 9. Find the second-highest job package
SELECT 
    job_title,
    package
FROM Job
WHERE package = (
    SELECT MAX(package)
    FROM Job
    WHERE package < (
        SELECT MAX(package)
        FROM Job
    )
);


-- 10. Show students who received accepted offers
SELECT 
    Student.name,
    Student.branch,
    Offer.package
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
INNER JOIN Offer
    ON Application.application_id = Offer.application_id
WHERE Offer.status = 'Accepted';


-- 11. Find the highest offer package in each branch
SELECT 
    Student.branch,
    MAX(Offer.package) AS highest_package
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
INNER JOIN Offer
    ON Application.application_id = Offer.application_id
GROUP BY Student.branch;


-- 12. Show each company, its job and number of applications
SELECT 
    Company.company_name,
    Job.job_title,
    COUNT(Application.application_id) AS application_count
FROM Company
INNER JOIN Job
    ON Company.company_id = Job.company_id
INNER JOIN Application
    ON Job.job_id = Application.job_id
GROUP BY Company.company_id, Job.job_title;


-- 13. Find students who do not have an accepted offer
SELECT 
    Student.name,
    Student.branch
FROM Student
WHERE NOT EXISTS (
    SELECT 1
    FROM Application
    INNER JOIN Offer
        ON Application.application_id = Offer.application_id
    WHERE Application.student_id = Student.student_id
      AND Offer.status = 'Accepted'
);


-- 14. Overall placement statistics
SELECT 
    (SELECT COUNT(*) FROM Student) AS total_students,

    COUNT(DISTINCT CASE
        WHEN Offer.status = 'Accepted'
        THEN Application.student_id
    END) AS accepted_students,

    MAX(CASE
        WHEN Offer.status = 'Accepted'
        THEN Offer.package
    END) AS highest_accepted_package,

    AVG(CASE
        WHEN Offer.status = 'Accepted'
        THEN Offer.package
    END) AS average_accepted_package

FROM Application
LEFT JOIN Offer
    ON Application.application_id = Offer.application_id;


-- 15. Find the most common skills among students
SELECT 
    Skill.skill_name,
    COUNT(Student_skill.student_id) AS student_count
FROM Student_skill
INNER JOIN Skill
    ON Student_skill.skill_id = Skill.skill_id
GROUP BY Skill.skill_name
ORDER BY student_count DESC;


-- 16. Find students who have both Java and SQL skills
SELECT 
    Student.student_id,
    Student.name
FROM Student
INNER JOIN Student_skill
    ON Student.student_id = Student_skill.student_id
INNER JOIN Skill
    ON Student_skill.skill_id = Skill.skill_id
WHERE Skill.skill_name IN ('Java', 'SQL')
GROUP BY Student.student_id, Student.name
HAVING COUNT(DISTINCT Skill.skill_name) = 2;


-- 17. Count applications by status
SELECT 
    status,
    COUNT(application_id) AS application_count
FROM Application
GROUP BY status;


-- 18. Use a CTE to find students with accepted offers
WITH placed_students AS (
    SELECT 
        Student.name,
        Student.branch,
        Offer.package
    FROM Student
    INNER JOIN Application
        ON Student.student_id = Application.student_id
    INNER JOIN Offer
        ON Application.application_id = Offer.application_id
    WHERE Offer.status = 'Accepted'
)
SELECT *
FROM placed_students;


-- 19. Find jobs with packages above the average package
SELECT 
    job_title,
    package
FROM Job
WHERE package > (
    SELECT AVG(package)
    FROM Job
);


-- 20. Find the highest offer package for each company
SELECT 
    Company.company_name,
    MAX(Offer.package) AS highest_package
FROM Company
INNER JOIN Job
    ON Company.company_id = Job.company_id
INNER JOIN Application
    ON Job.job_id = Application.job_id
INNER JOIN Offer
    ON Application.application_id = Offer.application_id
GROUP BY Company.company_name;


-- 21. Find students with accepted offers and CGPA above 8.5
SELECT 
    Student.name,
    Student.branch,
    Student.cgpa,
    Offer.package
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
INNER JOIN Offer
    ON Application.application_id = Offer.application_id
WHERE Offer.status = 'Accepted'
  AND Student.cgpa > 8.5;


-- 22. Create a view for placed students
DROP VIEW IF EXISTS placed_students;

CREATE VIEW placed_students AS
SELECT 
    Student.name,
    Student.branch,
    Offer.package
FROM Student
INNER JOIN Application
    ON Student.student_id = Application.student_id
INNER JOIN Offer
    ON Application.application_id = Offer.application_id
WHERE Offer.status = 'Accepted';

SELECT *
FROM placed_students;


-- 23. Create an index for faster student application lookup
CREATE INDEX idx_application_student
ON Application(student_id);

SHOW INDEX FROM Application;


-- 24. Demonstrate a transaction and rollback
START TRANSACTION;

UPDATE Application
SET status = 'Selected'
WHERE application_id = 501;

SELECT 
    application_id,
    student_id,
    status
FROM Application
WHERE application_id = 501;

ROLLBACK;


-- 25. Branch-wise placement report
SELECT 
    Student.branch,
    COUNT(DISTINCT Student.student_id) AS total_students,
    COUNT(DISTINCT CASE
        WHEN Offer.status = 'Accepted'
        THEN Student.student_id
    END) AS accepted_students
FROM Student
LEFT JOIN Application
    ON Student.student_id = Application.student_id
LEFT JOIN Offer
    ON Application.application_id = Offer.application_id
GROUP BY Student.branch;


-- 26. Find the top 3 students by CGPA
SELECT 
    name,
    branch,
    cgpa
FROM Student
ORDER BY cgpa DESC
LIMIT 3;


-- 27. Find average CGPA for each branch
SELECT 
    branch,
    AVG(cgpa) AS average_cgpa
FROM Student
GROUP BY branch;


-- 28. Find skills possessed by more than 2 students
SELECT 
    Skill.skill_name,
    COUNT(Student_skill.student_id) AS student_count
FROM Student
INNER JOIN Student_skill
    ON Student.student_id = Student_skill.student_id
INNER JOIN Skill
    ON Student_skill.skill_id = Skill.skill_id
GROUP BY Skill.skill_name
HAVING COUNT(Student_skill.student_id) > 2;


-- 29. Find the number of applications received by each company
SELECT 
    Company.company_name,
    COUNT(Application.application_id) AS application_count
FROM Company
INNER JOIN Job
    ON Company.company_id = Job.company_id
INNER JOIN Application
    ON Job.job_id = Application.job_id
GROUP BY Company.company_name;


-- 30. Final placement summary
SELECT
    (SELECT COUNT(*) FROM Student) AS total_students,

    (SELECT COUNT(*) FROM Application) AS total_applications,

    COUNT(DISTINCT CASE
        WHEN Offer.status = 'Accepted'
        THEN Application.student_id
    END) AS accepted_students,

    MAX(CASE
        WHEN Offer.status = 'Accepted'
        THEN Offer.package
    END) AS highest_accepted_package,

    AVG(CASE
        WHEN Offer.status = 'Accepted'
        THEN Offer.package
    END) AS average_accepted_package

FROM Application
LEFT JOIN Offer
    ON Application.application_id = Offer.application_id;