# Testing the POST /students/save Endpoint

## Endpoint Details
- **URL:** `http://localhost:8080/students/save`
- **Method:** `POST`
- **Content-Type:** `application/json`
- **Body:** JSON object with student data

## Required JSON Format
```json
{
  "nom": "LastName",
  "prenom": "FirstName",
  "dateNaissance": "YYYY-MM-DD"
}
```

---

## Method 1: Using cURL (Terminal/Command Line)

### Basic Example
```bash
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Labchiri",
    "prenom": "Ahmed",
    "dateNaissance": "2000-05-15"
  }'
```

### With Pretty Output
```bash
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Doe",
    "prenom": "John",
    "dateNaissance": "1999-12-25"
  }' | json_pp
```

### See Response Headers
```bash
curl -i -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Smith",
    "prenom": "Jane",
    "dateNaissance": "2001-03-10"
  }'
```

---

## Method 2: Using Postman

1. **Open Postman**
2. **Create New Request:**
   - Method: `POST`
   - URL: `http://localhost:8080/students/save`
3. **Set Headers:**
   - Key: `Content-Type`
   - Value: `application/json`
4. **Set Body:**
   - Select: `raw`
   - Choose: `JSON`
   - Paste:
     ```json
     {
       "nom": "Labchiri",
       "prenom": "Ahmed",
       "dateNaissance": "2000-05-15"
     }
     ```
5. **Click Send**

---

## Method 3: Using IntelliJ IDEA HTTP Client

Create a file: `test-api.http` in your project root:

```http
### Create a new student
POST http://localhost:8080/students/save
Content-Type: application/json

{
  "nom": "Labchiri",
  "prenom": "Ahmed",
  "dateNaissance": "2000-05-15"
}

### Create another student
POST http://localhost:8080/students/save
Content-Type: application/json

{
  "nom": "Doe",
  "prenom": "John",
  "dateNaissance": "1999-01-15"
}

### Get all students
GET http://localhost:8080/students/all

### Count students
GET http://localhost:8080/students/count
```

Then click the green play button next to each request.

---

## Method 4: Using a Shell Script

Create `test-post.sh`:
```bash
#!/bin/bash

echo "Creating student 1..."
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Labchiri",
    "prenom": "Ahmed",
    "dateNaissance": "2000-05-15"
  }'

echo -e "\n\nCreating student 2..."
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Doe",
    "prenom": "John",
    "dateNaissance": "1999-12-25"
  }'

echo -e "\n\nCreating student 3..."
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Smith",
    "prenom": "Jane",
    "dateNaissance": "2001-03-10"
  }'

echo -e "\n\nGetting all students..."
curl http://localhost:8080/students/all

echo -e "\n\nStudent count:"
curl http://localhost:8080/students/count
```

Run with:
```bash
chmod +x test-post.sh
./test-post.sh
```

---

## Method 5: Using JavaScript (Browser Console)

Open browser console (F12) and run:

```javascript
fetch('http://localhost:8080/students/save', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    nom: 'Labchiri',
    prenom: 'Ahmed',
    dateNaissance: '2000-05-15'
  })
})
.then(response => response.json())
.then(data => console.log('Success:', data))
.catch(error => console.error('Error:', error));
```

---

## Expected Response

### Success (HTTP 201 Created)
```json
{
  "id": 1,
  "nom": "Labchiri",
  "prenom": "Ahmed",
  "dateNaissance": "2000-05-15"
}
```

### Verify in Database
```bash
/usr/local/mysql/bin/mysql -h 127.0.0.1 -u root -p'NewStrongPassword123!' \
  -e "USE studentdb; SELECT * FROM student;"
```

---

## Complete Testing Workflow

### 1. Create a Student
```bash
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{"nom":"Labchiri","prenom":"Ahmed","dateNaissance":"2000-05-15"}'
```

### 2. Get All Students
```bash
curl http://localhost:8080/students/all
```

### 3. Count Students
```bash
curl http://localhost:8080/students/count
```

### 4. Delete a Student
```bash
curl -X DELETE http://localhost:8080/students/delete/1
```

### 5. Verify Deletion
```bash
curl http://localhost:8080/students/all
```

---

## Troubleshooting

### Error: Connection refused
- Make sure your Spring Boot app is running
- Check: http://localhost:8080/

### Error: 400 Bad Request
- Check JSON format is correct
- Date must be in `YYYY-MM-DD` format
- Content-Type header must be `application/json`

### Error: 415 Unsupported Media Type
- Add header: `-H "Content-Type: application/json"`

### Error: 500 Internal Server Error
- Check application logs in IntelliJ
- Verify MySQL is running
- Check database connection

---

## Quick Test Commands

**Test if server is running:**
```bash
curl http://localhost:8080/
```

**Create and verify:**
```bash
# Create
curl -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{"nom":"Test","prenom":"User","dateNaissance":"2000-01-01"}'

# Verify
curl http://localhost:8080/students/all
```

**Multiple students:**
```bash
for i in {1..5}; do
  curl -X POST http://localhost:8080/students/save \
    -H "Content-Type: application/json" \
    -d "{\"nom\":\"Student$i\",\"prenom\":\"Test\",\"dateNaissance\":\"200$i-01-01\"}"
  echo ""
done

# Check count
curl http://localhost:8080/students/count
```

---

## Summary

✅ **Easiest:** Use cURL in terminal  
✅ **Best for Development:** IntelliJ HTTP Client  
✅ **Most Features:** Postman  
✅ **Automated Testing:** Shell script  
✅ **Frontend Testing:** JavaScript fetch  

Choose the method that works best for you!

