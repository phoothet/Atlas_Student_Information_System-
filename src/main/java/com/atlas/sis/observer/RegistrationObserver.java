package com.atlas.sis.observer;

import com.atlas.sis.model.CourseRegistrationRequest;

public interface RegistrationObserver {
    void onRegistrationProcessed(CourseRegistrationRequest request, String resultMessage);
}
