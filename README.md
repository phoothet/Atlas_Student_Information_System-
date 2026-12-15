Atlas Student Information System (Atlas SIS)

A web-based University Student Information and Course Registration System developed using Java Servlets, JSP, MySQL, and JDBC. The system is designed to simplify essential student services through a centralized web portal, following the Model-View-Controller (MVC) architecture and layered software design principles.

⸻

Table of Contents

* Project Overview
* Key Features
* System Architecture
* Database Design
* Technology Stack
* Project Structure
* Installation and Configuration
* Database Setup
* Running the Application
* Testing Credentials
* Limitations and Future Improvements

⸻

Project Overview

Atlas SIS is a university management web application that provides students with access to essential academic and campus-related services through a single platform.

The application integrates student account management, course registration, prerequisite validation, library seat reservations, and student notifications. It uses MySQL as its relational database and JDBC for database connectivity.

The project follows a layered architecture to improve code organization, maintainability, and separation of concerns.

Project Objectives

* Provide a centralized student information platform.
* Simplify the course registration process.
* Enforce academic prerequisite requirements.
* Manage library study space reservations.
* Deliver student-related notifications.
* Demonstrate practical implementation of Java web technologies and database integration.

⸻

Key Features

1. Student Account Management

* Student account registration.
* Secure login and authentication workflow.
* Student information management.
* Database-backed account storage.

2. Course Registration

* Course enrollment functionality.
* Prerequisite validation before registration.
* Verification of previously completed courses.
* Separation of business logic through the Service layer.

3. Library Reservation System

* Library study zone selection.
* Study time-slot reservations.
* Reservation data stored in MySQL.
* Automatic reservation timestamp generation.

4. Student Notification System

* Student-specific notification records.
* Notification message storage.
* Automatic timestamp generation.
* Notification display within the student portal.

5. Student Dashboard

* Centralized student portal interface.
* Dashboard summaries and interactive modals.
* Light and dark theme support.
* Organized navigation for student services.

⸻

System Architecture

The application follows the Model-View-Controller (MVC) architectural pattern, supported by Service and Repository layers.

Each layer has a clearly defined responsibility:

Layer	Package / Location	Responsibility
Model	com.atlas.sis.model	Represents application entities such as Student and Course.
View	Web Pages (JSP)	Displays the user interface and application data.
Controller	com.atlas.sis.controller	Handles HTTP requests and responses through Java Servlets.
Service	com.atlas.sis.service	Implements business rules and course prerequisite validation.
Repository	com.atlas.sis.repository	Manages database operations using JDBC and MySQL.

Architecture Workflow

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
       MySQL DB

This architecture promotes modularity, code reusability, and easier maintenance.

⸻

Database Design

Database Name: atlas_sis_db

The application uses MySQL to store student information, academic records, library reservations, and notifications.

Database Tables

Table	Description
students	Stores student IDs, full names, and login credentials.
completed_courses	Stores completed course codes for prerequisite validation.
library_reservations	Stores library study zones, time slots, and reservation timestamps.
student_notifications	Stores student notification messages and timestamps.

Database Relationships

* Each student can have multiple completed courses.
* Each student can make multiple library reservations.
* Student records are linked to completed courses and library reservations through foreign keys.
* Deleting a student automatically removes associated completed-course and reservation records through cascading deletion.

⸻

Technology Stack

Category	Technology
Programming Language	Java
Web Technologies	Java Servlets, JSP
Database	MySQL Server 8.x
Database Connectivity	JDBC
JDBC Driver	MySQL Connector/J 8.4.0
Web Server	Apache Tomcat
IDE	Apache NetBeans IDE
Frontend	HTML5, CSS3, Bootstrap
Architecture	MVC, Service Layer, Repository Pattern

⸻

Project Structure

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

⸻

Installation and Configuration

Prerequisites

Before running the project, ensure that the following software is installed:

* JDK (Java Development Kit)
* Apache NetBeans IDE
* Apache Tomcat Server
* MySQL Server 8.x
* MySQL Connector/J 8.4.0

1. Add MySQL JDBC Dependency

If the project uses Maven, add the following dependency to pom.xml:

<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>

2. Configure Database Connection

Update the database connection settings in DatabaseConnection.java:

private static final String DB_URL =
    "jdbc:mysql://localhost:3306/atlas_sis_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String DB_USER = "root";
private static final String DB_PASS = "12345";

Make sure the database credentials match your local MySQL configuration.

⸻

Database Setup

Execute the following SQL statements in MySQL Workbench or your preferred MySQL client.

1. Create Database

CREATE DATABASE IF NOT EXISTS atlas_sis_db;
USE atlas_sis_db;

2. Create Students Table

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    password VARCHAR(120) NOT NULL
);

3. Create Completed Courses Table

CREATE TABLE IF NOT EXISTS completed_courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_code VARCHAR(30) NOT NULL,
    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE
);

4. Create Library Reservations Table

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

5. Create Student Notifications Table

CREATE TABLE IF NOT EXISTS student_notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    message VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

6. Insert Sample Data

INSERT IGNORE INTO students
    (student_id, full_name, password)
VALUES
    (240504505, 'Phoo Thet Chal', '12345');
INSERT IGNORE INTO completed_courses
    (student_id, course_code)
VALUES
    (240504505, 'CS101');

⸻

Running the Application

Follow these steps to launch the application locally:

1. Start the MySQL Server service.
2. Verify that the atlas_sis_db database has been created successfully.
3. Open the project in Apache NetBeans IDE.
4. Configure Apache Tomcat as the project’s application server.
5. Verify the database connection settings in DatabaseConnection.java.
6. Select Run → Clean and Build Project or press Shift + F11.
7. Confirm that the build completes successfully.
8. Click Run Project to deploy the application to Apache Tomcat.
9. Open the application in your browser and navigate to the student portal login page.

⸻

Testing Credentials

The following credentials are provided for local demonstration purposes:

Field	Value
Student ID	240504505
Password	12345

Note: These are sample credentials intended only for development and testing.

⸻

Limitations and Future Improvements

The current implementation is designed primarily for academic demonstration and local development.

Potential improvements include:

* Implement password hashing and secure authentication.
* Externalize database credentials using environment variables.
* Introduce role-based access control for students and administrators.
* Add course capacity and timetable conflict validation.
* Improve notification management and delivery.
* Implement reservation cancellation and availability checking.
* Add comprehensive input validation and error handling.
* Deploy the application to a production-ready hosting environment.

⸻

Project Information

Project Name: Atlas Student Information System (Atlas SIS)
Project Type: University Student Information and Course Registration System
Backend: Java Servlets & JSP
Database: MySQL
Architecture: MVC with Service and Repository Layers
Development Environment: Apache NetBeans IDE & Apache Tomcat

⸻

Developed as an academic software engineering project to demonstrate Java web application development, relational database management, and layered software architecture.