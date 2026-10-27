package com.atlas.sis.repository;

import com.atlas.sis.model.Student;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class StudentRepository {
    private static final Map<String, Student> studentDatabase = new HashMap<>();

    static {
        Student s1 = new Student("240504505", "Phoo Thet Chal", "phoo@atlas.edu.tr");
        s1.addCompletedCourse("CS101");
        studentDatabase.put(s1.getStudentId(), s1);

        Student s2 = new Student("240504506", "Seher", "seher@atlas.edu.tr");
        studentDatabase.put(s2.getStudentId(), s2);
        
        Student s3 = new Student("240504507", "Berra", "berra@atlas.edu.tr");
        s3.addCompletedCourse("CS101");
        s3.addCompletedCourse("CS102");
        studentDatabase.put(s3.getStudentId(), s3);

        for (int i = 1; i <= 1000; i++) {
            String id = String.format("2405%04d", i + 100);
            String name = "Student " + i;
            String email = "student" + i + "@atlas.edu.tr";
            Student student = new Student(id, name, email);
            if (i % 2 == 0) {
                student.addCompletedCourse("CS101");
            }
            studentDatabase.put(student.getStudentId(), student);
        }
    }

    public List<Student> getAllStudents() {
        return new ArrayList<>(studentDatabase.values());
    }

    public Student getStudentById(String studentId) {
        if (studentId == null) {
            return null;
        }
        return studentDatabase.get(studentId);
    }

    public void saveStudent(Student student) {
        if (student != null && student.getStudentId() != null) {
            studentDatabase.put(student.getStudentId(), student);
        }
    }
}