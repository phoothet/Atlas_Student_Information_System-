<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Atlas SIS - Student List</title>
        <style>
            body { font-family: Arial, sans-serif; background-color: #f4f7f6; padding: 30px; }
            .container { max-width: 800px; background: white; padding: 20px; border-radius: 8px; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); margin: auto; }
            h2 { color: #333; }
            table { width: 100%; border-collapse: collapse; margin-top: 20px; }
            th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
            th { background-color: #007bff; color: white; }
            a { display: inline-block; margin-top: 15px; text-decoration: none; color: #007bff; }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Registered Students List</h2>
            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Full Name</th>
                        <th>Email</th>
                        <th>Completed Courses</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="student" items="${studentList}">
                        <tr>
                            <td>${student.studentId}</td>
                            <td>${student.fullName}</td>
                            <td>${student.email}</td>
                            <td>${student.completedCourseCodes}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <a href="index.jsp">&laquo; Back to Registration</a>
        </div>
    </body>
</html>