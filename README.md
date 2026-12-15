# Atlas Student Information System (Atlas SIS)

A web-based University Student Information and Course Registration System built with **Java (Servlets & JSP)**, **MySQL**, and **JDBC**, organized around **MVC (Model-View-Controller)**, **Service**, and **Repository** design patterns.

## Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [Architecture & Project Structure](#architecture--project-structure)
- [Database Schema](#database-schema)
- [Tech Stack](#tech-stack)
- [Setup & Configuration](#setup--configuration)
- [Running the Application](#running-the-application)
- [Design Notes & Limitations](#design-notes--limitations)

## Overview

**Atlas SIS** provides a centralized academic portal where students can register accounts, log in, enroll in courses with prerequisite checks, reserve library study slots, and view notifications. Data persistence is backed by a local **MySQL** database (`atlas_sis_db`) accessed via **JDBC** through dedicated repository classes.

## Key Features

- **Account Registration & Authentication:** Student sign-up (`register-account.jsp`) and portal sign-in (`login.jsp`) handled through `AccountServlet` and `StudentRepository` against MySQL.
- **Course Registration & Prerequisite Validation:** Validates whether a student has completed required prerequisite courses (`completed_courses`) before allowing enrollment, separating business rules in `RegistrationService` from controller and database layers.
- **Library Seat Reservations:** Supports booking library study zones and time slots (`library_reservations`) persisted in MySQL.
- **Student Notifications:** Stores and surfaces student activity notifications (`student_notifications`) in the portal.
- **Student Portal UI (`index.jsp`):** Interactive dashboard layout with summary modals, course registration workflows, and light/dark theme support.

## Architecture & Project Structure

```text
Atlas_Student_Information_System/
├── Web Pages/
│   ├── index.jsp
│   ├── login.jsp
│   ├── register-account.jsp
│   ├── result.jsp
│   └── WEB-INF/
│       └── web.xml
└── Source Packages/
    ├── com.atlas.sis.controller
    │   ├── AccountServlet.java
    │   ├── RegistrationServlet.java
    │   └── StudentServlet.java
    ├── com.atlas.sis.model
    │   ├── Course.java
    │   └── Student.java
    ├── com.atlas.sis.repository
    │   ├── DatabaseConnection.java
    │   ├── CourseRepository.java
    │   ├── LibraryReservationRepository.java
    │   └── StudentRepository.java
    └── com.atlas.sis.service
        └── RegistrationService.java

 * Model (com.atlas.sis.model): Core domain entities (Student, Course).
 * Repository (com.atlas.sis.repository): JDBC connection management (DatabaseConnection) and SQL data-access logic (StudentRepository, LibraryReservationRepository, CourseRepository).
 * Service (com.atlas.sis.service): Business logic and prerequisite validation (RegistrationService).
 * Controller (com.atlas.sis.controller): HTTP request and response handling via Servlets (AccountServlet, RegistrationServlet, StudentServlet).
 * View (Web Pages): JSP pages (index.jsp, login.jsp, register-account.jsp, result.jsp) for user interaction and result display.
Database Schema
The application uses MySQL database atlas_sis_db with four tables:
| Table | Purpose |
|---|---|
| students | Stores student ID, full name, and login password |
| completed_courses | Tracks completed course codes per student for prerequisite checks |
| library_reservations | Stores reserved study zones, time slots, and timestamps per student |
| student_notifications | Stores notification messages and timestamps for students |
Run the following SQL script in MySQL Workbench or the MySQL command-line client to initialize the database and seed a sample student record:
CREATE DATABASE IF NOT EXISTS atlas_sis_db;
USE atlas_sis_db;

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    password VARCHAR(120) NOT NULL
);

CREATE TABLE IF NOT EXISTS completed_courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_code VARCHAR(30) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS library_reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    study_zone VARCHAR(150) NOT NULL,
    time_slot VARCHAR(80) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS student_notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    message VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT IGNORE INTO students (student_id, full_name, password)
VALUES (240504505, 'Phoo Thet Chal', '12345');

INSERT IGNORE INTO completed_courses (student_id, course_code)
VALUES (240504505, 'CS101');

Tech Stack
 * Language: Java (Servlets & JSP)
 * Database & Driver: MySQL Server 8.x (atlas_sis_db), JDBC, MySQL Connector/J (8.4.0)
 * Application Server & IDE: Apache Tomcat, Apache NetBeans IDE
 * Frontend: HTML5, CSS3, Bootstrap
Setup & Configuration
 * Add the MySQL JDBC Dependency (pom.xml):
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>

 * Configure Database Connection (DatabaseConnection.java):
Update com.atlas.sis.repository.DatabaseConnection with your MySQL host, database name, user, and password:
private static final String DB_URL = "jdbc:mysql://localhost:3306/atlas_sis_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String DB_USER = "root";
private static final String DB_PASS = "12345";

Running the Application
 * Ensure the MySQL service (such as MySQL80 on Windows) is running.
 * Open the project in Apache NetBeans IDE with Apache Tomcat configured.
 * Run Run > Clean and Build Project (Shift + F11) and confirm BUILD SUCCESS.
 * Run the project and open the portal in your browser (default sample credentials: ID 240504505, password 12345).
Design Notes & Limitations
 * Built as an academic/course project for local development and demonstration.
 * Passwords and database credentials in the local configuration are set up for development testing and should be externalized and hashed before any production deployment.

