
# 🏥 Hospital Management System (HMS)

<p align="center">
  <strong>A Relational Database Design & Implementation Project</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Language-SQL-0D9488?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Project-Academic-64748B?style=for-the-badge" />
</p>

<p align="center">
  A centralized relational database designed to organize hospital operations,
  manage patient information, and maintain relationships between medical
  and administrative records.
</p>

---


---

## 📖 Table of Contents

- [Project Overview](#-project-overview)
- [Project Objectives](#-project-objectives)
- [System Users](#-system-users)
- [Database Architecture](#-database-architecture)
- [Entity Relationship Diagram](#-entity-relationship-diagram)
- [Database Design Highlights](#-database-design-highlights)
- [Hospital Workflow](#-hospital-workflow)
- [Technologies](#-technologies)
- [Project Structure](#-project-structure)
- [Installation and Setup](#-installation-and-setup)
- [Project Requirements](#-project-requirements)
- [Development Status](#-development-status)
- [Project Scope](#-project-scope)

---

## 📌 Project Overview

The **Hospital Management System (HMS)** is a relational database project developed using MySQL to organize and manage hospital information through a centralized database.

Hospital operations involve interconnected information such as patient profiles, doctors, appointments, diagnoses, prescriptions, medicines, admissions, rooms, and billing records.

Managing these records separately can lead to duplicated information, inconsistent data, and inefficient information retrieval.

This project addresses these challenges through a structured relational database that connects hospital operations using primary keys, foreign keys, and integrity constraints.

**Main Objective:** Build a structured database that supports the patient's journey from registration and consultation to treatment, admission, and payment.

## 🎯 Project Objectives

- Centralize hospital information in a relational database.
- Maintain accurate patient and doctor records.
- Organize appointments and scheduling information.
- Record diagnoses and prescription details.
- Manage medicine information and stock quantities.
- Track hospital rooms and patient admissions.
- Maintain billing records and payment statuses.
- Enforce data integrity through relational constraints.
- Support efficient information retrieval using SQL.

## 👥 System Users

| User Role     | Responsibilities                                   |
| ------------- | -------------------------------------------------- |
| Receptionist  | Patient registration, appointments, and admissions |
| Doctor        | Patient consultation, diagnoses, and prescriptions |
| Nurse         | Patient admissions and room monitoring             |
| Pharmacist    | Medicine information and prescription processing   |
| Billing Clerk | Billing and payment records                        |
| Administrator | Departments, doctors, and hospital information     |

## 🗄️ Database Architecture

The database is implemented using MySQL and consists of **11 relational tables**, organized into four functional areas.

| Functional Area                | Tables                                             |
| ------------------------------ | -------------------------------------------------- |
| People & Departments           | `patients`, `doctors`, `departments`               |
| Appointments & Medical Records | `appointments`, `diagnoses`                        |
| Medication & Prescriptions     | `medicines`, `prescriptions`                       |
| Admissions & Billing           | `rooms`, `admissions`, `bills`, `bill_item`        |

### Database Table Descriptions

| Table                | Purpose                                                    |
| -------------------- | ---------------------------------------------------------- |
| `departments`        | Stores hospital department information.                    |
| `doctors`            | Stores doctors and their department assignments.           |
| `patients`           | Stores patient profiles and personal information.          |
| `appointments`       | Records patient appointments and scheduling details.       |
| `diagnoses`          | Stores diagnoses associated with appointments.             |
| `medicines`          | Maintains medicine information, prices, and stock.         |
| `prescriptions`      | Connects diagnoses with prescription records.              |
| `rooms`              | Stores room types, capacity, and daily rates.              |
| `admissions`         | Records patient stays and room assignments.                |
| `bills`              | Stores patient billing information and payment statuses.   |
| `bill_item`          | A service charge (Consultation, Staying, Medicine)         |   

## 🔗 Entity Relationship Diagram

The following diagram illustrates the main relationships between the database tables.

```mermaid
erDiagram
    DEPARTMENT ||--o{ DOCTOR : employs
    PATIENT ||--o{ APPOINTMENT : books
    DOCTOR ||--o{ APPOINTMENT : handles
    APPOINTMENT ||--o| DIAGNOSIS : results_in
    DOCTOR ||--o{ DIAGNOSIS : records
    DIAGNOSIS ||--o{ PRESCRIPTION : has
    DOCTOR ||--o{ PRESCRIPTION : writes
    MEDICINE ||--o{ PRESCRIPTION : listed_in
    PATIENT ||--o{ ADMISSION : has
    DOCTOR ||--o{ ADMISSION : manages
    ROOM ||--o{ ADMISSION : hosts
    PATIENT ||--o{ BILLING : receives
    BILLING ||--|{ BILL_ITEM : contains
    APPOINTMENT |o--o{ BILL_ITEM : charged_in
    ADMISSION |o--o{ BILL_ITEM : charged_in
    PRESCRIPTION |o--o{ BILL_ITEM : charged_in
 
    DEPARTMENT {
        int dept_ID PK
        string dept_name
        string dept_location
        string dept_phoneNumber
    }
    DOCTOR {
        int doctor_ID PK
        string doctor_name
        string specialization
        string phone_number
        string email
        int dept_ID FK
    }
    PATIENT {
        int patient_ID PK
        string patient_name
        string gender
        date date_of_birth
        string phone_number
        string address
        string blood_type
    }
    APPOINTMENT {
        int appointment_ID PK
        time appoint_time
        date appoint_date
        int doctor_ID FK
        int patient_ID FK
        string status
    }
    DIAGNOSIS {
        int diagnosis_ID PK
        string diagnosis
        text notes
        date diagnosis_date
        int appointment_ID FK
        int doctor_ID FK
    }
    MEDICINE {
        int medicine_ID PK
        string name
        decimal unit_price
        int stock_qty
    }
    PRESCRIPTION {
        int prescription_ID PK
        int diagnosis_ID FK
        int medicine_ID FK
        int doctor_ID FK
        int duration
        string dose
    }
    ROOM {
        int room_ID PK
        string room_number
        string room_type
        int bed_count
    }
    ADMISSION {
        int admission_ID PK
        int patient_ID FK
        int room_ID FK
        int doctor_ID FK
        date admit_date
        date discharge_date
        decimal daily_rate
    }
    BILLING {
        int bill_ID PK
        int patient_ID FK
        date bill_date
        string payment_status
    }
    BILL_ITEM {
        int bill_item_ID PK
        int bill_ID FK
        int appointment_ID FK
        int admission_ID FK
        int prescription_ID FK
        decimal unit_price
        int quantity
    }
```

### Key Relationships

- One department can employ multiple doctors.
- One patient can book multiple appointments.
- One doctor can handle multiple appointments.
- One appointment can have multiple diagnoses.
- One diagnosis can have multiple prescriptions.
- One prescription can contain multiple prescription items.
- One medicine can appear in multiple prescription items.
- One patient can have multiple admissions over time.
- One room can be assigned to multiple admissions over time.
- One patient can have multiple billing records.

The `prescription_items` table resolves the many-to-many relationship between prescriptions and medicines.

## ⚙️ Database Design Highlights

The database implementation applies several SQL features to maintain data integrity and consistency.

| SQL Feature         | Application                                            |
| ------------------- | ------------------------------------------------------ |
| Primary Keys        | Unique identification of records                       |
| Foreign Keys        | Relationships between tables                           |
| AUTO_INCREMENT      | Automatic identifier generation                        |
| UNIQUE              | Prevents duplicate values                              |
| NOT NULL            | Ensures required information                           |
| DEFAULT             | Provides predefined values                             |
| ENUM                | Restricts values to predefined categories              |
| CHECK               | Validates data conditions                              |
| TIMESTAMP           | Tracks record creation and updates                     |
| Generated Columns   | Automatically calculates values based on other columns |
| Referential Actions | Controls related record updates and deletions          |

### Important Database Constraints

Some notable implementation decisions include:

- Appointment end times must be later than start times.
- Unique constraints prevent matching active appointment start-time slots for the same doctor or patient.
- Cancelled and no-show appointments release their reserved slots through a generated column.
- A patient can have only one open admission at a time.
- Discharge dates cannot precede admission dates.
- Medicine prices and billing amounts cannot be negative.
- Prescription quantities must be greater than zero.
- Prescription items are deleted when their parent prescription is deleted.

## 🔄 Hospital Workflow

### Outpatient Workflow

1. Patient registration.
2. Appointment scheduling.
3. Doctor consultation.
4. Diagnosis recording.
5. Prescription creation.
6. Medicine dispensing.
7. Billing and payment.

### Inpatient Workflow

1. Patient admission.
2. Room assignment.
3. Medical treatment and observation.
4. Discharge recording.
5. Final billing and payment.

## 🛠️ Technologies

| Technology      | Purpose                               |
| --------------- | ------------------------------------- |
| MySQL           | Relational database management        |
| SQL             | Database definition and manipulation  |
| ERDPlus         | ERD and relational model design       |
| Git             | Version control                       |
| GitHub          | Source code hosting and collaboration |
| MySQL Workbench | Database development and execution    |

## 📂 Project Structure

```text
Database-Project/
│
├── DDL & DML/
│   ├── ddl01.sql (first draft)
│   └── SQL (DDL).sql (second draft)
|   └── hsopital_ddl.sql (current DDL)
|   └── HMS.sql (DML)
│
├── ERD and RM/
│   ├── ERD.erdplus
│   ├── RM.erdplus
│   └── Requirement Analyse.pdf
│
├── Reference/
│   ├── ENTITY explain.pdf
│   ├── PLAN.pdf
│   ├── Requirement Analyse.pdf
│   ├── Why using Database.pdf
│   └── Work flow.pdf
│
├── Hospital database requirements.pptx
├── Requirement Presentation Script.pdf
├── hospital_database_talk_overview.png
│
└── README.md
```

## 🚀 Installation and Setup

### Prerequisites

- MySQL Server 8.0 or a compatible version.
- MySQL Workbench or another MySQL client.
- Git installed on your computer.

### 1. Clone the Repository

```bash
git clone https://github.com/Rith-cyber-dot/Database-Project.git
```

### 2. Navigate to the Project

```bash
cd Database-Project
```

### 3. Open the Main DDL File

Navigate to:

```text
DDL & DML/ddl01.sql
```

Open this file in MySQL Workbench.

### 4. Execute the SQL Script

Execute the script to create the database and its 11 tables.

The database name is:

```sql
hospital_management_system
```

### 5. Verify the Database

```sql
USE hospital_management_system;

SHOW TABLES;
```

The output should display the 11 created tables.

**Note:** Review the SQL script before execution. Running it again without removing the existing database may result in errors because the current script uses `CREATE DATABASE` without `IF NOT EXISTS`.

## 📋 Project Requirements

The project targets the following academic requirements:

| Requirement     | Description                                 |
| --------------- | ------------------------------------------- |
| Database Design | ERD and Relational Model                    |
| Database Tables | At least 8 tables                           |
| Sample Data     | At least 25 records per table               |
| Data Integrity  | Primary keys, foreign keys, and constraints |
| DML Operations  | INSERT, UPDATE, and DELETE                  |
| Data Retrieval  | 5–8 meaningful SELECT queries               |
| Testing         | Database implementation and validation      |
| Documentation   | Technical documentation and presentation    |

## 📈 Development Status

| Component                   | Status                           |
| --------------------------- | -------------------------------- |
| Requirement Analysis        | Completed                        |
| Entity Relationship Diagram | Initial design completed         |
| Relational Model            | Initial design completed         |
| DDL Implementation          | Revised implementation available |
| DML and Sample Data         | To be verified                   |
| SELECT Queries              | To be verified                   |
| Testing and Validation      | To be verified                   |
| Final Documentation         | In progress                      |

*Update this table as development progresses.*

## 🎓 Project Scope

This project focuses on relational database design, SQL implementation, and data management for a simplified Hospital Management System.

It demonstrates how relational databases can organize interconnected hospital information while maintaining data integrity and supporting common operational workflows.

This is an academic database project rather than a complete production-ready hospital application.

Advanced features such as insurance processing, laboratory management, authentication, and graphical user interfaces are outside the current scope.

All sample patient information should be fictional and used for educational purposes only.

---


**🏥 Hospital Management System (HMS)**

*Database Design & Implementation Project*

Developed for educational purposes.

