package com.atlas.sis.controller;

import com.atlas.sis.model.Student;
import com.atlas.sis.service.RegistrationService;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "RegistrationServlet", urlPatterns = {"/register"})
public class RegistrationServlet extends HttpServlet {

    private RegistrationService registrationService;

    @Override
    public void init() throws ServletException {
        super.init();
        registrationService = new RegistrationService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");

        String studentId = request.getParameter("studentId");
        String fullName = request.getParameter("fullName");
        String courseCode = request.getParameter("courseCode");
        String completedCourse = request.getParameter("completedCourse");

        Student student = new Student(studentId, fullName, "student@atlas.edu.tr");
        if (completedCourse != null && !completedCourse.trim().isEmpty()) {
            student.addCompletedCourse(completedCourse.trim());
        }

        String resultMessage = registrationService.validateAndRegister(student, courseCode);

        request.setAttribute("studentName", fullName);
        request.setAttribute("courseCode", courseCode);
        request.setAttribute("resultMessage", resultMessage);

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}