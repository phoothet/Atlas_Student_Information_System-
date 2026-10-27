package com.atlas.sis.service;

import com.atlas.sis.model.Course;
import com.atlas.sis.model.Student;
import com.atlas.sis.repository.CourseRepository;
import java.util.List;

public class RegistrationService {
    private final CourseRepository courseRepository;

    public RegistrationService() {
        this.courseRepository = new CourseRepository();
    }

    public boolean canRegisterCourse(Student student, String courseCode) {
        if (student == null || courseCode == null) {
            return false;
        }

        Course targetCourse = courseRepository.getCourseByCode(courseCode);
        if (targetCourse == null) {
            return false;
        }

        String prerequisite = targetCourse.getPrerequisiteCode();

        if (prerequisite == null || prerequisite.equalsIgnoreCase("None") || prerequisite.trim().isEmpty()) {
            return true;
        }

        List<String> completedCourses = student.getCompletedCourseCodes();
        if (completedCourses != null && completedCourses.contains(prerequisite.toUpperCase())) {
            return true;
        }

        return false;
    }

    public String validateAndRegister(Student student, String courseCode) {
        Course targetCourse = courseRepository.getCourseByCode(courseCode);
        
        if (targetCourse == null) {
            return "Error: Course code does not exist.";
        }

        if (student.getCompletedCourseCodes() != null && student.getCompletedCourseCodes().contains(courseCode.toUpperCase())) {
            return "Warning: The student has already completed this course (" + courseCode + ").";
        }

        boolean isEligible = canRegisterCourse(student, courseCode);

        if (isEligible) {
            return "Success: The student is eligible to register for " + targetCourse.getCourseName() + ".";
        } else {
            String prerequisite = targetCourse.getPrerequisiteCode();
            return "Denied: Prerequisite course (" + prerequisite + ") must be completed first.";
        }
    }
}