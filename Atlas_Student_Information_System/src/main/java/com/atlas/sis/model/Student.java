package com.atlas.sis.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class Student implements Serializable {
    private String studentId;
    private String fullName;
    private String email;
    private List<String> completedCourseCodes;

    public Student() {
        this.completedCourseCodes = new ArrayList<>();
    }

    public Student(String studentId, String fullName, String email) {
        this.studentId = studentId;
        this.fullName = fullName;
        this.email = email;
        this.completedCourseCodes = new ArrayList<>();
    }

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public List<String> getCompletedCourseCodes() {
        return completedCourseCodes;
    }

    public void setCompletedCourseCodes(List<String> completedCourseCodes) {
        this.completedCourseCodes = completedCourseCodes;
    }

    public void addCompletedCourse(String courseCode) {
        if (!this.completedCourseCodes.contains(courseCode)) {
            this.completedCourseCodes.add(courseCode);
        }
    }
}