# Project report: Software Design and Architecture

## Overall project checklist

-  Repository scaffolded and organized into packages.
-  Design patterns applied, including Factory, Strategy, Repository, and Observer.
-  Architectural style selected and justified.
-  Domain model and application responsibilities documented.    
-  Architecture Decision Record documented.
- Report prepared for submission.

## Group information

### Question 1: Group members

**Group Members:**

1. Phoo Thet Chal — Student ID: 240504505
2. Seher Uğurlu — Student ID: 240504005

### Question 2: Third-party frameworks

Did you use any open-source frameworks or libraries not covered in the course? Which ones, and how did they help?

The Atlas Student Information System uses several open-source frameworks and libraries to support web application development.

- **Apache Tomcat:** Used as the web server and Servlet container to run the Java web application.
- **Apache Maven:** Used for project and dependency management.
- **MySQL:** Used as the relational database management system.
- **MySQL Connector/J 8.4.0:** Used to connect the Java application to the MySQL database through JDBC.
- **Bootstrap:** Used to support the layout and styling of the web interface.
- **Jakarta EE:** Used for web application technologies and REST configuration.

Apache NetBeans was used as the development environment. These technologies helped us build a web-based application with database connectivity and a structured backend. They also supported the separation of presentation, business logic, and data access responsibilities.

---

## Structure and design principles (Modules 1-2)

### Question 3: Package structure

How is your codebase organized into packages/modules? What was the reasoning behind that structure?

The project is organized into packages according to the responsibilities of each component.

The `controller` package contains Servlet classes such as `LoginServlet`, `LogoutServlet`, `RegistrationServlet`, `AccountServlet`, `StudentServlet`, and `LibraryServlet`. These classes handle requests from the web interface.

The `service` package contains `RegistrationService`, which manages the course registration process. The `repository` package contains database-related classes, including `StudentRepository`, `CourseRepository`, `LibraryReservationRepository`, and `DatabaseConnection`.

The `model` package contains data objects such as `Student`, `Course`, and `CourseRegistrationRequest`.

The `strategy` package contains registration validation strategies, while `ValidationStrategyFactory` in the `factory` package provides a centralized way to obtain validation strategies.

The `observer` package contains `RegistrationEventManager`, `RegistrationObserver`, and `AcademicLogObserver` for registration-related event handling.

This structure was chosen to separate responsibilities and make the application easier to understand, maintain, and extend.

---

### Question 4: SOLID in practice

Describe one place where you deliberately applied a SOLID principle (or refactored toward one). Include a short before/after comparison.

The project demonstrates the Single Responsibility Principle (SRP) through the separation of controllers, services, and repositories.

Before applying this separation, placing request handling, registration rules, and database operations inside one Servlet would make the code difficult to maintain. A change in database logic could also require modifications to the request-handling code.

In the current project structure, these responsibilities are separated. For example, `RegistrationServlet` handles the registration request, while `RegistrationService` manages the registration process. Repository classes are responsible for database operations.

**Before:**
- A controller could contain request handling, business rules, and database-related operations together.
- Changes to one responsibility could affect other parts of the class.
- The code would become harder to test and maintain.

**After:**
- Controllers handle incoming requests.
- The service layer manages application operations.
- Repository classes handle database access.
- Model classes represent application data.

The Strategy pattern also supports the Open/Closed Principle. Different validation rules are represented by separate classes, such as `PrerequisiteValidationStrategy` and `OpenEnrollmentStrategy`. This allows the system to support additional validation strategies without putting every rule into one large conditional structure.

The current README documents this separation, although it does not provide a complete historical record of the original code before refactoring.

---

## Design patterns (Modules 3-4)

### Question 5: Creational or structural patterns

Which creational or structural patterns did you use, and what problem did each one solve in your system? If you considered one and decided against it, say why.

The project uses the Factory pattern to organize the creation or selection of registration validation strategies.

The `ValidationStrategyFactory` class provides a centralized way to obtain the appropriate validation strategy. This avoids spreading strategy selection logic throughout the application and makes the registration process easier to extend.

