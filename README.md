
# Atlas Student Information System (Atlas SIS)

A web-based University Student Information and Course Registration System developed using **Java Servlets, JSP, MySQL, and JDBC** on Apache Tomcat with Apache NetBeans.

The application follows the **Model-View-Controller (MVC)** architecture alongside Service, Repository, Strategy, Factory, and Observer design patterns.

---

## Table of Contents

- [Overview](#overview)
- [Project Objectives](#project-objectives)
- [Key Features](#key-features)
- [System Architecture & Design Patterns](#system-architecture--design-patterns)
- [Architecture Workflow](#architecture-workflow)
- [Database Schema](#database-schema)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Installation and Configuration](#installation-and-configuration)
- [Running the Application](#running-the-application)
- [Testing Credentials](#testing-credentials)
- [Limitations and Future Improvements](#limitations-and-future-improvements)
- [Project Information](#project-information)

---

## Overview

Atlas SIS is a web-based university student portal designed to centralize essential academic and campus-related services.

The system allows students to:

- Create accounts and log in/out.
- Register for courses.
- Validate course enrollment and prerequisite requirements.
- Reserve library study spaces.
- Receive academic and registration notifications.

The application uses MySQL for data persistence and JDBC for database connectivity.

### Project Objectives

- Centralize student-related services in one platform.
- Simplify the course registration process.
- Validate academic prerequisites and enrollment rules before registration.
- Manage library study space reservations.
- Provide a centralized student notification and logging system.
- Demonstrate Java web application development, design patterns, and database integration.

---

## Key Features

### 1. Student Account Management

- Student account registration (`register-account.jsp`, `AccountServlet`).
- Student login and logout session handling (`login.jsp`, `LoginServlet`, `LogoutServlet`).
- Student information storage and portal view (`Student.jsp`, `StudentServlet`, `StudentRepository`).

### 2. Course Registration

- Course enrollment functionality (`RegistrationServlet`, `CourseRegistrationRequest`, `CourseRepository`).
- Pluggable validation strategies:
  - Prerequisite validation.
  - Open enrollment.
- Registration validation managed through `RegistrationService` and `ValidationStrategyFactory`.
- Registration result display (`result.jsp`).

### 3. Library Reservation System

- Study zone and time-slot reservations (`LibraryServlet`, `LibraryReservationRepository`).
- Reservation records stored in MySQL.
- Automatic timestamps for reservation records.

### 4. Student Notification & Event Logging

- Registration event handling and logging through the Observer pattern.
- Registration event management using `RegistrationEventManager`.
- Academic event logging using `AcademicLogObserver`.
- Student notifications stored and displayed within the portal.

### 5. Student Dashboard & Web Pages

The application includes the following web pages:

- `index.html`
- `index.jsp`
- `login.jsp`
- `register-account.jsp`
- `Student.jsp`
- `result.jsp`

---

## System Architecture & Design Patterns

The application is structured into multiple layers and design patterns to improve maintainability, modularity, and code organization.

| Layer / Pattern | Package / Location | Responsibility |
|---|---|---|
| View | Web Pages (`*.jsp`, `index.html`, `WEB-INF`) | Displays the user interface, forms, and application data. |
| Controller | `com.atlas.sis.controller` | Handles HTTP requests and responses. |
| Service | `com.atlas.sis.service` | Orchestrates business logic and application workflows. |
| Strategy | `com.atlas.sis.strategy` | Encapsulates registration validation rules. |
| Factory | `com.atlas.sis.factory` | Creates validation strategy instances. |
| Observer | `com.atlas.sis.observer` | Publishes and handles registration events. |
| Model | `com.atlas.sis.model` | Represents domain entities and registration requests. |
| Repository | `com.atlas.sis.repository` | Manages JDBC connections and SQL data access. |
| REST / Config | `com.atlas.sis.atlas_student_information_system` and related resources | Contains Jakarta REST / EE configuration and sample resources. |

### Main Components

**Controller Layer**
- `AccountServlet`
- `LoginServlet`
- `LogoutServlet`
- `RegistrationServlet`
- `StudentServlet`
- `LibraryServlet`

**Service Layer**
- `RegistrationService`

**Strategy Pattern**
- `RegistrationValidationStrategy`
- `PrerequisiteValidationStrategy`
- `OpenEnrollmentStrategy`

**Factory Pattern**
- `ValidationStrategyFactory`

**Observer Pattern**
- `RegistrationEventManager`
- `RegistrationObserver`
- `AcademicLogObserver`

**Repository Layer**
- `DatabaseConnection`
- `StudentRepository`
- `CourseRepository`
- `LibraryReservationRepository`

---

## Architecture Workflow

```text
                 User
                   |
                   v
             JSP / HTML View
                   |
                   v
          Controller (Servlet)
                   |
                   v
             Service Layer
                   |
             +-----+-----+
             |           |
             v           v
          Strategy     Observer
             |         (Events /
          Factory       Logs)
             |
             v
        Repository Layer
             |
             v
             JDBC
             |
             v
            MySQL
```

---

## Database Schema

**Database Name:** `atlas_sis_db`

> Note: Verify the database name and table definitions against your actual SQL script and `DatabaseConnection.java` before running the application.

### Database Tables

| Table | Description |
|---|---|
| `students` | Stores student IDs, full names, and login credentials. |
| `completed_courses` | Stores completed course codes for prerequisite validation. |
| `library_reservations` | Stores study zones, time slots, and reservation timestamps. |
| `student_notifications` | Stores student notification messages and timestamps. |

### Database Relationships

- Each student can have multiple completed courses.
- Each student can create multiple library reservations.
- Completed courses and library reservations reference the `students` table through foreign keys.
- Foreign key relationships use `ON DELETE CASCADE` where configured.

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
| Build Tool | Apache Maven |
| Project Version | `Atlas_Student_Information_System-1.0-SNAPSHOT` |
| Programming Language | Java |
| Backend | Java / Jakarta Servlets & JSP |
| Database | MySQL Server 8.x |
| Database Connectivity | JDBC |
| JDBC Driver | MySQL Connector/J 8.4.0 |
| Web / Application Server | Apache Tomcat |
| IDE | Apache NetBeans IDE |
| Frontend | HTML5, CSS3, JSP, Bootstrap |
| Architecture | MVC |
| Design Patterns | Service, Repository, Strategy, Factory, Observer |

---

## Project Structure

```text
Atlas_Student_Information_System-1.0-SNAPSHOT/
│
├── Web Pages/
│   ├── META-INF/
│   ├── WEB-INF/
│   ├── Student.jsp
│   ├── index.html
│   ├── index.jsp
│   ├── login.jsp
│   ├── register-account.jsp
│   └── result.jsp
│
└── Source Packages/
    │
    ├── com.atlas.sis.atlas_student_information_system/
    │   └── JakartaRestConfiguration.java
    │
    ├── com.atlas.sis.atlas_student_information_system.resources/
    │   └── JakartaEE8Resource.java
    │
    ├── com.atlas.sis.controller/
    │   ├── AccountServlet.java
    │   ├── LibraryServlet.java
    │   ├── LoginServlet.java
    │   ├── LogoutServlet.java
    │   ├── RegistrationServlet.java
    │   └── StudentServlet.java
    │
    ├── com.atlas.sis.factory/
    │   └── ValidationStrategyFactory.java
    │
    ├── com.atlas.sis.model/
    │   ├── Course.java
    │   ├── CourseRegistrationRequest.java
    │   └── Student.java
    │
    ├── com.atlas.sis.observer/
    │   ├── AcademicLogObserver.java
    │   ├── RegistrationEventManager.java
    │   └── RegistrationObserver.java
    │
    ├── com.atlas.sis.repository/
    │   ├── CourseRepository.java
    │   ├── DatabaseConnection.java
    │   ├── LibraryReservationRepository.java
    │   └── StudentRepository.java
    │
    ├── com.atlas.sis.service/
    │   └── RegistrationService.java
    │
    └── com.atlas.sis.strategy/
        ├── OpenEnrollmentStrategy.java
        ├── PrerequisiteValidationStrategy.java
        └── RegistrationValidationStrategy.java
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

In `pom.xml`, ensure that the MySQL Connector/J dependency is configured.

```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>
```

### 2. Configure Database Connection

Update the database connection settings in:

`com.atlas.sis.repository.DatabaseConnection`

Example configuration:

```java
private static final String DB_URL =
    "jdbc:mysql://localhost:3306/atlas_sis_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";

private static final String DB_USER = "root";
private static final String DB_PASS = "12345";
```

> Important: Replace the example database username, password, and URL with your actual local MySQL configuration. Do not publish real database credentials to GitHub.

---

## Running the Application

1. Start the MySQL Server service.
2. Create and verify the database schema in MySQL.
3. Open the project in Apache NetBeans IDE.
4. Configure Apache Tomcat as the application server.
5. Check `DatabaseConnection.java` and `pom.xml` settings.
6. Select **Run → Clean and Build Project** or press `Shift + F11`.
7. Verify that the project builds successfully.
8. Click **Run Project** to deploy the application.
9. Open the application in your browser.

---

## Testing Credentials

The following sample credentials are provided for local development and demonstration purposes.

| Field | Value |
|---|---|
| Student ID | `240504505` |
| Password | `12345` |

> Note: Verify that the sample student record exists in your local database before testing.

---

## Limitations and Future Improvements

- **Password Security:** Implement password hashing (e.g., BCrypt) for secure authentication.
- **Configuration Management:** Externalize database credentials using environment variables or configuration files.
- **Role-Based Access Control:** Introduce separate roles for students, administrators, and academic advisors.
- **Course Management:** Add course capacity and timetable conflict validation.
- **Notification Management:** Improve notification management and tracking.
- **Library Reservations:** Implement reservation cancellation and available-slot checking.
- **Input Validation:** Enhance input validation and error handling.
- **Testing:** Add unit tests and integration tests.
- **Deployment:** Deploy the application to a production-ready hosting environment.

---

## Project Information

| Item | Details |
|---|---|
| Project Name | Atlas Student Information System (Atlas SIS) |
| Project Type | University Student Information & Course Registration System |
| Programming Language | Java |
| Backend | Java Servlets & JSP |
| Database | MySQL |
| Database Connectivity | JDBC |
| Architecture | Model-View-Controller (MVC) |
| Design Patterns | Service, Repository, Strategy, Factory, Observer |
| Development IDE | Apache NetBeans |
| Application Server | Apache Tomcat |
| Build Tool | Apache Maven |

---

**Atlas Student Information System (Atlas SIS)**

*A centralized platform for student information, course registration, library reservations, and academic notifications.*
