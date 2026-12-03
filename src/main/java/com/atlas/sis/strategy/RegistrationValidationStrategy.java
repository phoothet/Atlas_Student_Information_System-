package com.atlas.sis.strategy;

import com.atlas.sis.model.Course;
import com.atlas.sis.model.CourseRegistrationRequest;
import com.atlas.sis.model.Student;

public interface RegistrationValidationStrategy {
    String validate(Student student, Course targetCourse, CourseRegistrationRequest request);
}