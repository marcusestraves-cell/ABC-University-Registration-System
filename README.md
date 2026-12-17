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
   cd <your-repo-name>
   ```
