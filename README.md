# 🎓 Student Records Management System

This project is a **sample university database** built in **MySQL**.  
It manages **students, instructors, departments, courses, and enrollments** with realistic data-simulating a real-world institution.

---

## 📂 Project Structure
- **StudentRecords.sql** → Main SQL file with all `CREATE TABLE`, `INSERT`, and `SELECT` queries
- **README.md** → This file (project description)

---

## 📊 Database Schema

### 1️⃣ Departments
Stores the 5 departments in the institution:
- Computer Science
- Mathematics
- Business Administration
- Public Health
- Hospitality & Tourism

### 2️⃣ Students  
There are 50 students enrolled
Stores student information such as name, date of birth, email, and department affiliation.


### 3️⃣ Instructors
5 instructors, each linked to a department.

### 4️⃣ Courses
10 courses linked to their department and instructor.

### 5️⃣ Enrollments
Represents students taking courses, with:
- `EnrollmentDate` (auto-generated via `DEFAULT CURRENT_TIMESTAMP`)
- `Grade` (A, B, NULL)


