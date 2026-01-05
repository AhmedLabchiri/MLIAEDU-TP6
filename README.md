# Student Management System

A Spring Boot REST API for managing student records.

## Features

- Create, Read, Update, and Delete student records
- Count total students
- Group students by birth year
- H2 in-memory database (default) or MySQL support

## Technologies Used

- Java 17
- Spring Boot 4.0.1
- Spring Data JPA
- H2 Database (in-memory)
- MySQL Connector (optional)
- Maven

## Quick Start

### Prerequisites

- Java 17 or higher
- Maven (included via Maven Wrapper)

### Running the Application

1. **Build the project:**
   ```bash
   ./mvnw clean install
   ```

2. **Run the application:**
   ```bash
   ./mvnw spring-boot:run
   ```
   
   Or run the JAR:
   ```bash
   java -jar target/student-management-0.0.1-SNAPSHOT.jar
   ```

3. **Access the application:**
   - API Base URL: `http://localhost:8080`
   - H2 Console: `http://localhost:8080/h2-console`
     - JDBC URL: `jdbc:h2:mem:studentdb`
     - Username: `sa`
     - Password: (leave empty)

## API Endpoints

### Create a Student
```bash
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Doe",
    "prenom": "John",
    "dateNaissance": "2000-01-15"
  }'
```

### Get All Students
```bash
curl http://localhost:8080/students/all
```

### Delete a Student
```bash
curl -X DELETE http://localhost:8080/students/delete/1
```

### Count Students
```bash
curl http://localhost:8080/students/count
```

### Get Students Grouped by Birth Year
```bash
curl http://localhost:8080/students/byYear
```

## Database Configuration

### H2 Database (Default)

The application uses H2 in-memory database by default - no additional setup required. Data is stored in memory and will be lost when the application stops.

### MySQL Database (Optional)

To use MySQL instead:

1. Install and start MySQL
2. Create the database:
   ```sql
   CREATE DATABASE studentdb;
   ```
3. Update `src/main/resources/application.properties`:
   - Comment out the H2 configuration
   - Uncomment the MySQL configuration
   - Update the username and password if needed

## Student Entity

```json
{
  "id": 1,
  "nom": "Last Name",
  "prenom": "First Name",
  "dateNaissance": "2000-01-15"
}
```

## Troubleshooting

### Database Connection Issues

If you see "Unable to determine Dialect" or connection errors:
- Make sure the database configuration in `application.properties` is correct
- For MySQL: Ensure MySQL is running and accessible on localhost:3306
- For H2: No configuration needed, it works out of the box

### Port Already in Use

If port 8080 is already in use, change it in `application.properties`:
```properties
server.port=8081
```

## Development

### Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── com/example/student_management/
│   │       ├── StudentManagementApplication.java
│   │       ├── controller/
│   │       │   └── StudentController.java
│   │       ├── entity/
│   │       │   └── Student.java
│   │       ├── repository/
│   │       │   └── StudentRepository.java
│   │       └── service/
│   │           └── StudentService.java
│   └── resources/
│       └── application.properties
└── test/
    └── java/
        └── com/example/student_management/
            └── StudentManagementApplicationTests.java
```

## License

This project is for educational purposes.

