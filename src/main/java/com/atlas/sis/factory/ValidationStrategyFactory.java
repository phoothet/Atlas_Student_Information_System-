package com.atlas.sis.factory;

import com.atlas.sis.model.Course;
import com.atlas.sis.strategy.OpenEnrollmentStrategy;
import com.atlas.sis.strategy.PrerequisiteValidationStrategy;
import com.atlas.sis.strategy.RegistrationValidationStrategy;

public class ValidationStrategyFactory {

    public static RegistrationValidationStrategy getStrategy(Course course) {
        if (course == null) {
            return new PrerequisiteValidationStrategy();
        }

        String prereq = course.getPrerequisiteCode();
        if (prereq == null || prereq.trim().isEmpty() || prereq.equalsIgnoreCase("None")) {
            return new OpenEnrollmentStrategy();
        }

        return new PrerequisiteValidationStrategy();
    }
}