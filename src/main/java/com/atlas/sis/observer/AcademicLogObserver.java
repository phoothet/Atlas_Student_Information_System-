package com.atlas.sis.observer;

import com.atlas.sis.model.CourseRegistrationRequest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class AcademicLogObserver implements RegistrationObserver {
    private static final List<String> auditLogs = new ArrayList<>();

    @Override
    public void onRegistrationProcessed(CourseRegistrationRequest request, String resultMessage) {
        String logEntry = "[ID: " + request.getStudentId() + " | Course: " + request.getTargetCourseCode() + "] -> " + resultMessage;
        auditLogs.add(logEntry);
        System.out.println("Atlas SIS Observer Log: " + logEntry);
    }

    public static List<String> getAuditLogs() {
        return Collections.unmodifiableList(auditLogs);
    }
}