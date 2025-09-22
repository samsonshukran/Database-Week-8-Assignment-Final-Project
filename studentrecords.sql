-- =====================================================
-- DATABASE: Student Records Management System
-- =====================================================

CREATE DATABASE  StudentRecords;
USE StudentRecords;

-- =====================================================
-- 1. Departments Table
-- =====================================================
CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO Departments (DepartmentName) VALUES
('Computer Science'),
('Mathematics'),
('Business Administration'),
('Public Health'),
('Hospitality & Tourism');

SELECT * FROM Departments;






-- =====================================================
-- 2. Students Table
-- =====================================================
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT,
    CONSTRAINT FK_Student_Department FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Students data 
INSERT INTO Students (FirstName, LastName, DateOfBirth, Email, DepartmentID) VALUES
('Brian','Otieno','2000-05-15','brian.otieno@example.com',1),
('Faith','Njeri','2001-08-09','faith.njeri@example.com',2),
('Neema','Kimaro','2002-03-11','neema.kimaro@example.com',3),
('Michael','Johnson','1999-12-03','michael.johnson@example.com',4),
('Peter','Mwangi','2001-01-25','peter.mwangi@example.com',1),
('Aisha','Mwinyi','2000-07-18','aisha.mwinyi@example.com',5),
('Kevin','Mutiso','2002-09-02','kevin.mutiso@example.com',2),
('Mary','Omondi','2000-11-14','mary.omondi@example.com',4),
('Hassan','Juma','2001-04-07','hassan.juma@example.com',3),
('Lucy','Brown','2002-08-16','lucy.brown@example.com',1),
('Daniel','Cheruiyot','1999-06-29','daniel.cheruiyot@example.com',2),
('Sophia','Bwire','2001-02-20','sophia.bwire@example.com',5),
('Andrew','Rajab','2000-10-03','andrew.rajab@example.com',1),
('Stella','Mkapa','2002-01-17','stella.mkapa@example.com',3),
('Victor','Ndegwa','2000-05-22','victor.ndegwa@example.com',4),
('Angela','Smith','2001-03-30','angela.smith@example.com',1),
('Samwel','Lemiso','2000-09-09','samwel.lemiso@example.com',5),
('Paul','Mutuku','2001-06-28','paul.mutuku@example.com',2),
('Halima','Bakari','2002-12-04','halima.bakari@example.com',4),
('Grace','Massawe','2001-05-19','grace.massawe@example.com',3),
('John','Williams','1999-08-12','john.williams@example.com',1),
('Mercy','Chebet','2002-02-25','mercy.chebet@example.com',2),
('Joseph','Barasa','2001-11-05','joseph.barasa@example.com',3),
('Aliyah','Moses','2000-10-14','aliyah.moses@example.com',5),
('Peter','Ndungu','2001-07-06','peter.ndungu@example.com',1),
('Rashid','Makame','2000-06-11','rashid.makame@example.com',4),
('Florence','Mboya','2002-03-02','florence.mboya@example.com',2),
('David','Harrison','1999-12-28','david.harrison@example.com',3),
('Fatma','Shali','2001-10-13','fatma.shali@example.com',1),
('George','Mutua','2002-08-01','george.mutua@example.com',2),
('Irene','Karimi','2001-09-27','irene.karimi@example.com',4),
('Steven','Benson','2000-07-08','steven.benson@example.com',5),
('Fahad','Mzee','2002-11-21','fahad.mzee@example.com',1),
('Winnie','Naliaka','2001-12-09','winnie.naliaka@example.com',2),
('Elizabeth','Johnson','1999-05-14','elizabeth.johnson@example.com',3),
('Raymond','Mwangi','2000-04-22','raymond.mwangi@example.com',4),
('Zainab','Omar','2001-01-10','zainab.omar@example.com',1),
('Patrick','Smith','2002-06-04','patrick.smith@example.com',3),
('Alice','Chirau','2000-09-16','alice.chirau@example.com',5),
('Brian','Luvai','2001-11-11','brian.luvai@example.com',4),
('Miriam','Kapinga','2002-03-08','miriam.kapinga@example.com',2),
('Henry','Musa','2000-08-25','henry.musa@example.com',1),
('Diana','Kamau','2001-10-02','diana.kamau@example.com',3),
('Raphael','Simba','2000-02-14','raphael.simba@example.com',5),
('Brenda','Mwajuma','2002-07-30','brenda.mwajuma@example.com',1),
('Caleb','Njoroge','2001-05-12','caleb.njoroge@example.com',2),
('Angela','Hassan','2000-06-06','angela.hassan@example.com',4),
('Tom','Scott','1999-11-20','tom.scott@example.com',3),
('Lilian','Omondi','2002-08-19','lilian.omondi@example.com',1),
('Stephen','Okoth','2001-09-15','stephen.okoth@example.com',5);

SELECT COUNT(*) AS Total_Students FROM Students;










-- =====================================================
-- 3. Instructors Table
-- =====================================================
CREATE TABLE Instructors (
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT,
    CONSTRAINT FK_Instructor_Department FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

INSERT INTO Instructors (FirstName, LastName, Email, DepartmentID) VALUES
('Hassan','Ali','hassan.ali@university.ac.ke',1),
('Elizabeth','Johnson','elizabeth.johnson@university.ac.ke',2),
('Omar','Mwajuma','omar.mwajuma@university.ac.ke',3),
('Mary','Nyerere','mary.nyerere@university.ac.ke',4),
('James','Banda','james.banda@university.ac.ke',5);

SELECT * FROM Instructors;





-- =====================================================
-- 4. Courses Table
-- =====================================================
CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    InstructorID INT,
    CONSTRAINT FK_Course_Department FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    CONSTRAINT FK_Course_Instructor FOREIGN KEY (InstructorID)
        REFERENCES Instructors(InstructorID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

INSERT INTO Courses (CourseName, DepartmentID, InstructorID) VALUES
('Database Systems', 1, 1),
('Web Development', 1, 1),
('Linear Algebra', 2, 2),
('Statistics I', 2, 2),
('Business Ethics', 3, 3),
('Accounting Principles', 3, 3),
('Epidemiology Basics', 4, 4),
('Nutrition & Health', 4, 4),
('Hotel Management', 5, 5),
('Tourism Studies', 5, 5);

SELECT COUNT(*) AS Total_Courses FROM Courses;







-- =====================================================
-- 5. Enrollments Table
-- =====================================================
CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Grade CHAR(2),
    CONSTRAINT FK_Enrollment_Student FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT FK_Enrollment_Course FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT UC_StudentCourse UNIQUE (StudentID, CourseID)
);

INSERT INTO Enrollments (StudentID, CourseID, Grade) VALUES
(1, 1, 'A'), (1, 3, 'B'), (2, 2, 'A'), (3, 5, 'B'), (4, 1, NULL),
(5, 3, NULL), (6, 4, 'A'), (7, 7, 'B'), (8, 9, 'A'), (9, 6, 'A'),
(10, 2, 'B'), (11, 3, NULL), (12, 10, 'A'), (13, 8, NULL), (14, 5, NULL),
(15, 6, 'B'), (16, 4, NULL), (17, 7, NULL), (18, 9, NULL), (19, 2, 'A');

SELECT COUNT(*) AS Total_Enrollments FROM Enrollments;






-- =====================================================
-- FINAL REPORT QUERY 
-- =====================================================
SELECT 
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    d.DepartmentName,
    c.CourseName,
    e.EnrollmentDate,
    e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
LEFT JOIN Departments d ON s.DepartmentID = d.DepartmentID
ORDER BY s.StudentID, e.EnrollmentDate;
