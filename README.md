# Campus Placement Analytics

A SQL-based database project designed to manage and analyze campus placement data such as students, companies, jobs, applications, interviews, offers, and student skills.

## 📌 Project Overview

The Campus Placement Analytics System stores placement-related information in a relational database and uses SQL queries to generate useful insights.

The project demonstrates practical SQL concepts including:

- Database and table creation
- Primary and foreign keys
- Constraints
- Data insertion
- Joins
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- Nested subqueries
- Common Table Expressions (CTE)
- Views
- Indexes
- Transactions and Rollback
- CASE expressions
- Analytical queries

## 🛠️ Technologies Used

- MySQL 8.0
- MySQL Workbench
- SQL
- Visual Studio Code
- GitHub

## 🗂️ Database Structure

The database contains 8 main tables:

| Table | Purpose |
|---|---|
| Student | Stores student details |
| Company | Stores company information |
| Job | Stores available job positions |
| Application | Stores student job applications |
| Interview | Stores interview details |
| Offer | Stores placement offers |
| Skill | Stores available skills |
| Student_skill | Connects students with their skills |

## 🔗 Relationships

- One student can submit multiple applications.
- One job can receive multiple applications.
- One company can have multiple jobs.
- One application can have multiple interviews.
- One application can have an offer.
- A student can have multiple skills.
- A skill can belong to multiple students.

The `Student_skill` table acts as a junction table between `Student` and `Skill`.

## 📊 Analytics Performed

The project includes SQL queries to analyze:

1. Students and their applied jobs
2. Selected students
3. Highest job package
4. Average package by branch
5. Most applied-for job
6. Most applied-for company
7. Branch with the highest number of selected applications
8. Students who applied for multiple jobs
9. Second-highest package
10. Students with accepted offers
11. Highest offer package by branch
12. Company-wise job and application analysis
13. Students without accepted offers
14. Overall placement statistics
15. Most common student skills
16. Students having both Java and SQL skills
17. Application status distribution
18. CTE-based placement analysis
19. Jobs above the average package
20. Highest offer package by company
21. Accepted offers for students with CGPA above 8.5
22. View for placed students
23. Index for application lookup
24. Transaction and rollback demonstration
25. Branch-wise placement report
26. Top 3 students by CGPA
27. Average CGPA by branch
28. Skills possessed by more than two students
29. Company-wise application count
30. Final placement summary

## 📁 Project Structure

```text
Campus-Placement-Analytics/
│
├── README.md
│
├── ER-Diagram/
│   └── placement_er_diagram.png
│
├── screenshots/
│   ├── database_tables.png
│   ├── placement_summary.png
│   ├── company_analysis.png
│   ├── skill_analysis.png
│   └── branch_placement_report.png
│
└── sql/
    ├── 01_database_schema.sql
    ├── 02_insert_data.sql
    └── 03_analytics_queries.sql
```

▶️ How to Run the Project
1. Create the database and tables

Open 01_database_schema.sql in MySQL Workbench and execute the script.

This creates the database and all required tables.

2. Insert the data

Open 02_insert_data.sql.

Make sure the correct database is selected and execute the script.

This inserts students, companies, jobs, applications, interviews, offers, and skills.

3. Run the analytics

Open 03_analytics_queries.sql.

Execute the queries to generate placement and skill-related insights.

## 📸 Project Screenshots

### Database Tables
![Database Tables](screenshots/database_tables.png)

### Overall Placement Summary
![Placement Summary](screenshots/placement_summary.png)

### Company Analysis
![Company Analysis](screenshots/company_analysis.png)

### Skill Analysis
![Skill Analysis](screenshots/skill_analysis.png)

### Branch-wise Placement Report
![Branch Placement Report](screenshots/branch_placement_report.png)

## 🧩 ER Diagram

![ER Diagram](ER-Diagram/placement_er_diagram.png)

🎯 Key Insights

The database can be used to identify:

Total number of students and applications
Number of students receiving accepted offers
Highest accepted package
Average accepted package
Application trends across companies
Popular student skills
Branch-wise placement information
Students with specific skill combinations
Jobs with packages above the overall average
📚 SQL Concepts Demonstrated

This project provides practical implementation of SQL concepts including:

DDL
DML
Constraints
Primary Keys
Foreign Keys
Joins
Aggregate Functions
GROUP BY
HAVING
Subqueries
Nested Subqueries
CTE
Views
Indexes
Transactions
ROLLBACK
CASE
String Functions
Date Functions
COALESCE
UNION
👩‍💻 Author

Yamini Kotturi

B.Tech CSE | AI & ML
<!---LeetCode Topics Start-->
# LeetCode Topics
## Array
|  |
| ------- |
| [2053-kth-distinct-string-in-an-array](https://github.com/Yamini33-oss/Campus-Placement-Analytics/tree/master/2053-kth-distinct-string-in-an-array) |
## Hash Table
|  |
| ------- |
| [2053-kth-distinct-string-in-an-array](https://github.com/Yamini33-oss/Campus-Placement-Analytics/tree/master/2053-kth-distinct-string-in-an-array) |
## String
|  |
| ------- |
| [2053-kth-distinct-string-in-an-array](https://github.com/Yamini33-oss/Campus-Placement-Analytics/tree/master/2053-kth-distinct-string-in-an-array) |
## Counting
|  |
| ------- |
| [2053-kth-distinct-string-in-an-array](https://github.com/Yamini33-oss/Campus-Placement-Analytics/tree/master/2053-kth-distinct-string-in-an-array) |
## Binary Search
|  |
| ------- |
| [0278-first-bad-version](https://github.com/Yamini33-oss/Campus-Placement-Analytics/tree/master/0278-first-bad-version) |
## Interactive
|  |
| ------- |
| [0278-first-bad-version](https://github.com/Yamini33-oss/Campus-Placement-Analytics/tree/master/0278-first-bad-version) |
<!---LeetCode Topics End-->