The project also uses the Repository pattern to separate database operations from application logic. For example, `StudentRepository`, `CourseRepository`, and `LibraryReservationRepository` are responsible for accessing their related database information.

Without this separation, database queries could be placed directly inside Servlet classes. This would make controllers more complicated and harder to maintain.

The layered package structure also helps keep responsibilities separate. Controllers, services, repositories, and models have different roles in the application.



### Question 6: Behavioral patterns

Which behavioral patterns did you use, and what problem did each one solve?

The project uses the Strategy and Observer patterns to organize behavioral responsibilities.

The Strategy pattern is used in the course registration process. The project contains `RegistrationValidationStrategy`, `PrerequisiteValidationStrategy`, and `OpenEnrollmentStrategy`.

These classes represent different registration validation approaches. For example, prerequisite validation checks whether a student has completed the required courses. Separating these rules into different strategy classes makes the registration logic easier to understand and extend.

The Observer pattern is used to manage registration-related events. The project contains `RegistrationEventManager`, `RegistrationObserver`, and `AcademicLogObserver`.

The event manager coordinates registration events and notifies registered observers. The academic log observer handles event-related logging behavior.

This approach reduces direct dependencies between the registration process and the components that respond to registration events.

Both patterns improve maintainability. Strategy separates alternative business rules, while Observer allows event-related behavior to be handled by separate components.

---

## Architectural style (Module 5)

### Question 7: Architectural style

Which architectural style did you choose (layered, event-driven, microservices, or another)? What quality attributes drove that choice, and what did you give up to get them?

The Atlas Student Information System mainly follows a layered architecture combined with the Model-View-Controller (MVC) pattern.

The application separates responsibilities into controllers, services, repositories, models, and views. Java Servlets handle incoming requests, JSP and HTML pages provide the user interface, service classes manage application operations, and repository classes communicate with the MySQL database.

The main reason for choosing this architecture was maintainability. The project includes several features, such as student account management, course registration, and library reservations. Separating these responsibilities makes the code easier to understand and modify.

The architecture also supports extensibility. For example, the Strategy pattern allows different registration validation rules to be organized into separate classes. The Observer pattern supports registration-related event handling without placing all event-related logic inside the registration controller.

Another important quality attribute is simplicity. A layered monolithic application is easier to develop and deploy for the current project scope than a distributed microservices system.

However, some trade-offs were made. The application does not provide independent deployment or scaling of individual services. Different functional areas also share the same application and database, so a database failure can affect several features.

Overall, the layered MVC architecture provides a reasonable balance between maintainability, simplicity, and extensibility for the current university information system.

---

## Domain-driven design (Module 6)

### Question 8: Domain model

Describe your domain model. Did you identify more than one bounded context? If yes, what is the boundary between them?

The main domain of the project is university student information management.

The `Student` model represents a student, while the `Course` model represents course information. `CourseRegistrationRequest` represents a student's request to register for a course.

The database contains several tables related to this domain. The `students` table stores student information. The `completed_courses` table stores courses completed by students. The `library_reservations` table stores study zone and time slot reservation information. The `student_notifications` table stores notification messages and their creation timestamps.

The system has three main functional areas:

1. **Student account management:** Handles account registration, login, and logout.
2. **Course registration:** Handles registration requests and validation rules, including prerequisite validation and open enrollment.
3. **Library reservation:** Handles study zone and time slot reservations.

These areas can be treated as logical domain boundaries because each one has different responsibilities. However, they are not independently deployed bounded-context services. They operate within the same web application and use the same database.

This domain model provides a clear understanding of the main entities and their relationships. It also provides a foundation for future development if the system becomes larger.

---

## Microservices (Module 7)

### Question 9: Service decomposition

Is your system one service or several? If several, how did you decide the boundaries? If one, explain why splitting it further would not have helped.

The Atlas Student Information System is implemented as one Java web application rather than several independently deployed microservices.

