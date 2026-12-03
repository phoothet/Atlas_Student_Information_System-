<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.atlas.sis.model.Student" %>
<%@ page import="com.atlas.sis.observer.AcademicLogObserver" %>
<%@ page import="com.atlas.sis.repository.LibraryReservationRepository" %>
<%@ page import="java.util.List" %>
<%
    Student currentStudent = (Student) session.getAttribute("student");
    if (currentStudent == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    int studentId = currentStudent.getStudentId();
    List<String> auditLogs = AcademicLogObserver.getAuditLogs();
    List<String> completedList = currentStudent.getCompletedCourseCodes();
    List<String> dbReservations = LibraryReservationRepository.getReservationsByStudent(studentId);
    List<String> dbNotifications = LibraryReservationRepository.getNotificationsByStudent(studentId);
    String libraryMessage = (String) session.getAttribute("libraryMessage");
    if (libraryMessage != null) {
        session.removeAttribute("libraryMessage");
    }
    int eventCount = (auditLogs != null) ? auditLogs.size() : 0;
    int notiCount = ((dbNotifications != null) ? dbNotifications.size() : 0) + 2;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atlas SIS - Student Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --bg-main: #f4f6fb;
            --sidebar-bg: #ffffff;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --input-bg: #ffffff;
        }
        body.dark-mode {
            --bg-main: #0f172a;
            --sidebar-bg: #1e293b;
            --card-bg: #1e293b;
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
            --border-color: #334155;
            --input-bg: #0f172a;
        }
        body {
            background-color: var(--bg-main);
            color: var(--text-main);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            transition: background-color 0.25s, color 0.25s;
        }
        .sidebar {
            width: 250px;
            min-height: 100vh;
            background-color: var(--sidebar-bg);
            border-right: 1px solid var(--border-color);
            padding: 24px 16px;
            position: fixed;
            top: 0;
            left: 0;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            z-index: 100;
        }
        .main-content {
            margin-left: 250px;
            padding: 24px 30px;
        }
        .nav-link-custom {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 11px 16px;
            border-radius: 12px;
            color: var(--text-main);
            text-decoration: none;
            font-weight: 500;
            margin-bottom: 6px;
            transition: 0.2s;
        }
        .nav-link-custom:hover {
            background-color: rgba(124, 58, 237, 0.1);
            color: #7c3aed;
        }
        .nav-link-custom.active {
            background: linear-gradient(135deg, #7c3aed, #8b5cf6);
            color: #ffffff !important;
            box-shadow: 0 6px 16px rgba(124, 58, 237, 0.25);
        }
        .hero-header {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            border-radius: 22px;
            padding: 24px 28px;
            color: #ffffff;
            box-shadow: 0 10px 26px rgba(79, 70, 229, 0.2);
        }
        .search-bar-box {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 14px;
            padding: 6px 14px;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 18px;
        }
        .search-bar-box input {
            border: none;
            outline: none;
            width: 100%;
            background: transparent;
            color: #0f172a;
            font-size: 0.95rem;
        }
        .panel-card {
            background-color: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 20px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
        }
        .quick-tile {
            background-color: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 18px;
            padding: 18px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 122px;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            text-align: left;
            width: 100%;
            color: var(--text-main);
            position: relative;
        }
        .quick-tile:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 22px rgba(15, 23, 42, 0.09);
        }
        .tile-icon-circle {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 1.05rem;
            margin-bottom: 12px;
        }
        .event-date-box {
            width: 54px;
            height: 58px;
            border-radius: 14px;
            background: rgba(124, 58, 237, 0.1);
            color: #7c3aed;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            line-height: 1.1;
            flex-shrink: 0;
        }
        .btn-submit-grad {
            background: linear-gradient(135deg, #7c3aed, #8b5cf6);
            color: #ffffff;
            border: none;
            border-radius: 12px;
            padding: 12px;
            font-weight: 600;
            width: 100%;
        }
        .btn-submit-grad:hover {
            opacity: 0.95;
            color: #ffffff;
        }
        .form-control, .form-select {
            background-color: var(--input-bg);
            color: var(--text-main);
            border: 1px solid var(--border-color);
        }
        .form-control:focus, .form-select:focus {
            background-color: var(--input-bg);
            color: var(--text-main);
            border-color: #7c3aed;
            box-shadow: 0 0 0 0.2rem rgba(124, 58, 237, 0.15);
        }
        .modal-content {
            background-color: var(--card-bg);
            color: var(--text-main);
            border: 1px solid var(--border-color);
        }
        .modal-header, .modal-footer {
            border-color: var(--border-color);
        }
        body.dark-mode .btn-close {
            filter: invert(1) grayscale(100%) brightness(200%);
        }
        .list-group-item, .table, .table > :not(caption) > * > * {
            background-color: transparent;
            color: var(--text-main);
            border-color: var(--border-color);
        }
        .text-muted {
            color: var(--text-muted) !important;
        }
        @media (max-width: 992px) {
            .sidebar {
                position: static;
                width: 100%;
                min-height: auto;
            }
            .main-content {
                margin-left: 0;
                padding: 18px;
            }
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <aside class="sidebar">
        <div>
            <div class="d-flex align-items-center gap-2 px-2 mb-4">
                <i class="fas fa-graduation-cap fa-lg text-primary"></i>
                <h5 class="fw-bold mb-0">Atlas SIS</h5>
            </div>

            <nav>
                <a href="index.jsp" class="nav-link-custom active">
                    <i class="fas fa-home"></i> Dashboard
                </a>
                <a href="#" class="nav-link-custom" data-bs-toggle="modal" data-bs-target="#catalogModal">
                    <i class="fas fa-book"></i> Course Catalog
                </a>
                <a href="#" class="nav-link-custom" data-bs-toggle="modal" data-bs-target="#noticesModal">
                    <i class="fas fa-bullhorn"></i> Notices
                    <span class="badge bg-primary ms-auto rounded-pill">NEW</span>
                </a>
                <a href="#" class="nav-link-custom" data-bs-toggle="modal" data-bs-target="#chatModal">
                    <i class="fas fa-comments"></i> Support Chatbox
                </a>
                <a href="#" class="nav-link-custom" data-bs-toggle="modal" data-bs-target="#profileModal">
                    <i class="fas fa-user"></i> My Profile
                </a>
                <a href="logout" class="nav-link-custom text-danger">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </nav>
        </div>

        <div>
            <button type="button" id="themeToggleBtn" class="btn btn-outline-secondary w-100 rounded-pill py-2 fw-medium">
                <i class="fas fa-moon me-2" id="themeIcon"></i>
                <span id="themeText">Dark Mode</span>
            </button>
        </div>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Hero Greeting & Search Header -->
        <div class="hero-header mb-4">
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                <div>
                    <div class="small opacity-75 mb-1">STUDENT ID: <%= studentId %> • PORTAL ACTIVE</div>
                    <h3 class="fw-bold mb-1">Hello, <%= currentStudent.getFullName() %> 👋</h3>
                    <div class="small opacity-75">Have a great day ahead!</div>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <button type="button" class="btn btn-light position-relative rounded-circle p-2"
                            style="width: 44px; height: 44px;" data-bs-toggle="modal" data-bs-target="#noticesModal" title="Notifications">
                        <i class="fas fa-bell text-primary"></i>
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                            <%= notiCount %>
                        </span>
                    </button>
                    <button type="button" class="btn btn-light rounded-pill px-3 py-2 fw-semibold text-primary"
                            data-bs-toggle="modal" data-bs-target="#profileModal">
                        <i class="fas fa-user-graduate me-1"></i> Profile
                    </button>
                </div>
            </div>

            <!-- Live Quick-Access Search Bar -->
            <div class="search-bar-box">
                <i class="fas fa-search text-muted"></i>
                <input type="text" id="portalSearchInput" placeholder="Search attendance, fees, assignments, grades, exams, staff...">
            </div>
        </div>

        <% if (libraryMessage != null) { %>
            <div class="alert alert-success rounded-3 d-flex justify-content-between align-items-center">
                <span><i class="fas fa-check-circle me-2"></i><%= libraryMessage %></span>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger rounded-3"><%= request.getAttribute("error") %></div>
        <% } %>

        <div class="row g-4">
            <!-- Left Column: Quick Access Grid + Upcoming Events + Observer Log -->
            <div class="col-lg-7">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h6 class="fw-bold mb-0">Quick Access</h6>
                    <span class="small text-muted">12 Modules Active</span>
                </div>

                <div class="row g-3" id="quickAccessGrid">
                    <div class="col-6 col-md-4 tile-item" data-keywords="courses catalog enrollment registration">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#catalogModal">
                            <div class="tile-icon-circle" style="background: #2563eb;"><i class="fas fa-book-open"></i></div>
                            <div>
                                <div class="fw-bold small">Courses</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Available catalog</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="attendance check presence percentage">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#attendanceModal">
                            <div class="tile-icon-circle" style="background: #10b981;"><i class="fas fa-calendar-check"></i></div>
                            <div>
                                <div class="fw-bold small">Attendance</div>
                                <div class="text-muted" style="font-size: 0.75rem;">94.5% Present</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="assignments tasks homework submissions">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#assignmentsModal">
                            <div class="tile-icon-circle" style="background: #f97316;"><i class="fas fa-tasks"></i></div>
                            <div>
                                <div class="fw-bold small">Assignments</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Tasks & submissions</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="grades gradesheet gpa academic record">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#gradesModal">
                            <div class="tile-icon-circle" style="background: #eab308;"><i class="fas fa-chart-bar"></i></div>
                            <div>
                                <div class="fw-bold small">GradeSheet</div>
                                <div class="text-muted" style="font-size: 0.75rem;">View your grades</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="fees tuition payments history">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#feesModal">
                            <div class="tile-icon-circle" style="background: #0d9488;"><i class="fas fa-dollar-sign"></i></div>
                            <div>
                                <div class="fw-bold small">Fees Details</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Payments & history</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="notices updates announcements news notifications">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#noticesModal">
                            <span class="badge bg-primary position-absolute top-0 end-0 m-2" style="font-size: 0.65rem;">NEW</span>
                            <div class="tile-icon-circle" style="background: #6366f1;"><i class="fas fa-file-alt"></i></div>
                            <div>
                                <div class="fw-bold small">Notices</div>
                                <div class="text-muted" style="font-size: 0.75rem;"><%= notiCount %> updates</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="exams timetable schedule results">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#examModal">
                            <div class="tile-icon-circle" style="background: #16a34a;"><i class="fas fa-clipboard-list"></i></div>
                            <div>
                                <div class="fw-bold small">Exams</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Schedule & rooms</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="library books reservation study room">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#libraryModal">
                            <div class="tile-icon-circle" style="background: #3b82f6;"><i class="fas fa-university"></i></div>
                            <div>
                                <div class="fw-bold small">Library</div>
                                <div class="text-muted" style="font-size: 0.75rem;"><%= dbReservations.size() %> active seats</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="staffs faculty directory lecturers professors">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#staffsModal">
                            <div class="tile-icon-circle" style="background: #0284c7;"><i class="fas fa-users"></i></div>
                            <div>
                                <div class="fw-bold small">Staffs</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Faculty directory</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="chatbox message support advisor help">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#chatModal">
                            <div class="tile-icon-circle" style="background: #ec4899;"><i class="fas fa-comment-dots"></i></div>
                            <div>
                                <div class="fw-bold small">Chatbox</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Message & support</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="status requirement validation prerequisite">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#statusModal">
                            <div class="tile-icon-circle" style="background: #db2777;"><i class="fas fa-award"></i></div>
                            <div>
                                <div class="fw-bold small">Validation</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Status requirement</div>
                            </div>
                        </button>
                    </div>

                    <div class="col-6 col-md-4 tile-item" data-keywords="architecture strategy factory observer builder patterns">
                        <button type="button" class="quick-tile" data-bs-toggle="modal" data-bs-target="#patternsModal">
                            <div class="tile-icon-circle" style="background: #059669;"><i class="fas fa-shield-alt"></i></div>
                            <div>
                                <div class="fw-bold small">Architecture</div>
                                <div class="text-muted" style="font-size: 0.75rem;">Design patterns</div>
                            </div>
                        </button>
                    </div>
                </div>

                <!-- Upcoming Events Card -->
                <div class="panel-card p-4 mt-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h6 class="fw-bold mb-0"><i class="fas fa-calendar-day text-primary me-2"></i>Upcoming Events</h6>
                        <button type="button" class="btn btn-sm btn-link text-decoration-none fw-semibold p-0"
                                data-bs-toggle="modal" data-bs-target="#eventsModal">View Calendar</button>
                    </div>

                    <div class="d-flex align-items-center justify-content-between gap-3 py-2 border-bottom">
                        <div class="d-flex align-items-center gap-3">
                            <div class="event-date-box">
                                <span style="font-size: 0.65rem;">DEC</span>
                                <span class="fs-5">05</span>
                            </div>
                            <div>
                                <div class="fw-bold small">Tech & Science Exhibition</div>
                                <div class="text-muted" style="font-size: 0.78rem;">
                                    <i class="far fa-clock me-1"></i>10:00 AM - 01:00 PM • <i class="fas fa-map-marker-alt ms-1 me-1"></i>Main Auditorium
                                </div>
                            </div>
                        </div>
                        <span class="badge bg-primary-subtle text-primary rounded-pill">Upcoming</span>
                    </div>

                    <div class="d-flex align-items-center justify-content-between gap-3 pt-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="event-date-box" style="background: rgba(234, 88, 12, 0.1); color: #ea580c;">
                                <span style="font-size: 0.65rem;">DEC</span>
                                <span class="fs-5">11</span>
                            </div>
                            <div>
                                <div class="fw-bold small">Academic Advisory & Career Day</div>
                                <div class="text-muted" style="font-size: 0.78rem;">
                                    <i class="far fa-clock me-1"></i>02:00 PM - 04:00 PM • <i class="fas fa-map-marker-alt ms-1 me-1"></i>Room 204
                                </div>
                            </div>
                        </div>
                        <span class="badge bg-warning-subtle text-warning rounded-pill">Upcoming</span>
                    </div>
                </div>

                <!-- Observer Pattern Audit Log Card -->
                <div class="panel-card p-4 mt-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h6 class="fw-bold mb-0">
                            <i class="fas fa-bell text-primary me-2"></i>Recent Registration Activity (Observer Log)
                        </h6>
                        <span class="badge bg-primary-subtle text-primary rounded-pill">
                            <%= eventCount %> Events
                        </span>
                    </div>
                    <ul class="list-group list-group-flush small">
                        <% if (auditLogs == null || auditLogs.isEmpty()) { %>
                            <li class="list-group-item text-muted px-0">No registration events recorded yet. Submit the form to test.</li>
                        <% } else {
                            for (int i = auditLogs.size() - 1; i >= 0 && i >= auditLogs.size() - 5; i--) { %>
                                <li class="list-group-item px-0"><%= auditLogs.get(i) %></li>
                        <%  }
                        } %>
                    </ul>
                </div>
            </div>

            <!-- Right Column: Course Registration Form -->
            <div class="col-lg-5">
                <div class="panel-card p-4">
                    <h5 class="fw-bold mb-4">
                        <i class="fas fa-edit text-primary me-2"></i>Course Registration Form
                    </h5>

                    <form action="register" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Student ID:</label>
                            <input type="number" name="studentId" class="form-control rounded-3"
                                   value="<%= studentId %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Full Name:</label>
                            <input type="text" name="fullName" class="form-control rounded-3"
                                   value="<%= currentStudent.getFullName() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Semester (Builder):</label>
                            <select name="semester" class="form-select rounded-3">
                                <option value="Spring 2026" selected>Spring 2026</option>
                                <option value="Summer 2026">Summer 2026</option>
                                <option value="Fall 2026">Fall 2026</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Previously Completed Course Code:</label>
                            <input type="text" name="completedCourse" class="form-control rounded-3"
                                   placeholder="e.g. CS101 (or None)">
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold small">Target Course Code:</label>
                            <input type="text" id="targetCourseInput" name="targetCourse" class="form-control rounded-3"
                                   placeholder="e.g. CS102" required>
                        </div>

                        <button type="submit" class="btn btn-submit-grad">
                            <i class="fas fa-check-circle me-2"></i>Register Course
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </main>

    <!-- ================= MODALS ================= -->

    <!-- 1. Course Catalog Modal -->
    <div class="modal fade" id="catalogModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-book text-primary me-2"></i>Course Catalog & Prerequisites</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item d-flex justify-content-between align-items-center">
                            <div>
                                <strong>CS101</strong> — Intro to Programming
                                <div class="text-muted">Prerequisite: None • Open Enrollment Strategy</div>
                            </div>
                            <button type="button" class="btn btn-sm btn-outline-primary rounded-pill"
                                    data-bs-dismiss="modal" onclick="selectCourseAndFocus('CS101')">Select</button>
                        </li>
                        <li class="list-group-item d-flex justify-content-between align-items-center">
                            <div>
                                <strong>CS102</strong> — Object-Oriented Programming
                                <div class="text-muted">Prerequisite: CS101 • Prerequisite Strategy</div>
                            </div>
                            <button type="button" class="btn btn-sm btn-outline-primary rounded-pill"
                                    data-bs-dismiss="modal" onclick="selectCourseAndFocus('CS102')">Select</button>
                        </li>
                        <li class="list-group-item d-flex justify-content-between align-items-center">
                            <div>
                                <strong>CS201</strong> — Data Structures & Algorithms
                                <div class="text-muted">Prerequisite: CS102 • Prerequisite Strategy</div>
                            </div>
                            <button type="button" class="btn btn-sm btn-outline-primary rounded-pill"
                                    data-bs-dismiss="modal" onclick="selectCourseAndFocus('CS201')">Select</button>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- 2. Attendance Modal -->
    <div class="modal fade" id="attendanceModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-calendar-check text-success me-2"></i>Attendance Summary</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <div class="d-flex justify-content-between align-items-center p-3 rounded-3 border mb-3">
                        <div>
                            <div class="fw-bold">Overall Semester Attendance</div>
                            <div class="text-muted">Minimum required: 75%</div>
                        </div>
                        <span class="badge bg-success fs-6">94.5%</span>
                    </div>
                    <table class="table table-sm mb-0">
                        <thead><tr><th>Course</th><th>Attended</th><th>Total</th><th>Rate</th></tr></thead>
                        <tbody>
                            <tr><td class="fw-bold">CS101</td><td>28</td><td>30</td><td>93.3%</td></tr>
                            <tr><td class="fw-bold">CS102</td><td>29</td><td>30</td><td>96.7%</td></tr>
                            <tr><td class="fw-bold">MATH101</td><td>28</td><td>30</td><td>93.3%</td></tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- 3. Assignments Modal -->
    <div class="modal fade" id="assignmentsModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-tasks text-warning me-2"></i>Assignments & Submissions</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item d-flex justify-content-between align-items-center px-0">
                            <div>
                                <strong>CS102 — Design Patterns Lab</strong>
                                <div class="text-muted">Due: Dec 02, 2026</div>
                            </div>
                            <span id="assignStatus1" class="badge bg-warning-subtle text-warning">Pending</span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between align-items-center px-0">
                            <div>
                                <strong>CS101 — Java Collections Project</strong>
                                <div class="text-muted">Submitted on Nov 18, 2026</div>
                            </div>
                            <span class="badge bg-success-subtle text-success">Graded (95/100)</span>
                        </li>
                    </ul>
                    <button type="button" class="btn btn-primary btn-sm w-100 rounded-3" onclick="markAssignmentSubmitted()">
                        Mark CS102 Lab as Submitted
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- 4. Grades Modal -->
    <div class="modal fade" id="gradesModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-chart-bar text-warning me-2"></i>Academic GradeSheet</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <table class="table table-sm align-middle mb-2">
                        <thead><tr><th>Course</th><th>Credits</th><th>Status</th><th>Grade</th></tr></thead>
                        <tbody>
                            <% if (completedList == null || completedList.isEmpty()) { %>
                                <tr><td colspan="4" class="text-muted text-center py-3">No courses recorded yet.</td></tr>
                            <% } else {
                                for (String c : completedList) { %>
                                <tr>
                                    <td class="fw-bold"><%= c %></td>
                                    <td>3.0</td>
                                    <td><span class="badge bg-success-subtle text-success">Completed / Enrolled</span></td>
                                    <td class="fw-bold">A</td>
                                </tr>
                            <%  }
                            } %>
                        </tbody>
                    </table>
                    <div class="text-end fw-semibold">Cumulative GPA: 3.85 / 4.00</div>
                </div>
            </div>
        </div>
    </div>

    <!-- 5. Fees Details Modal -->
    <div class="modal fade" id="feesModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-dollar-sign text-success me-2"></i>Tuition & Fees Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <div class="d-flex justify-content-between align-items-center p-3 rounded-3 border mb-3">
                        <div>
                            <div class="fw-bold">Spring 2026 Tuition Balance</div>
                            <div class="text-muted">Receipt #INV-2026-0891</div>
                        </div>
                        <span class="badge bg-success">Paid in Full</span>
                    </div>
                    <table class="table table-sm mb-0">
                        <thead><tr><th>Description</th><th>Amount</th><th>Status</th></tr></thead>
                        <tbody>
                            <tr><td>Semester Tuition Fee</td><td>$1,450.00</td><td>Paid</td></tr>
                            <tr><td>Laboratory & Library Access</td><td>$150.00</td><td>Paid</td></tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- 6. Notices & Student Notifications Modal (DB Backed) -->
    <div class="modal fade" id="noticesModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-bell text-primary me-2"></i>Student Notifications & Notices</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <div class="fw-semibold mb-2">Your Personal Alerts (MySQL):</div>
                    <ul class="list-group list-group-flush mb-3">
                        <% if (dbNotifications == null || dbNotifications.isEmpty()) { %>
                            <li class="list-group-item px-0 text-muted">No database notifications yet. Reserve a library seat to test.</li>
                        <% } else {
                            for (String n : dbNotifications) { %>
                                <li class="list-group-item px-0">
                                    <i class="fas fa-info-circle text-primary me-2"></i><%= n %>
                                </li>
                        <%  }
                        } %>
                    </ul>

                    <div class="fw-semibold mb-2">Campus Announcements:</div>
                    <div class="p-3 rounded-3 border mb-2">
                        <div class="d-flex justify-content-between">
                            <strong>Spring 2026 Course Add/Drop Deadline</strong>
                            <span class="badge bg-primary">NEW</span>
                        </div>
                        <div class="text-muted mt-1">All course registrations and prerequisite validations must be finalized before Dec 10, 2026.</div>
                    </div>
                    <div class="p-3 rounded-3 border">
                        <strong>Extended Library Hours During Finals</strong>
                        <div class="text-muted mt-1">Main Library study pods remain open until 10:00 PM starting Dec 08.</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 7. Exam Schedule Modal -->
    <div class="modal fade" id="examModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-clipboard-list text-success me-2"></i>Final Exam Timetable</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <table class="table table-sm align-middle mb-0">
                        <thead><tr><th>Course</th><th>Date</th><th>Time</th><th>Room</th></tr></thead>
                        <tbody>
                            <tr><td class="fw-bold">CS101</td><td>Dec 14, 2026</td><td>09:00 AM</td><td>Block A - 204</td></tr>
                            <tr><td class="fw-bold">CS102</td><td>Dec 16, 2026</td><td>01:30 PM</td><td>Lab Hall 3</td></tr>
                            <tr><td class="fw-bold">CS201</td><td>Dec 19, 2026</td><td>10:00 AM</td><td>Auditorium B</td></tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- 8. Library Reservation Modal (MySQL Persisted + Cancel) -->
    <div class="modal fade" id="libraryModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-university text-primary me-2"></i>Library Study Seat Reservation</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <form action="library" method="post" class="mb-3">
                        <input type="hidden" name="action" value="reserve">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Select Study Zone:</label>
                            <select name="studyZone" class="form-select form-select-sm rounded-3">
                                <option value="Silent Reading Hall - Desk 12">Silent Reading Hall - Desk 12</option>
                                <option value="Collaborative Pod B - Floor 2">Collaborative Pod B - Floor 2</option>
                                <option value="Digital Media Lab - Station 05">Digital Media Lab - Station 05</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Time Slot:</label>
                            <select name="timeSlot" class="form-select form-select-sm rounded-3">
                                <option value="10:00 AM - 12:00 PM">10:00 AM - 12:00 PM</option>
                                <option value="02:00 PM - 04:00 PM">02:00 PM - 04:00 PM</option>
                                <option value="05:00 PM - 07:00 PM">05:00 PM - 07:00 PM</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary fw-semibold w-100 rounded-3">
                            Confirm Reservation (Save to MySQL)
                        </button>
                    </form>

                    <div class="fw-semibold mb-1">Confirmed Reservations in Database:</div>
                    <ul class="list-group list-group-flush mb-0">
                        <% if (dbReservations == null || dbReservations.isEmpty()) { %>
                            <li class="list-group-item px-0 text-muted">No reservations saved in database yet.</li>
                        <% } else {
                            for (String item : dbReservations) {
                                int resId = -1;
                                if (item.startsWith("#") && item.contains(" —")) {
                                    try {
                                        resId = Integer.parseInt(item.substring(1, item.indexOf(" —")).trim());
                                    } catch (NumberFormatException ignored) {
                                    }
                                }
                        %>
                            <li class="list-group-item px-0 d-flex justify-content-between align-items-center">
                                <span><i class="fas fa-check-circle text-success me-2"></i><%= item %></span>
                                <% if (resId > 0) { %>
                                    <form action="library" method="post" class="m-0">
                                        <input type="hidden" name="action" value="cancel">
                                        <input type="hidden" name="reservationId" value="<%= resId %>">
                                        <button type="submit" class="btn btn-sm btn-outline-danger py-0 px-2 rounded-pill">Cancel</button>
                                    </form>
                                <% } %>
                            </li>
                        <%  }
                        } %>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- 9. Staffs / Faculty Directory Modal -->
    <div class="modal fade" id="staffsModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-users text-info me-2"></i>Faculty & Staff Directory</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item px-0">
                            <strong>Dr. Alan Turing</strong> — Department Chair, Computer Science
                            <div class="text-muted">Office: Block B-301 • alan.turing@atlas.edu</div>
                        </li>
                        <li class="list-group-item px-0">
                            <strong>Prof. Grace Hopper</strong> — Object-Oriented Systems (CS102)
                            <div class="text-muted">Office: Block B-210 • grace.hopper@atlas.edu</div>
                        </li>
                        <li class="list-group-item px-0">
                            <strong>Ms. Sarah Lin</strong> — Student Academic Advisor
                            <div class="text-muted">Office: Admin Hall 104 • advising@atlas.edu</div>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- 10. Student Support Chatbox Modal -->
    <div class="modal fade" id="chatModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-comment-dots text-danger me-2"></i>Academic Support Chatbox</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <div id="chatMessages" class="border rounded-3 p-3 mb-3" style="height: 180px; overflow-y: auto;">
                        <div class="mb-2"><strong>Atlas Support:</strong> Hello <%= currentStudent.getFullName() %>! How can we help with your registration today?</div>
                    </div>
                    <div class="input-group input-group-sm">
                        <input type="text" id="chatInput" class="form-control" placeholder="Type your question...">
                        <button type="button" class="btn btn-primary" onclick="sendSupportMessage()">Send</button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 11. Validation Status Modal -->
    <div class="modal fade" id="statusModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-award text-danger me-2"></i>Enrollment & Prerequisite Status</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <div class="d-flex justify-content-between align-items-center mb-3 p-3 rounded-3 border">
                        <div>
                            <div class="fw-bold">Academic Standing</div>
                            <div class="text-muted">Eligible for Standard Course Load (18 Credits Max)</div>
                        </div>
                        <span class="badge bg-success">Cleared</span>
                    </div>
                    <p class="fw-semibold mb-2">Completed Prerequisites on File:</p>
                    <div>
                        <% if (completedList == null || completedList.isEmpty()) { %>
                            <span class="text-muted">None</span>
                        <% } else {
                            for (String c : completedList) { %>
                                <span class="badge bg-primary me-1"><%= c %></span>
                        <%  }
                        } %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 12. Upcoming Events Full Calendar Modal -->
    <div class="modal fade" id="eventsModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-calendar-day text-primary me-2"></i>Campus Events Calendar</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item px-0"><strong>Dec 05, 2026:</strong> Tech & Science Exhibition (Main Auditorium, 10:00 AM)</li>
                        <li class="list-group-item px-0"><strong>Dec 11, 2026:</strong> Academic Advisory & Career Day (Room 204, 02:00 PM)</li>
                        <li class="list-group-item px-0"><strong>Dec 14, 2026:</strong> Final Examinations Begin</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- 13. Student Profile Modal -->
    <div class="modal fade" id="profileModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-user text-primary me-2"></i>My Student Profile</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <p><strong>Full Name:</strong> <%= currentStudent.getFullName() %></p>
                    <p><strong>Student ID:</strong> <%= studentId %></p>
                    <p><strong>Program:</strong> B.Sc. in Computer Science</p>
                    <p class="mb-2"><strong>Courses on Record:</strong></p>
                    <% if (completedList == null || completedList.isEmpty()) { %>
                        <span class="text-muted">None</span>
                    <% } else {
                        for (String c : completedList) { %>
                            <span class="badge bg-primary me-1"><%= c %></span>
                    <%  }
                    } %>
                </div>
            </div>
        </div>
    </div>

    <!-- 14. Design Patterns Architecture Modal -->
    <div class="modal fade" id="patternsModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fas fa-shield-alt text-success me-2"></i>Active Design Patterns</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body small">
                    <p><strong>Builder:</strong> <code>CourseRegistrationRequest</code> builds clean registration payloads with semester & completed courses.</p>
                    <p><strong>Factory:</strong> <code>ValidationStrategyFactory</code> selects the validation strategy based on course prerequisites.</p>
                    <p><strong>Strategy:</strong> <code>PrerequisiteValidationStrategy</code> and <code>OpenEnrollmentStrategy</code>.</p>
                    <p class="mb-0"><strong>Observer:</strong> <code>RegistrationEventManager</code> and <code>AcademicLogObserver</code> log every registration event.</p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const themeToggleBtn = document.getElementById('themeToggleBtn');
        const themeIcon = document.getElementById('themeIcon');
        const themeText = document.getElementById('themeText');

        function applyTheme(isDark) {
            document.body.classList.toggle('dark-mode', isDark);
            themeIcon.className = isDark ? 'fas fa-sun me-2' : 'fas fa-moon me-2';
            themeText.textContent = isDark ? 'Light Mode' : 'Dark Mode';
        }

        applyTheme(localStorage.getItem('atlasTheme') === 'dark');

        themeToggleBtn.addEventListener('click', () => {
            const nextDark = !document.body.classList.contains('dark-mode');
            localStorage.setItem('atlasTheme', nextDark ? 'dark' : 'light');
            applyTheme(nextDark);
        });

        const searchInput = document.getElementById('portalSearchInput');
        if (searchInput) {
            searchInput.addEventListener('input', function () {
                const query = this.value.trim().toLowerCase();
                document.querySelectorAll('#quickAccessGrid .tile-item').forEach(tile => {
                    const text = (tile.textContent + ' ' + tile.getAttribute('data-keywords')).toLowerCase();
                    tile.style.display = text.includes(query) ? '' : 'none';
                });
            });
        }

        function selectCourseAndFocus(courseCode) {
            const input = document.getElementById('targetCourseInput');
            if (input) {
                input.value = courseCode;
                input.focus();
            }
        }

        function markAssignmentSubmitted() {
            const badge = document.getElementById('assignStatus1');
            badge.className = 'badge bg-success-subtle text-success';
            badge.textContent = 'Submitted';
        }

        function sendSupportMessage() {
            const input = document.getElementById('chatInput');
            const box = document.getElementById('chatMessages');
            const msg = input.value.trim();
            if (!msg) return;
            box.innerHTML += '<div class="mb-2 text-end"><strong>You:</strong> ' + msg.replace(/</g, '&lt;') + '</div>';
            box.innerHTML += '<div class="mb-2 text-primary"><strong>Atlas Support:</strong> Thanks! An academic advisor has logged your inquiry.</div>';
            input.value = '';
            box.scrollTop = box.scrollHeight;
        }
    </script>
</body>
</html>