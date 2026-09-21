USE placement_analytics_test;

-- STUDENT DATA
INSERT INTO Student
VALUES
(101,"Neha","neha00@gmail.com","AIML",8.88,2027),
(102,"Priya","priya11@gmail.com","CSE",9.00,2027),
(103,"Rahul","rahul22@gmail.com","ECE",8.20,2027),
(104,"Sneha","sneha33@gmail.com","EEE",7.85,2027),
(105,"Kiran","kiran44@gmail.com","CSE",8.75,2027),
(106,"Ananya","ananya55@gmail.com","AIML",9.20,2027),
(107,"Arjun","arjun66@gmail.com","ECE",7.60,2027),
(108,"Meghana","meghana77@gmail.com","CSE",8.40,2027),
(109,"Rohit","rohit88@gmail.com","EEE",7.25,2027),
(110,"Divya","divya99@gmail.com","AIML",8.95,2027);


-- COMPANY DATA
INSERT INTO Company
VALUES
(201,"TCS","Hyderabad","IT"),
(202,"Deloitte","Bengaluru","Consulting"),
(203,"Infosys","Chennai","IT"),
(204,"Amazon","Bengaluru","E-commerce"),
(205,"Accenture","Pune","IT");


-- JOB DATA
INSERT INTO Job
VALUES
(301,201,"Software Developer",6.50,"Full-Time"),
(302,201,"Data Analyst",5.80,"Full-Time"),
(303,202,"Business Analyst",7.20,"Full-Time"),
(304,202,"Technology Analyst",8.00,"Full-Time"),
(305,203,"Java Developer",6.00,"Full-Time"),
(306,204,"Software Development Engineer",12.00,"Full-Time"),
(307,205,"Data Analyst",7.50,"Full-Time"),
(308,205,"Software Engineer",8.50,"Full-Time");


-- SKILL DATA
INSERT INTO Skill
VALUES
(401,"Java"),
(402,"Python"),
(403,"SQL"),
(404,"React"),
(405,"Machine Learning"),
(406,"Data Structures"),
(407,"Cloud Computing"),
(408,"Communication");


-- STUDENT SKILL DATA
INSERT INTO Student_skill
VALUES
(101,401),
(101,403),
(101,405),

(102,401),
(102,403),
(102,406),

(103,402),
(103,403),

(104,403),
(104,408),

(105,401),
(105,404),
(105,406),

(106,402),
(106,405),
(106,407),

(107,402),
(107,406),

(108,401),
(108,404),
(108,403),

(109,403),
(109,408),

(110,401),
(110,405),
(110,408);


-- APPLICATION DATA
INSERT INTO Application
VALUES
(501,101,301,'2026-08-01','Applied'),
(502,101,306,'2026-08-02','Shortlisted'),
(503,102,304,'2026-08-03','Selected'),
(504,102,303,'2026-08-04','Interview'),
(505,103,302,'2026-08-05','Applied'),
(506,103,305,'2026-08-06','Rejected'),
(507,104,307,'2026-08-07','Applied'),
(508,105,301,'2026-08-08','Shortlisted'),
(509,105,308,'2026-08-09','Interview'),
(510,106,306,'2026-08-10','Selected'),
(511,106,307,'2026-08-11','Applied'),
(512,107,305,'2026-08-12','Rejected'),
(513,108,308,'2026-08-13','Interview'),
(514,109,302,'2026-08-14','Applied'),
(515,110,304,'2026-08-15','Shortlisted');


-- INTERVIEW DATA
INSERT INTO Interview
VALUES
(601,502,'Technical','2026-08-16','Passed'),
(602,503,'Technical','2026-08-17','Passed'),
(603,504,'HR','2026-08-18','Pending'),
(604,508,'Coding','2026-08-19','Passed'),
(605,509,'Technical','2026-08-20','Pending'),
(606,510,'Technical','2026-08-21','Passed'),
(607,513,'HR','2026-08-22','Pending'),
(608,515,'Technical','2026-08-23','Failed');


-- OFFER DATA
INSERT INTO Offer
VALUES
(701,503,'2026-08-25',8.00,'Accepted'),
(702,510,'2026-08-26',12.00,'Accepted'),
(703,504,'2026-08-27',7.20,'Pending'),
(704,502,'2026-08-28',6.50,'Rejected'),
(705,515,'2026-08-29',8.00,'Accepted');