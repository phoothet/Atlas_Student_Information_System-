package com.atlas.sis.strategy;

import com.atlas.sis.model.Course;
import com.atlas.sis.model.CourseRegistrationRequest;
import com.atlas.sis.model.Student;
import java.util.List;

public class PrerequisiteValidationStrategy implements RegistrationValidationStrategy {

    @Override
    public String validate(Student student, Course targetCourse, CourseRegistrationRequest request) {
        if (student == null || targetCourse == null) {
            return "Error: Invalid student or course information.";
        }

        String courseCode = targetCourse.getCourseCode();
        List<String> completed = student.getCompletedCourseCodes();

        if (completed != null && completed.contains(courseCode.toUpperCase())) {
            return "Warning: The student has already completed this course (" + courseCode + ").";
        }

        String prerequisite = targetCourse.getPrerequisiteCode();
        if (prerequisite == null || prerequisite.equalsIgnoreCase("None") || prerequisite.trim().isEmpty()) {
            return "Success: Eligible to register for " + targetCourse.getCourseName() + " (" + request.getSemester() + ").";
        }

        if (completed != null && completed.contains(prerequisite.toUpperCase())) {
            return "Success: Eligible to register for " + targetCourse.getCourseName() + " (" + request.getSemester() + ").";
        }

        return "Denied: Prerequisite course (" + prerequisite + ") must be completed first.";
    }
}