Although the application contains different functional areas, they are organized as components within one application. The main areas include student account management, course registration, and library reservations.

The project separates these responsibilities through controllers, services, repositories, and models. For example, `RegistrationService` manages course registration operations, while repository classes handle database access.

We chose this approach because the current project does not require independent deployment or scaling of its functional areas. Splitting the system into microservices would introduce additional complexity, including service-to-service communication, distributed error handling, deployment management, and data consistency concerns.

A single application is also easier to develop and maintain within the current project scope. The existing package structure provides separation without requiring a distributed architecture.

In the future, if the system grows significantly, some functional areas could be considered for independent services. For example, library reservations could become a separate service if it required independent scaling or development.

For the current implementation, a layered monolithic architecture is more suitable than introducing microservices unnecessarily.

---

### Question 10: API design

How do your services (or your service and its clients) communicate? Describe the API contract for at least one endpoint.

The Atlas Student Information System uses Java Servlets to handle communication between the web interface and the backend application.

One example is the course registration functionality, which is handled by `RegistrationServlet`.

**API Contract: Course Registration**

- **Endpoint:** `/register`
- **HTTP Method:** POST
- **Input Parameters:**
  - `studentId`: The student's ID.
  - `fullName`: The student's full name.
  - `completedCourse`: A previously completed course.
  - `targetCourse`: The course the student wants to register for.
  - `semester`: The semester for registration.

**Processing:**

When a student submits the registration form, `RegistrationServlet` receives the POST request and reads the submitted parameters.

First, it checks the student ID and searches for the student in the database. If the student does not exist, a new student record is created. If the student already exists, the student's name can be updated.

The Servlet then creates a `CourseRegistrationRequest` using the Builder pattern. After that, it passes the request to `RegistrationService`, which processes the registration using the Factory, Strategy, and Observer patterns.

**Response:**

If the processing is completed, the result message and student information are stored in the HTTP session. The application then redirects the student to `result.jsp`.

If the student ID has an invalid number format, the application displays an error message and returns the student to `index.jsp`.

This approach separates request handling from business logic. The Servlet manages HTTP communication, while `RegistrationService` handles the registration process.

---

## Distributed systems and resilience (Module 8)

### Question 11: Resilience patterns

Where did you apply a retry, timeout, or circuit breaker? What failure was it protecting against?

The application depends on MySQL database connectivity for important operations, including student account management, course registration, and library reservations.

The `DatabaseConnection` class is responsible for database connection functionality. 

These mechanisms are possible improvements for protecting the application against temporary database connection failures.

For example, a connection timeout could prevent the application from waiting indefinitely when the database is unavailable. A controlled retry mechanism could help recover from temporary connection problems. A circuit breaker could prevent repeated requests to an unavailable dependency.

For the current implementation, these mechanisms should be treated as future improvements rather than completed features.

Improving exception handling and providing clear error messages would also help the application handle database failures more safely.

---

### Question 12: Consistency trade-offs

Did any part of your system have to choose between consistency and availability? How did you resolve it?

The project uses MySQL as a relational database to store student information, completed courses, library reservations, and notification data.

The database contains relationships between tables. For example, the `completed_courses` and `library_reservations` tables reference the `students` table through student IDs. The documented schema also includes cascading deletion for these relationships.

Since the application is not a distributed system with independently deployed databases, the project does not document a specific consistency-versus-availability trade-off.

For the current system, maintaining correct relationships between student records and related information is important. Future improvements could include stronger transaction management and checks for duplicate registrations or conflicting library reservations.

---

## Architecture documentation (Module 9)

### Question 13: Architecture Decision Records

Include at least one Architecture Decision Record (context, decision, consequences) for a real trade-off your group made.

#### ADR-001: Choosing a Layered MVC Architecture

**Status:** Accepted

**Context:**

The Atlas Student Information System needs to support student accounts, course registration, and library reservations. These features involve user requests, application logic, and database operations.

Putting all responsibilities inside a single class would make the application difficult to maintain and extend.

