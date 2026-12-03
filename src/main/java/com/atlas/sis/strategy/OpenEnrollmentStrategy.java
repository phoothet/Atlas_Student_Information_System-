package com.atlas.sis.strategy;

import com.atlas.sis.model.Course;
import com.atlas.sis.model.CourseRegistrationRequest;
import com.atlas.sis.model.Student;

public class OpenEnrollmentStrategy implements RegistrationValidationStrategy {

    @Override
    public String validate(Student student, Course targetCourse, CourseRegistrationRequest request) {
        if (student == null || targetCourse == null) {
            return "Error: Invalid student or course information.";
        }
        return "Success: Open enrollment approved for " + targetCourse.getCourseName() + " (" + request.getSemester() + ").";
    }
}