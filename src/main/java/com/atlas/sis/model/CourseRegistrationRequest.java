package com.atlas.sis.model;

import java.util.ArrayList;
import java.util.List;

public class CourseRegistrationRequest {
    private final int studentId;
    private final String studentName;
    private final String targetCourseCode;
    private final List<String> completedCourses;
    private final String semester;

    private CourseRegistrationRequest(Builder builder) {
        this.studentId = builder.studentId;
        this.studentName = builder.studentName;
        this.targetCourseCode = builder.targetCourseCode;
        this.completedCourses = builder.completedCourses;
        this.semester = builder.semester;
    }

    public int getStudentId() { return studentId; }
    public String getStudentName() { return studentName; }
    public String getTargetCourseCode() { return targetCourseCode; }
    public List<String> getCompletedCourses() { return completedCourses; }
    public String getSemester() { return semester; }

    public static class Builder {
        private final int studentId;
        private final String targetCourseCode;
        private String studentName = "Unknown Student";
        private List<String> completedCourses = new ArrayList<>();
        private String semester = "Spring 2026";

        public Builder(int studentId, String targetCourseCode) {
            this.studentId = studentId;
            this.targetCourseCode = targetCourseCode;
        }

        public Builder studentName(String studentName) {
            if (studentName != null && !studentName.trim().isEmpty()) {
                this.studentName = studentName.trim();
            }
            return this;
        }

        public Builder completedCourses(List<String> completedCourses) {
            if (completedCourses != null) {
                this.completedCourses = new ArrayList<>(completedCourses);
            }
            return this;
        }

        public Builder semester(String semester) {
            if (semester != null && !semester.trim().isEmpty()) {
                this.semester = semester.trim();
            }
            return this;
        }

        public CourseRegistrationRequest build() {
            return new CourseRegistrationRequest(this);
        }
    }
}