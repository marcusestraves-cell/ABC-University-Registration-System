# ABC University Course Registration System

## Project Overview

A centralized relational database system for ABC University to manage departments, lecturers, students, courses, semesters, course registrations, and academic results. Designed and normalized to 3NF to eliminate spreadsheet duplication and enforce referential integrity.

## Database Tables

- **Department:** Academic departments (`department_id` PK)
- **Lecturer:** Faculty members assigned to departments (`lecturer_id` PK, `department_id` FK)
- **Student:** Student profiles and departments (`student_id` PK, `department_id` FK)
- **Course:** Course catalog, credits, and assigned lecturers (`course_id` PK, `department_id` FK, `lecturer_id` FK)
- **Semester:** Academic terms and date ranges (`semester_id` PK)
- **Registration:** Resolves M:N between Student and Course across Semesters (`registration_id` PK, `student_id` FK, `course_id` FK, `semester_id` FK)
- **Result:** Stores numeric scores and letter grades (`result_id` PK, `registration_id` FK)

## Tools Used

- MySQL 8.0 / MySQL Workbench (Database implementation, testing, backup/restore)
- dbForge Studio for MySQL (Automated database documentation)
- Microsoft Excel (Data Dictionary)
- PlantUML / Draw.io (ER Diagram)
- Git & GitHub (Version control)

## Installation & Setup Instructions

1. **Clone the repository:**
   ```bash
   git clone https://github.com/marcusestraves-cell/ABC-University-Registration-System.git
   cd ABC-University-Registration-System
   ```
2. **Open MySQL Workbench** (or MySQL CLI) and connect to your local MySQL 8.0 server.
3. **Create and populate the database:**
   - Open `University_Registration_System_SQL.sql` (in the SQL folder).
   - Execute the entire script to create the `abc_university` schema, all 7 tables, constraints, sample records, and verification queries.
4. **Verify installation:**
   - Run `SHOW TABLES;` and `SELECT * FROM Registration;` to confirm all 7 tables and sample data are loaded properly.
5. **Testing & Maintenance (optional):**
   - Review the testing scripts and backup/restore evidence in `Testing and Maintenance/` to verify constraint enforcement and database recovery.

## Repository Information & Folder Structure

- **GitHub Repository:** https://github.com/marcusestraves-cell/ABC-University-Registration-System
- **Author:** Marcus Dayawon

```text
ABC-University-Registration-System/
├── Database Design/
├── SQL Implementation/
│   └── University_Registration_System_SQL.sql
├── Testing and Maintenance/
├── Documentation/
├── README.md
└── University_Course_Registration_Final_Report.pdf
```
