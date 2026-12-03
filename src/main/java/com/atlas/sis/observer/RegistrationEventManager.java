package com.atlas.sis.observer;

import com.atlas.sis.model.CourseRegistrationRequest;
import java.util.ArrayList;
import java.util.List;

public class RegistrationEventManager {
    private final List<RegistrationObserver> observers = new ArrayList<>();

    public void subscribe(RegistrationObserver observer) {
        if (observer != null && !observers.contains(observer)) {
            observers.add(observer);
        }
    }

    public void unsubscribe(RegistrationObserver observer) {
        observers.remove(observer);
    }

    public void notifyObservers(CourseRegistrationRequest request, String resultMessage) {
        for (RegistrationObserver observer : observers) {
            observer.onRegistrationProcessed(request, resultMessage);
        }
    }
}