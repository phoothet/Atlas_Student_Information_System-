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

@WebServlet("/students")
public class StudentServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Correct capital 'S' and 'R' for static repository call
        List<Student> students = StudentRepository.getAllStudents();
        
        request.setAttribute("students", students);
        request.getRequestDispatcher("student.jsp").forward(request, response);
    }
}