**Decision:**

We chose a layered architecture combined with the MVC pattern.

The application separates controllers, services, repositories, models, and views. Java Servlets handle requests, JSP and HTML provide the user interface, and MySQL stores application data.

**Consequences:**

The architecture makes the application easier to understand and maintain because each component has a specific responsibility.

It also allows design patterns such as Strategy and Observer to be used within the application without placing all behavior in the controllers.

However, the system remains one web application. It does not provide the independent deployment and scaling advantages of microservices.

This decision keeps the architecture relatively simple and suitable for the current project scope.

---

### Question 14: Architecture diagram

Include a C4-style (or equivalent) diagram of your overall system architecture and explain the steps in it.

#### Atlas Student Information System Architecture

```mermaid
flowchart TD
    Student["Student"]
    Browser["Web Browser"]
    View["View Layer<br/>JSP and HTML"]
    Controller["Controller Layer<br/>Java Servlets"]
    Service["Service Layer<br/>RegistrationService"]
    Factory["Factory Layer<br/>ValidationStrategyFactory"]
    Strategy["Strategy Layer<br/>Registration Validation"]
    Observer["Observer Layer<br/>Registration Events"]
    Repository["Repository Layer<br/>Database Operations"]
    Model["Model Layer<br/>Student, Course,<br/>CourseRegistrationRequest"]
    DB[("MySQL Database<br/>atlas_sis_db")]

    Student --> Browser
    Browser --> View
    View --> Controller
    Controller --> Service
    Service --> Factory
    Factory --> Strategy
    Service --> Observer
    Service --> Repository
    Repository --> DB
    Controller --> Model
    Service --> Model
```

The diagram represents the main logical architecture of the Atlas Student Information System.

Students interact with the application through a web browser. The view layer uses JSP and HTML pages to display the user interface and provide access to the system's features.

When a student performs an operation, the controller layer receives the request. Java Servlet classes such as `LoginServlet`, `RegistrationServlet`, `StudentServlet`, and `LibraryServlet` handle different application requests.

The service layer manages application operations. For course registration, `RegistrationService` coordinates the registration process. The factory and strategy components support the selection and execution of registration validation rules.

The observer components handle registration-related events. `RegistrationEventManager` coordinates event notifications, while `AcademicLogObserver` provides event-related logging behavior.

The repository layer is responsible for database access. Classes such as `StudentRepository`, `CourseRepository`, and `LibraryReservationRepository` communicate with the MySQL database through the database connection component.

The model layer represents the application's main data objects, including students, courses, and course registration requests.

This structure separates presentation, application logic, and data access. It also allows the design patterns used in the project to work together without putting every responsibility into the same component.

The diagram describes the logical structure documented in the project README. It does not represent independently deployed microservices or a verified deployment topology.

---

## Quality evaluation and refactoring (Module 10)

### Question 15: Quality attribute scenario

State one quality attribute scenario you evaluated your design against (for example: "the system should handle a 10x traffic spike without manual intervention"). What did the evaluation find?

One important quality attribute for the Atlas Student Information System is maintainability.

**Scenario:** When a developer needs to add a new course registration validation rule, the change should be possible without modifying unrelated parts of the application, such as student login or library reservation functionality.

The project structure was considered against this scenario.

The existing Strategy pattern supports this requirement because registration validation rules are separated into different classes. For example, `PrerequisiteValidationStrategy` and `OpenEnrollmentStrategy` represent different validation approaches.

The service and repository separation also supports maintainability. Registration operations are managed through `RegistrationService`, while database access is handled by repository classes.

The design therefore provides a reasonable structure for extending course registration functionality.

However, the current project README does not document a formal automated maintainability test or measured evaluation results. This evaluation is based on reviewing the documented package structure and design patterns rather than numerical measurements.

Further testing and code review would be useful to determine whether the architecture continues to support maintainability as new features are added.

---

### Question 16: Refactor driven by the evaluation

Describe a refactor you made as a direct result of that evaluation.

