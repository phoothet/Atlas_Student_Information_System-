package com.atlas.sis.controller;

import com.atlas.sis.model.CourseRegistrationRequest;
import com.atlas.sis.model.Student;
import com.atlas.sis.repository.StudentRepository;
import com.atlas.sis.service.RegistrationService;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    private final RegistrationService registrationService = new RegistrationService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            String fullName = request.getParameter("fullName");
            String completedCourse = request.getParameter("completedCourse");
            String targetCourse = request.getParameter("targetCourse");
            String semester = request.getParameter("semester");

            if (semester == null || semester.trim().isEmpty()) {
                semester = "Spring 2026";
            }

            Student student = StudentRepository.findById(studentId);
            if (student == null) {
                student = new Student(studentId, fullName, "12345");
                StudentRepository.addStudent(student);
            } else if (fullName != null && !fullName.trim().isEmpty()) {
                student.setFullName(fullName.trim());
            }

            if (completedCourse != null && !completedCourse.trim().isEmpty() && !completedCourse.equalsIgnoreCase("None")) {
                student.addCompletedCourse(completedCourse);
            }

            // Builder Pattern ဖြင့် Request တည်ဆောက်ခြင်း
            CourseRegistrationRequest regRequest = new CourseRegistrationRequest.Builder(studentId, targetCourse)
                    .studentName(student.getFullName())
                    .completedCourses(student.getCompletedCourseCodes())
                    .semester(semester)
                    .build();

            // Factory + Strategy + Observer Pattern ပါဝင်သော Service ဖြင့် စစ်ဆေးခြင်း
            String resultMessage = registrationService.processRegistration(student, regRequest);

            HttpSession session = request.getSession();
            session.setAttribute("resultMessage", resultMessage);
            session.setAttribute("student", student);
            session.setAttribute("selectedSemester", semester);

            response.sendRedirect("result.jsp");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid Student ID format. Please enter numbers only.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}