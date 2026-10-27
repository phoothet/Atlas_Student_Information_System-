<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registration Result</title>
        <style>
            body { font-family: Arial, sans-serif; background-color: #f4f7f6; padding: 30px; }
            .container { max-width: 500px; background: white; padding: 20px; border-radius: 8px; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); }
            h2 { color: #333; }
            .message { padding: 15px; border-radius: 5px; margin-top: 15px; background: #e2e3e5; color: #383d41; }
            a { display: inline-block; margin-top: 15px; text-decoration: none; color: #007bff; }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Registration Status</h2>
            <p><strong>Student Name:</strong> ${studentName}</p>
            <p><strong>Target Course:</strong> ${courseCode}</p>
            
            <div class="message">
                <p><strong>Result:</strong> ${resultMessage}</p>
            </div>
            
            <a href="index.jsp">&laquo; Register Another Course</a>
        </div>
    </body>
</html>