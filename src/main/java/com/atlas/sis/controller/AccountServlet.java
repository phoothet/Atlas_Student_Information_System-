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

@WebServlet("/create-account")
public class AccountServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idStr = request.getParameter("studentId");
            String nameStr = request.getParameter("fullName");
            String passStr = request.getParameter("password");

            if (idStr == null || nameStr == null || passStr == null
                    || idStr.trim().isEmpty() || nameStr.trim().isEmpty() || passStr.trim().isEmpty()) {
                request.setAttribute("error", "Please fill in Student ID, Full Name, and Password.");
                request.getRequestDispatcher("register-account.jsp").forward(request, response);
                return;
            }

            int studentId = Integer.parseInt(idStr.trim());
            String fullName = nameStr.trim();
            String password = passStr.trim();

            Student newStudent = new Student(studentId, fullName, password);
            StudentRepository.addStudent(newStudent);

            if (StudentRepository.getLastError() != null) {
                request.setAttribute("error", "DB Save Error: " + StudentRepository.getLastError());
                request.getRequestDispatcher("register-account.jsp").forward(request, response);
                return;
            }

            HttpSession session = request.getSession();
            session.setAttribute("student", newStudent);
            response.sendRedirect("index.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Account creation error: " + e.getMessage());
            request.getRequestDispatcher("register-account.jsp").forward(request, response);
        }
    }
}