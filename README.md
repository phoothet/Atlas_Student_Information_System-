```markdown
# Atlas Student Information System (Atlas SIS)

A web-based University Student Information and Course Registration System built with **Java (Servlets & JSP)**, **MySQL**, and **JDBC**, following the **MVC (Model-View-Controller)**, **Service**, and **Repository** patterns.

## Key Features

- **Account Registration & Login:** Student account creation and authentication (`register-account.jsp`, `login.jsp`, `AccountServlet`) persisted in MySQL.
- **Course Registration & Prerequisite Validation:** Course enrollment with prerequisite checking against completed courses (`completed_courses`, `RegistrationService`, `RegistrationServlet`).
- **Library Seat Reservations & Notifications:** Database-backed study-zone/time-slot reservations (`library_reservations`) and student notifications (`student_notifications`).
- **Student Portal (`index.jsp`):** Dashboard views, summary modals, and light/dark mode toggle.

## Project Structure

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

```

## Tech Stack

* **Java** (Servlets & JSP)
* **MySQL Server 8.x** (`atlas_sis_db`) & **JDBC** (`mysql-connector-j` 8.4.0)
* **Apache Tomcat** & **Apache NetBeans IDE**
* **HTML5, CSS3, Bootstrap**

## Database Setup

Run the following SQL in MySQL Workbench or the MySQL CLI:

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

```

## Configuration & Running

1. Add `mysql-connector-j` (`8.4.0`) to `pom.xml`:

```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>

```

2. Set your MySQL credentials in `com.atlas.sis.repository.DatabaseConnection`:

```java
private static final String DB_URL = "jdbc:mysql://localhost:3306/atlas_sis_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String DB_USER = "root";
private static final String DB_PASS = "12345";

```

3. Start the MySQL service (`MySQL80`), open the project in **Apache NetBeans**, select **Run > Clean and Build Project** (`Shift + F11`), and run on **Apache Tomcat**.

```

```
