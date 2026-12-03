<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.atlas.sis.model.Student" %>
<%@ page import="com.atlas.sis.observer.AcademicLogObserver" %>
<%@ page import="java.util.List" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String resultMessage = (String) session.getAttribute("resultMessage");
    if (resultMessage == null) {
        resultMessage = "No registration result available.";
    }
    String selectedSemester = (String) session.getAttribute("selectedSemester");
    if (selectedSemester == null) {
        selectedSemester = "Spring 2026";
    }
    boolean isSuccess = resultMessage.startsWith("Success:");
    boolean isWarning = resultMessage.startsWith("Warning:");
    List<String> logs = AcademicLogObserver.getAuditLogs();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atlas SIS - Registration Result</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #eef2ff, #f5f3ff);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 24px;
        }
        .result-card {
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 12px 32px rgba(15, 23, 42, 0.08);
            max-width: 600px;
            width: 100%;
            padding: 32px;
        }
        .btn-back {
            background: linear-gradient(135deg, #7c3aed, #8b5cf6);
            color: #ffffff;
            border: none;
            border-radius: 12px;
            padding: 12px 24px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
        }
        .btn-back:hover {
            opacity: 0.95;
            color: #ffffff;
        }
    </style>
</head>
<body>
    <div class="result-card">
        <div class="text-center mb-4">
            <% if (isSuccess) { %>
                <i class="fas fa-check-circle fa-3x text-success mb-3"></i>
                <h4 class="fw-bold">Registration Approved</h4>
            <% } else if (isWarning) { %>
                <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
                <h4 class="fw-bold">Already Completed</h4>
            <% } else { %>
                <i class="fas fa-times-circle fa-3x text-danger mb-3"></i>
                <h4 class="fw-bold">Registration Blocked</h4>
            <% } %>
            <p class="text-muted small mb-0">Processed via Builder, Factory, Strategy & Observer Patterns</p>
        </div>

        <div class="alert <%= isSuccess ? "alert-success" : (isWarning ? "alert-warning" : "alert-danger") %> rounded-3">
            <%= resultMessage %>
        </div>

        <div class="border rounded-3 p-3 mb-4 small bg-light">
            <div class="d-flex justify-content-between mb-1">
                <span class="text-muted">Student:</span>
                <strong><%= student.getFullName() %> (<%= student.getStudentId() %>)</strong>
            </div>
            <div class="d-flex justify-content-between mb-1">
                <span class="text-muted">Semester (Builder):</span>
                <strong><%= selectedSemester %></strong>
            </div>
            <div class="d-flex justify-content-between">
                <span class="text-muted">Courses on Record:</span>
                <strong><%= student.getCompletedCourseCodes() %></strong>
            </div>
        </div>

        <h6 class="fw-bold small mb-2"><i class="fas fa-history text-primary me-1"></i> Observer Audit Trail</h6>
        <ul class="list-group list-group-flush small mb-4">
            <% for (int i = logs.size() - 1; i >= 0 && i >= logs.size() - 3; i--) { %>
                <li class="list-group-item px-0"><%= logs.get(i) %></li>
            <% } %>
        </ul>

        <div class="text-center">
            <a href="index.jsp" class="btn-back">
                <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
            </a>
        </div>
    </div>
</body>
</html>