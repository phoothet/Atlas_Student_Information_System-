package com.atlas.sis.controller;

import com.atlas.sis.model.Student;
import com.atlas.sis.repository.LibraryReservationRepository;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/library")
public class LibraryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Student currentStudent = (session != null) ? (Student) session.getAttribute("student") : null;

        if (currentStudent == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        int studentId = currentStudent.getStudentId();

        if ("cancel".equals(action)) {
            String resIdParam = request.getParameter("reservationId");
            if (resIdParam != null && !resIdParam.trim().isEmpty()) {
                try {
                    int reservationId = Integer.parseInt(resIdParam.trim());
                    LibraryReservationRepository.cancelReservation(reservationId, studentId);
                    session.setAttribute("libraryMessage", "Reservation #" + reservationId + " cancelled and notification sent.");
                } catch (NumberFormatException ignored) {
                }
            }
        } else {
            String studyZone = request.getParameter("studyZone");
            String timeSlot = request.getParameter("timeSlot");
            if (studyZone != null && timeSlot != null && !studyZone.trim().isEmpty() && !timeSlot.trim().isEmpty()) {
                LibraryReservationRepository.addReservation(studentId, studyZone.trim(), timeSlot.trim());
                session.setAttribute("libraryMessage", "Confirmed & Saved to DB: " + studyZone.trim() + " (" + timeSlot.trim() + ")");
            }
        }

        response.sendRedirect("index.jsp");
    }
}