package com.atlas.sis.controller;

import com.atlas.sis.model.Student;
import com.atlas.sis.repository.StudentRepository;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("studentId");
        String passwordParam = request.getParameter("password");

        if (idParam == null || passwordParam == null || idParam.trim().isEmpty() || passwordParam.trim().isEmpty()) {
            request.setAttribute("error", "Invalid Student ID or Password! (idParam=" + idParam + ", passParam=" + passwordParam + ")");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try {
            int studentId = Integer.parseInt(idParam.trim());
            String password = passwordParam.trim();

            Student student = StudentRepository.findById(studentId);

            if (student == null) {
                request.setAttribute("error", "Invalid Student ID or Password! (Student ID " + studentId + " not found in DB)");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            String dbPass = student.getPassword();
            if (dbPass != null && dbPass.trim().equals(password)) {
                HttpSession session = request.getSession();
                session.setAttribute("student", student);
                response.sendRedirect("index.jsp");
            } else {
                request.setAttribute("error", "Invalid Student ID or Password! (DB password mismatch for ID " + studentId + ")");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Please enter a valid numeric Student ID.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}