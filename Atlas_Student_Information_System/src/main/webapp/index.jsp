<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Atlas SIS - Course Registration</title>
        <style>
            body { font-family: Arial, sans-serif; background-color: #f4f7f6; padding: 30px; }
            .container { max-width: 500px; background: white; padding: 20px; border-radius: 8px; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); }
            h2 { color: #333; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, select { width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
            button { background: #007bff; color: white; border: none; padding: 10px 15px; border-radius: 4px; cursor: pointer; }
            button:hover { background: #0056b3; }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Atlas Student Information System</h2>
            <form action="register" method="POST">
                <div class="form-group">
                    <label>Student ID:</label>
                    <input type="text" name="studentId" value="240504505" required>
                </div>
                <div class="form-group">
                    <label>Full Name:</label>
                    <input type="text" name="fullName" placeholder="e.g. Phoo Thet Chal" required>
                </div>
                <div class="form-group">
                    <label>Previously Completed Course Code (e.g. CS101):</label>
                    <input type="text" name="completedCourse" placeholder="None">
                </div>
                <div class="form-group">
                    <label>Target Course Code (e.g. CS102, CS201):</label>
                    <input type="text" name="courseCode" required>
                </div>
                <button type="submit">Register Course</button>
            </form>
        </div>
    </body>
</html>
<a href="students" style="display: inline-block; margin-top: 15px; text-decoration: none; color: #007bff;">&raquo; View All Registered Students</a>