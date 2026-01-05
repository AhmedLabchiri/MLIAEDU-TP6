package com.example.student_management.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HomeController {

    @GetMapping("/")
    public String home() {
        return "<h1>Student Management System</h1>" +
               "<p>REST API is running successfully!</p>" +
               "<h3>Available Endpoints:</h3>" +
               "<ul>" +
               "<li><b>GET</b> <a href='/students'>/students</a> - API info</li>" +
               "<li><b>GET</b> <a href='/students/all'>/students/all</a> - Get all students</li>" +
               "<li><b>GET</b> <a href='/students/count'>/students/count</a> - Count students</li>" +
               "<li><b>GET</b> <a href='/students/byYear'>/students/byYear</a> - Students by year</li>" +
               "<li><b>POST</b> /students/save - Create student (requires JSON body)</li>" +
               "<li><b>DELETE</b> /students/delete/{id} - Delete student by ID</li>" +
               "</ul>" +
               "<h3>Test with cURL:</h3>" +
               "<pre>curl -X POST http://localhost:8080/students/save \\\n" +
               "  -H \"Content-Type: application/json\" \\\n" +
               "  -d '{\"nom\":\"Doe\",\"prenom\":\"John\",\"dateNaissance\":\"2000-01-15\"}'</pre>";
    }
}

