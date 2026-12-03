package com.atlas.sis.repository;

import com.atlas.sis.model.Student;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class StudentRepository {

    private static volatile String lastError = null;

    public static String getLastError() {
        return lastError;
    }

    public static void addStudent(Student student) {
        if (student == null) {
            return;
        }
        lastError = null;
        String sql = "INSERT INTO students (student_id, full_name, password) VALUES (?, ?, ?) "
                   + "ON DUPLICATE KEY UPDATE full_name = VALUES(full_name), password = VALUES(password)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, student.getStudentId());
            ps.setString(2, student.getFullName());
            ps.setString(3, student.getPassword() != null ? student.getPassword() : "12345");
            ps.executeUpdate();

            if (student.getCompletedCourseCodes() != null) {
                for (String code : student.getCompletedCourseCodes()) {
                    saveCompletedCourse(student.getStudentId(), code);
                }
            }
        } catch (SQLException e) {
            lastError = e.getMessage();
            e.printStackTrace();
        }
    }

    public static Student findById(int studentId) {
        lastError = null;
        String sql = "SELECT student_id, full_name, password FROM students WHERE student_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Student student = new Student(
                            rs.getInt("student_id"),
                            rs.getString("full_name"),
                            rs.getString("password")
                    );
                    loadCompletedCourses(student);
                    return student;
                }
            }
        } catch (SQLException e) {
            lastError = e.getMessage();
            e.printStackTrace();
        }
        return null;
    }

    public static List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT student_id, full_name, password FROM students ORDER BY student_id";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Student student = new Student(
                        rs.getInt("student_id"),
                        rs.getString("full_name"),
                        rs.getString("password")
                );
                loadCompletedCourses(student);
                list.add(student);
            }
        } catch (SQLException e) {
            lastError = e.getMessage();
            e.printStackTrace();
        }
        return list;
    }

    public static void saveCompletedCourse(int studentId, String courseCode) {
        if (courseCode == null || courseCode.trim().isEmpty() || "None".equalsIgnoreCase(courseCode.trim())) {
            return;
        }
        String normalized = courseCode.trim().toUpperCase();
        String checkSql = "SELECT id FROM completed_courses WHERE student_id = ? AND course_code = ?";
        String insertSql = "INSERT INTO completed_courses (student_id, course_code) VALUES (?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            checkPs.setInt(1, studentId);
            checkPs.setString(2, normalized);
            try (ResultSet rs = checkPs.executeQuery()) {
                if (!rs.next()) {
                    try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                        insertPs.setInt(1, studentId);
                        insertPs.setString(2, normalized);
                        insertPs.executeUpdate();
                    }
                }
            }
        } catch (SQLException e) {
            lastError = e.getMessage();
            e.printStackTrace();
        }
    }

    private static void loadCompletedCourses(Student student) {
        String sql = "SELECT course_code FROM completed_courses WHERE student_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, student.getStudentId());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    student.addCompletedCourse(rs.getString("course_code"));
                }
            }
        } catch (SQLException e) {
            lastError = e.getMessage();
            e.printStackTrace();
        }
    }
}