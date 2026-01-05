#!/bin/bash

echo "==================================="
echo "Student Management System - Test"
echo "==================================="
echo ""

echo "Starting the application..."
cd "$(dirname "$0")"
./mvnw spring-boot:run > /tmp/student-mgmt-test.log 2>&1 &
APP_PID=$!

echo "Waiting for application to start..."
sleep 15

# Check if application is running
if curl -s http://localhost:8080/students/all > /dev/null 2>&1; then
    echo "✓ Application started successfully!"
    echo ""

    echo "Testing API endpoints:"
    echo ""

    # Test 1: Get all students (should be empty initially)
    echo "1. GET /students/all"
    curl -s http://localhost:8080/students/all
    echo ""
    echo ""

    # Test 2: Create a student
    echo "2. POST /students/save - Creating student"
    curl -s -X POST http://localhost:8080/students/save \
      -H "Content-Type: application/json" \
      -d '{"nom":"Labchiri","prenom":"Ahmed","dateNaissance":"2000-05-15"}'
    echo ""
    echo ""

    # Test 3: Get all students (should show the created student)
    echo "3. GET /students/all - After creation"
    curl -s http://localhost:8080/students/all
    echo ""
    echo ""

    # Test 4: Count students
    echo "4. GET /students/count"
    curl -s http://localhost:8080/students/count
    echo ""
    echo ""

    echo "✓ All tests completed!"
    echo ""
    echo "H2 Console: http://localhost:8080/h2-console"
    echo "  JDBC URL: jdbc:h2:mem:studentdb"
    echo "  Username: sa"
    echo "  Password: (empty)"
    echo ""
else
    echo "✗ Application failed to start"
    echo ""
    echo "Last 30 lines of log:"
    tail -30 /tmp/student-mgmt-test.log
fi

echo ""
echo "Stopping the application..."
kill $APP_PID 2>/dev/null
wait $APP_PID 2>/dev/null

echo "Done!"