The maintainability evaluation highlights the importance of keeping registration validation rules separate from request-handling and database operations.

The current project structure uses `RegistrationService` to manage the registration process and separate strategy classes to represent validation rules.

This would keep the controller focused on receiving requests and allow the service layer to coordinate the registration process.

Another related improvement is keeping database operations inside repository classes instead of placing SQL queries directly inside controllers.

The README documents the current separation of these responsibilities, but it does not provide a verified before-and-after refactoring record. Therefore, the improvements described here should be treated as design improvements unless the corresponding code changes have been implemented and verified.

---

## Overall discussion

### Question 17: Struggles

What were the biggest struggles in the project, and how did you address them?

One of the main challenges in developing the Atlas Student Information System was organizing the different application responsibilities.

The system includes student account management, course registration, and library reservations. Each feature requires different request-handling operations, business rules, and database interactions. Keeping these responsibilities organized was important because placing everything inside one class would make the application difficult to maintain.

To address this challenge, the project uses a layered package structure. Controllers handle requests, the service layer manages application operations, and repository classes handle database access. Model classes represent the main application data.

Another challenge was organizing the course registration validation process. Different registration conditions require different validation rules. For example, prerequisite validation needs to consider completed courses, while open enrollment represents another registration approach.

The Strategy pattern helped organize these rules into separate classes. The Factory pattern also provides a centralized way to obtain the appropriate validation strategy.

Database communication was another important part of the project. Student information, completed courses, and library reservations need to be stored and retrieved correctly. The repository structure helps keep database-related responsibilities separate from the controllers.

The Observer pattern introduced another design concept into the project. It provides a structure for handling registration-related events and logging without putting all event behavior directly inside the registration process.

The project also has areas that require further improvement, including password security, error handling, and library reservation availability checks.

Overall, developing the system helped us understand how software architecture and design patterns can be applied to a practical Java web application.

---

### Question 18: Contributions and AI tool usage

State each team member's individual contributions. Additionally, state if/how you used generative AI tools (ChatGPT, Copilot, etc.) in the project.

### Individual Contributions

The Atlas Student Information System was developed by a group of two members. Both members contributed to the development and documentation of the project, with different responsibilities.

**1. Phoo Thet Chal**

- Worked on the Java web application structure and organization of project packages.
- Contributed to the implementation and organization of Servlet classes and application components.
- Worked on software design patterns, including Factory, Strategy, Repository, and Observer.
- Contributed to database-related tasks and the documentation of the system architecture.
- Helped prepare the project report and technical documentation.

**2. Seher Uğurlu **

- Contributed to the development of the student information system features.
- Worked on database operations and the integration between the application and MySQL.
- Assisted with implementing and checking application functionality.
- Participated in identifying and fixing errors during development.
- Contributed to project testing and documentation.

### Generative AI Usage

Generative AI tools, particularly ChatGPT, were used as supporting tools during the project development process.

The tools were used to:

- Understand software architecture concepts and design patterns.
- Get explanations and suggestions for Java programming problems.
- Help identify possible errors and improve code structure.
- Support the preparation and improvement of technical documentation.
- Review the project report and check whether the explanations were clear and consistent.

AI-generated suggestions were reviewed by the group members before being used. The tools were not treated as a replacement for understanding, implementing, or testing the application. Both members were responsible for reviewing the project work and ensuring that the final documentation reflected the actual implementation.
### Question 19: Extras

Did you implement anything not covered by the questions above? What, and why?

The Atlas Student Information System includes several features that support university student activities.

One additional feature is the library study zone reservation functionality. Students can reserve study zones and time slots, and reservation information is stored in the `library_reservations` table with creation timestamps.

The project also includes student notification functionality through the `student_notifications` table. The Observer structure provides registration-related event handling and supports academic logging.

These features extend the system beyond basic student account management and course registration.

The project also uses separate model and repository classes to keep application data and database operations organized. This structure provides a foundation for future improvements, such as reservation cancellation, availability checks, more detailed notification tracking, and additional student services.
