package com.atlas.sis.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class LibraryReservationRepository {

    public static void addReservation(int studentId, String studyZone, String timeSlot) {
        String sql = "INSERT INTO library_reservations (student_id, study_zone, time_slot) VALUES (?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setString(2, studyZone);
            ps.setString(3, timeSlot);
            ps.executeUpdate();

            addNotification(studentId, "Library Confirmed: " + studyZone + " (" + timeSlot + ")");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static void cancelReservation(int reservationId, int studentId) {
        String sql = "DELETE FROM library_reservations WHERE id = ? AND student_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reservationId);
            ps.setInt(2, studentId);
            int deleted = ps.executeUpdate();
            if (deleted > 0) {
                addNotification(studentId, "Library Reservation #" + reservationId + " cancelled.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static List<String> getReservationsByStudent(int studentId) {
        List<String> items = new ArrayList<>();
        String sql = "SELECT id, study_zone, time_slot FROM library_reservations WHERE student_id = ? ORDER BY id DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add("#" + rs.getInt("id") + " — " + rs.getString("study_zone") + " (" + rs.getString("time_slot") + ")");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    public static void addNotification(int studentId, String message) {
        String sql = "INSERT INTO student_notifications (student_id, message) VALUES (?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setString(2, message);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static List<String> getNotificationsByStudent(int studentId) {
        List<String> notis = new ArrayList<>();
        String sql = "SELECT message, created_at FROM student_notifications WHERE student_id = ? ORDER BY id DESC LIMIT 10";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    notis.add(rs.getString("message") + " [" + rs.getTimestamp("created_at") + "]");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return notis;
    }
}