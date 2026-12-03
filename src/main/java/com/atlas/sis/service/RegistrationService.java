package com.atlas.sis.service;

import com.atlas.sis.factory.ValidationStrategyFactory;
import com.atlas.sis.model.Course;
import com.atlas.sis.model.CourseRegistrationRequest;
import com.atlas.sis.model.Student;
import com.atlas.sis.observer.AcademicLogObserver;
import com.atlas.sis.observer.RegistrationEventManager;
import com.atlas.sis.repository.CourseRepository;
import com.atlas.sis.strategy.RegistrationValidationStrategy;

public class RegistrationService {
    private final CourseRepository courseRepository;
    private final RegistrationEventManager eventManager;

    public RegistrationService() {
        this.courseRepository = new CourseRepository();
        this.eventManager = new RegistrationEventManager();
        this.eventManager.subscribe(new AcademicLogObserver());
    }

    public String processRegistration(Student student, CourseRegistrationRequest request) {
        String resultMessage;

        if (request == null || request.getTargetCourseCode() == null || request.getTargetCourseCode().trim().isEmpty()) {
            resultMessage = "Error: Target course code is required.";
            return resultMessage;
        }

        Course targetCourse = courseRepository.getCourseByCode(request.getTargetCourseCode().trim());
        if (targetCourse == null) {
            resultMessage = "Error: Course code does not exist.";
        } else {
            RegistrationValidationStrategy strategy = ValidationStrategyFactory.getStrategy(targetCourse);
            resultMessage = strategy.validate(student, targetCourse, request);

            if (resultMessage.startsWith("Success:") && student != null) {
                student.addCompletedCourse(targetCourse.getCourseCode());
            }
        }

        eventManager.notifyObservers(request, resultMessage);
        return resultMessage;
    }

    
    public String validateAndRegister(Student student, String courseCode) {
        int id = (student != null) ? student.getStudentId() : 0;
        String name = (student != null) ? student.getFullName() : "Guest";

        CourseRegistrationRequest request = new CourseRegistrationRequest.Builder(id, courseCode)
                .studentName(name)
                .completedCourses(student != null ? student.getCompletedCourseCodes() : null)
                .semester("Spring 2026")
                .build();

        return processRegistration(student, request);
    }
}