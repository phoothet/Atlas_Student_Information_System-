package com.atlas.sis.repository;

import com.atlas.sis.model.Course;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class CourseRepository {
    private static final Map<String, Course> courseDatabase = new HashMap<>();

    static {
        courseDatabase.put("CS101", new Course("CS101", "Introduction to Programming", 5, "None"));
        courseDatabase.put("CS102", new Course("CS102", "Object-Oriented Programming", 5, "CS101"));
        courseDatabase.put("CS201", new Course("CS201", "Data Structures and Algorithms", 6, "CS102"));
        courseDatabase.put("CS202", new Course("CS202", "Database Management Systems", 6, "CS101"));
        courseDatabase.put("SE301", new Course("SE301", "Software Engineering Principles", 6, "CS201"));
    }

    public List<Course> getAllCourses() {
        return new ArrayList<>(courseDatabase.values());
    }

    public Course getCourseByCode(String courseCode) {
        if (courseCode == null) {
            return null;
        }
        return courseDatabase.get(courseCode.toUpperCase());
    }
}