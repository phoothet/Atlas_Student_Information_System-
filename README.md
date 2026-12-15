
# Atlas Student Information System (Atlas SIS)

A web-based **University Student Information and Course Registration System** developed using **Java Servlets, JSP, MySQL, and JDBC**. The application follows the **Model-View-Controller (MVC)** architecture with Service and Repository design patterns to provide an organized and maintainable system.

---

## Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [System Architecture](#system-architecture)
- [Database Schema](#database-schema)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Installation and Configuration](#installation-and-configuration)
- [Running the Application](#running-the-application)
- [Testing Credentials](#testing-credentials)
- [Limitations and Future Improvements](#limitations-and-future-improvements)

---

## Overview

**Atlas SIS** is a web-based university student portal designed to centralize essential academic and campus-related services.

The system allows students to create accounts, authenticate, register for courses, check academic prerequisites, reserve library study spaces, and receive notifications.

The application uses **MySQL** for data persistence and **JDBC** for database connectivity.

### Project Objectives

- Centralize student-related services in one platform.
- Simplify the course registration process.
- Validate academic prerequisites before enrollment.
- Manage library study space reservations.
- Provide a centralized student notification system.
- Demonstrate Java web application development and database integration.

---

## Key Features

### 1. Student Account Management
- Student account registration.
- Student login and authentication.
- Student information storage.
- MySQL database integration.

### 2. Course Registration
- Course enrollment functionality.
- Academic prerequisite validation.
- Verification of completed courses.
- Business logic managed through the Service layer.

### 3. Library Reservation System
- Study zone selection.
- Time-slot reservations.
- Reservation records stored in MySQL.
- Automatic reservation timestamps.

### 4. Student Notification System
- Student-specific notifications.
- Notification message storage.
- Automatic timestamp generation.
- Notification display within the student portal.

### 5. Student Dashboard
- Centralized student portal interface.
- Dashboard summaries and interactive modals.
- Light and dark theme support.
- Organized navigation for student services.

---

## System Architecture

The application follows the **MVC (Model-View-Controller)** architectural pattern, supported by Service and Repository layers.

| Layer | Package / Location | Responsibility |
|---|---|---|
| Model | `com.atlas.sis.model` | Represents application entities such as Student and Course. |
| View | Web Pages (JSP) | Displays the user interface and application data. |
| Controller | `com.atlas.sis.controller` | Handles HTTP requests and responses using Java Servlets. |
| Service | `com.atlas.sis.service` | Implements business logic and prerequisite validation. |
| Repository | `com.atlas.sis.repository` | Handles database operations using JDBC. |

### Architecture Workflow

```text
             User
               |
               v
           JSP / View
               |
               v
      Controller (Servlet)
               |
               v
         Service Layer
               |
               v
        Repository Layer
               |
               v
            MySQL
```

This layered architecture improves code organization, maintainability, and separation of concerns.

---

## Database Schema

**Database Name:** `atlas_sis_db`

The system uses MySQL to store student information, completed courses, library reservations, and notifications.

| Table | Description |
|---|---|
| `students` | Stores student IDs, full names, and login credentials. |
| `completed_courses` | Stores completed course codes for prerequisite validation. |
| `library_reservations` | Stores study zones, time slots, and reservation timestamps. |
| `student_notifications` | Stores student notification messages and timestamps. |

### Database Relationships

- Each student can have multiple completed courses.
- Each student can create multiple library reservations.
- Completed courses and library reservations reference the student table through foreign keys.
- Cascading deletion is configured for completed courses and library reservations.

### SQL Database Setup

```sql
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
    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS library_reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    study_zone VARCHAR(150) NOT NULL,
    time_slot VARCHAR(80) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS student_notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    message VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT IGNORE INTO students
    (student_id, full_name, password)
VALUES
    (240504505, 'Phoo Thet Chal', '12345');

INSERT IGNORE INTO completed_courses
    (student_id, course_code)
VALUES
    (240504505, 'CS101');
```

---

## Technology Stack

| Category | Technology |
|---|---|
| Programming Language | Java |
| Backend | Java Servlets and JSP |
| Database | MySQL Server 8.x |
| Database Connectivity | JDBC |
| JDBC Driver | MySQL Connector/J 8.4.0 |
| Web Server | Apache Tomcat |
| IDE | Apache NetBeans IDE |
| Frontend | HTML5, CSS3, Bootstrap |
| Architecture | MVC, Service Layer, Repository Pattern |

---

## Project Structure

```text
Atlas_Student_Information_System/
│
├── Web Pages/
│   ├── index.jsp
│   ├── login.jsp
│   ├── register-account.jsp
│   ├── result.jsp
│   │
│   └── WEB-INF/
│       └── web.xml
│
└── Source Packages/
    │
    └── com.atlas.sis/
        │
        ├── controller/
        │   ├── AccountServlet.java
        │   ├── RegistrationServlet.java
        │   └── StudentServlet.java
        │
        ├── model/
        │   ├── Course.java
        │   └── Student.java
        │
        ├── repository/
        │   ├── DatabaseConnection.java
        │   ├── CourseRepository.java
        │   ├── LibraryReservationRepository.java
        │   └── StudentRepository.java
        │
        └── service/
            └── RegistrationService.java
```

---

## Installation and Configuration

### Prerequisites

Make sure the following software is installed:

- JDK (Java Development Kit)
- Apache NetBeans IDE
- Apache Tomcat Server
- MySQL Server 8.x
- MySQL Connector/J 8.4.0

### 1. Add MySQL JDBC Dependency

If the project uses Maven, add the following dependency to `pom.xml`:

```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>
```

### 2. Configure Database Connection

Update the database connection settings in `DatabaseConnection.java`:

```java
private static final String DB_URL =
    "jdbc:mysql://localhost:3306/atlas_sis_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";

private static final String DB_USER = "root";
private static final String DB_PASS = "12345";
```

Make sure the database credentials match your local MySQL configuration.

---

## Running the Application

Follow these steps to run the project locally:

1. Start the MySQL Server service.
2. Verify that the `atlas_sis_db` database has been created.
3. Open the project in Apache NetBeans IDE.
4. Configure Apache Tomcat as the application server.
5. Verify the database connection settings.
6. Select **Run → Clean and Build Project** or press `Shift + F11`.
7. Confirm that the build completes successfully.
8. Click **Run Project** to deploy the application.
9. Open the application in your web browser.

---

## Testing Credentials

The following sample credentials are provided for local testing:

| Field | Value |
|---|---|
| Student ID | `240504505` |
| Password | `12345` |

**Note:** These credentials are intended for development and demonstration purposes only.

---

## Limitations and Future Improvements

The current implementation is designed primarily for academic demonstration and local development.

Potential future improvements include:

- Implement password hashing for secure authentication.
- Externalize database credentials using environment variables.
- Introduce role-based access control.
- Add course capacity and timetable conflict validation.
- Improve notification management.
- Implement reservation cancellation and availability checking.
- Enhance input validation and error handling.
- Deploy the application to a production-ready hosting environment.

---

## Project Information

| Item | Details |
|---|---|
| Project Name | Atlas Student Information System (Atlas SIS) |
| Project Type | University Student Information System |
| Backend | Java Servlets & JSP |
| Database | MySQL |
| Architecture | MVC, Service & Repository Patterns |
| Development IDE | Apache NetBeans |
| Application Server | Apache Tomcat |

---

**Developed as an academic Software Engineering project to demonstrate Java web application development, database management, and software architecture principles.**
