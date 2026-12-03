<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Atlas SIS - Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #e0f2fe, #fce7f3); height: 100vh; display: flex; align-items: center; justify-content: center; }
        .card { border: none; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card p-4 bg-white">
                    <div class="text-center mb-4">
                        <i class="fas fa-graduation-cap fa-3x text-primary mb-2"></i>
                        <h3 class="fw-bold text-dark">Atlas SIS Login</h3>
                        <p class="text-muted small">Enter your credentials to access portal</p>
                    </div>

                    <% if(request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger py-2 small"><%= request.getAttribute("error") %></div>
                    <% } %>

                    <form action="login" method="POST">
    <div class="mb-3">
        <label class="form-label fw-bold small">Student ID:</label>
        <input type="number" id="studentId" name="studentId" class="form-control rounded-3" placeholder="e.g. 240504505" required>
    </div>
    <div class="mb-4">
        <label class="form-label fw-bold small">Password:</label>
        <input type="password" id="password" name="password" class="form-control rounded-3" placeholder="Enter your password" required>
    </div>
    <button type="submit" class="btn btn-primary w-100 py-2 rounded-pill fw-bold shadow-sm" style="background: linear-gradient(135deg, #6366f1, #a855f7); border: none;">
        <i class="fas fa-sign-in-alt me-2"></i> Login to Portal
    </button>
</form>
                    <div class="text-center mt-3">
                        <span class="small text-muted">Don't have an account? </span>
                        <a href="register-account.jsp" class="small fw-bold text-decoration-none text-primary">Register here</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>