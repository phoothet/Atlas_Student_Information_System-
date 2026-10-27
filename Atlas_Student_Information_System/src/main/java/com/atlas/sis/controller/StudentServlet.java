package com.atlas.sis.controller;

import com.atlas.sis.model.Student;
import com.atlas.sis.repository.StudentRepository;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "StudentServlet", urlPatterns = {"/students"})
public class StudentServlet extends HttpServlet {

    private StudentRepository studentRepository;

    @Override
    public void init() throws ServletException {
        super.init();
        studentRepository = new StudentRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> studentList = studentRepository.getAllStudents();
        request.setAttribute("studentList", studentList);
        request.getRequestDispatcher("students.jsp").forward(request, response);
    }
}