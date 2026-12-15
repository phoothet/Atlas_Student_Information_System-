# Atlas Student Information System (Atlas SIS)

> A web-based University Student Information and Course Registration System built with **Java (Servlets & JSP)**, **MySQL**, and **JDBC**, following **MVC (Model-View-Controller)**, **Service**, and **Repository** design patterns.

---

## Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [System Architecture](#system-architecture)
- [Database Schema](#database-schema)
- [Tech Stack](#tech-stack)
- [Setup & Configuration](#setup--configuration)
- [Running the Application](#running-the-application)
- [Notes & Limitations](#notes--limitations)

---

## Overview

**Atlas SIS** centralizes core student workflows into a single web portal: creating and authenticating student accounts, enrolling in courses with prerequisite checks, booking library study slots, and viewing student notifications. Persistence is handled by **MySQL** (`atlas_sis_db`) through **JDBC** repository classes.

---

## Key Features

- **Account Registration & Authentication:** Student registration (`register-account.jsp`) and portal login (`login.jsp`) handled via `AccountServlet` and `StudentRepository` backed by MySQL.
- **Course Registration & Prerequisite Validation:** Validates completed courses (`completed_courses`) before allowing course enrollment, separating business rules in `RegistrationService` from HTTP controllers and SQL queries.
- **Library Seat Reservations:** Books study zones and time slots (`library_reservations`) with persistence in MySQL.
- **Student Notifications:** Stores and surfaces student notifications (`student_notifications`) inside the portal.
- **Student Portal Interface (`index.jsp`):** Dashboard views, summary modals, and light/dark theme support.

---

## System Architecture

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

| Layer | Package / Location | Responsibility |
|---|---|---|
| Model | com.atlas.sis.model | Domain classes (Student, Course) |
| Repository | com.atlas.sis.repository | JDBC connections (DatabaseConnection) and MySQL data access (StudentRepository, LibraryReservationRepository, CourseRepository) |
| Service | com.atlas.sis.service | Business logic and prerequisite checks (RegistrationService) |
| Controller | com.atlas.sis.controller | Servlet request/response routing (AccountServlet, RegistrationServlet, StudentServlet) |
| View | Web Pages | JSP pages (index.jsp, login.jsp, register-account.jsp, result.jsp) |
Database Schema
Database name: atlas_sis_db
| Table | Description |
|---|---|
| students | Student ID, full name, and login password |
| completed_courses | Passed course codes per student for prerequisite validation |
| library_reservations | Reserved study zones, time slots, and timestamps per student |
| student_notifications | Notification messages and timestamps for students |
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
 * Server & IDE: Apache Tomcat, Apache NetBeans IDE
 * Frontend: HTML5, CSS3, Bootstrap
Setup & Configuration
1. MySQL JDBC Dependency (pom.xml)
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>

2. Database Connection (DatabaseConnection.java)
private static final String DB_URL = "jdbc:mysql://localhost:3306/atlas_sis_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String DB_USER = "root";
private static final String DB_PASS = "12345";

Running the Application
 * Start the MySQL service (MySQL80 on Windows) and verify atlas_sis_db exists.
 * Open the project in Apache NetBeans IDE with Apache Tomcat configured.
 * Run Run > Clean and Build Project (Shift + F11) and verify BUILD SUCCESS.
 * Run the project and sign in via the portal (240504505 / 12345).
Notes & Limitations
 * Intended for academic/course demonstration in a local environment.
 * Local credentials and plain-text test values should be secured and externalized before any production deployment.

