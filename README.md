# 🎓 Atlas Student Information System (Atlas SIS)

A modern, web-based University Course Registration and Management System built in Java, strictly following the **MVC (Model-View-Controller)** architectural pattern and the **Repository Pattern**.

---

## 📋 Table of Contents
1. [About the Project](#-about-the-project)
2. [Key Features & UI Design](#-key-features--ui-design)
3. [Architecture & Design Patterns](#-architecture--design-patterns)
4. [Project Directory Structure](#-project-directory-structure)
5. [Prerequisites & Tech Stack](#-prerequisites--tech-stack)
6. [How to Run the Project](#-how-to-run-the-project)
7. [Contributors](#-contributors)

---

## 🌟 About the Project
**Atlas SIS** is designed to streamline academic course registration for university students. It provides a secure and user-friendly portal where students can register for target courses while the system automatically validates their academic prerequisites (e.g., checking if they have completed foundational courses like CS101 before enrolling in advanced courses).

---

## ✨ Key Features & UI Design
* **Soft Pastel Dashboard (`index.jsp`):** Features a modern, cute dashboard designed with soft pastel tones (blue, pink, yellow, green) and Bootstrap 5.3.
* **Interactive Summary Modals:** Clicking on dashboard summary cards (*Available Courses, Status Check, Current Term, Portal Status*) instantly triggers interactive pop-up modals displaying detailed academic catalogs, prerequisite rules, and system statuses.
* **Dark / Light Mode Toggle:** Includes a built-in theme switcher located in the sidebar for seamless switching between light and dark themes.
* **Automated Prerequisite Validation:** Backend logic that verifies student eligibility and completed course codes before confirming registration.
* **Result Notification View (`result.jsp`):** Displays success or error messages dynamically after registration attempts.

---

## 🏛️ Architecture & Design Patterns
To ensure high maintainability, scalability, and clean code organization, Atlas SIS strictly implements:
* **MVC (Model-View-Controller) Architecture:**
  * **Model:** Represents data objects (`Student.java`, `Course.java`) and handles database-like in-memory projections.
  * **View:** Presentation layer built with JSP (`index.jsp`, `result.jsp`) and Bootstrap 5.3.
  * **Controller:** Servlets (`RegistrationServlet.java`) acting as the bridge between user inputs and business logic.
* **Repository Pattern:** Separates data access logic using in-memory collections (`StudentRepository.java`, `CourseRepository.java`).
* **Service Layer:** Houses core validation rules and transactional logic (`RegistrationService.java`).

---

## 📂 Project Directory Structure
```text
Atlas_Student_Information_System/
├── Web Pages/
│   ├── index.jsp              # Main Dashboard, Forms, Modals & Theme Toggle
│   ├── result.jsp             # Registration Output/Result View
│   └── WEB-INF/
│       └── web.xml
└── Source Packages/
    ├── com.atlas.sis.controller
    │   ├── RegistrationServlet.java
    │   └── StudentServlet.java
    ├── com.atlas.sis.model
    │   ├── Course.java
    │   └── Student.java
    ├── com.atlas.sis.repository
    │   ├── CourseRepository.java
    │   └── StudentRepository.java
    └── com.atlas.sis.service
        └── RegistrationService.java
