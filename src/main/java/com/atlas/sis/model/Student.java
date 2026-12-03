package com.atlas.sis.model;

import java.util.ArrayList;
import java.util.List;

public class Student {
    private int studentId;
    private String fullName;
    private String password; // Password အသစ် ထည့်သွင်းခြင်း
    private List<String> completedCourses = new ArrayList<>();

    public Student() {}

    public Student(int studentId, String fullName, String password) {
        this.studentId = studentId;
        this.fullName = fullName;
        this.password = password;
    }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public List<String> getCompletedCourseCodes() { return completedCourses; }
    public List<String> getCompletedCourses() { return completedCourses; }

    public void addCompletedCourse(String courseCode) {
        if (courseCode != null && !courseCode.trim().isEmpty() && !completedCourses.contains(courseCode.toUpperCase())) {
            completedCourses.add(courseCode.trim().toUpperCase());
        }
    }
}