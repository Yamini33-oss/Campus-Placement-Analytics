CREATE DATABASE IF NOT EXISTS placement_analytics_test;

USE placement_analytics_test;

-- STUDENT TABLE
CREATE TABLE Student(
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    branch VARCHAR(20) NOT NULL,
    cgpa DECIMAL(3,2) CHECK (cgpa BETWEEN 0 AND 10),
    graduation_year INT
);

-- COMPANY TABLE
CREATE TABLE Company(
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(50),
    industry VARCHAR(50) NOT NULL
);

-- JOB TABLE
CREATE TABLE Job(
    job_id INT PRIMARY KEY,
    company_id INT,
    job_title VARCHAR(100) NOT NULL,
    package DECIMAL(10,2) NOT NULL,
    job_type VARCHAR(30),
    FOREIGN KEY (company_id) REFERENCES Company(company_id)
);

-- APPLICATION TABLE
CREATE TABLE Application(
    application_id INT PRIMARY KEY,
    student_id INT,
    job_id INT,
    application_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (job_id) REFERENCES Job(job_id)
);

-- INTERVIEW TABLE
CREATE TABLE Interview(
    interview_id INT PRIMARY KEY,
    application_id INT,
    round_name VARCHAR(50) NOT NULL,
    interview_date DATE NOT NULL,
    result VARCHAR(30) NOT NULL,
    FOREIGN KEY (application_id) REFERENCES Application(application_id)
);

-- OFFER TABLE
CREATE TABLE Offer(
    offer_id INT PRIMARY KEY,
    application_id INT,
    offer_date DATE NOT NULL,
    package DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (application_id) REFERENCES Application(application_id)
);

-- SKILL TABLE
CREATE TABLE Skill(
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(50) UNIQUE NOT NULL
);

-- STUDENT SKILL TABLE
CREATE TABLE Student_skill(
    student_id INT,
    skill_id INT,
    PRIMARY KEY (student_id, skill_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (skill_id) REFERENCES Skill(skill_id)
);