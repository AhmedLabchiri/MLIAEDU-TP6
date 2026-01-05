#!/bin/bash

echo "=========================================="
echo "Testing Student Management API"
echo "=========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if server is running
echo -e "${BLUE}Checking if server is running...${NC}"
if curl -s http://localhost:8080/ > /dev/null; then
    echo -e "${GREEN}✓ Server is running${NC}"
else
    echo "✗ Server is not running. Please start your Spring Boot application first."
    exit 1
fi
echo ""

# Test 1: Create Student 1
echo -e "${BLUE}Test 1: Creating student - Ahmed Labchiri${NC}"
curl -s -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Labchiri",
    "prenom": "Ahmed",
    "dateNaissance": "2000-05-15"
  }' | python3 -m json.tool 2>/dev/null || curl -s -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{"nom":"Labchiri","prenom":"Ahmed","dateNaissance":"2000-05-15"}'
echo ""
echo ""

# Test 2: Create Student 2
echo -e "${BLUE}Test 2: Creating student - John Doe${NC}"
curl -s -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Doe",
    "prenom": "John",
    "dateNaissance": "1999-12-25"
  }' | python3 -m json.tool 2>/dev/null || curl -s -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{"nom":"Doe","prenom":"John","dateNaissance":"1999-12-25"}'
echo ""
echo ""

# Test 3: Create Student 3
echo -e "${BLUE}Test 3: Creating student - Jane Smith${NC}"
curl -s -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Smith",
    "prenom": "Jane",
    "dateNaissance": "2001-03-10"
  }' | python3 -m json.tool 2>/dev/null || curl -s -X POST http://localhost:8080/students/save \
  -H "Content-Type: application/json" \
  -d '{"nom":"Smith","prenom":"Jane","dateNaissance":"2001-03-10"}'
echo ""
echo ""

# Test 4: Get all students
echo -e "${BLUE}Test 4: Getting all students${NC}"
curl -s http://localhost:8080/students/all | python3 -m json.tool 2>/dev/null || curl -s http://localhost:8080/students/all
echo ""
echo ""

# Test 5: Count students
echo -e "${BLUE}Test 5: Counting students${NC}"
echo -n "Total students: "
curl -s http://localhost:8080/students/count
echo ""
echo ""

# Test 6: Get students by year
echo -e "${BLUE}Test 6: Students grouped by birth year${NC}"
curl -s http://localhost:8080/students/byYear | python3 -m json.tool 2>/dev/null || curl -s http://localhost:8080/students/byYear
echo ""
echo ""

# Summary
echo "=========================================="
echo -e "${GREEN}All tests completed!${NC}"
echo "=========================================="
echo ""
echo "To verify data in MySQL:"
echo "/usr/local/mysql/bin/mysql -h 127.0.0.1 -u root -p'NewStrongPassword123!' -e \"USE studentdb; SELECT * FROM student;\""

