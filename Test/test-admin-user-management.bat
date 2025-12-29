@echo off
echo ========================================
echo TESTING ADMIN USER MANAGEMENT SYSTEM
echo ========================================

set BASE_URL=http://localhost:8080
set ADMIN_TOKEN=

echo.
echo 1. Login as Admin to get token...
curl -X POST "%BASE_URL%/api/auth/login" ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"admin@collabsphere.com\",\"password\":\"admin123\"}" ^
  -o login_response.json

echo.
echo 2. Testing Get All Users...
curl -X GET "%BASE_URL%/api/admin/users?page=0&size=10" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json"

echo.
echo 3. Testing Create User...
curl -X POST "%BASE_URL%/api/admin/users" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"testuser@example.com\",\"password\":\"password123\",\"fullName\":\"Test User\",\"role\":\"STUDENT\"}"

echo.
echo 4. Testing Search Users...
curl -X GET "%BASE_URL%/api/admin/users/search?q=test" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json"

echo.
echo 5. Testing User Statistics...
curl -X GET "%BASE_URL%/api/admin/users/statistics" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json"

echo.
echo 6. Testing Get Users by Role...
curl -X GET "%BASE_URL%/api/admin/users/role/STUDENT" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json"

echo.
echo 7. Testing Update User...
curl -X PUT "%BASE_URL%/api/admin/users/1" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json" ^
  -d "{\"fullName\":\"Updated Test User\",\"phoneNumber\":\"0123456789\"}"

echo.
echo 8. Testing Toggle User Status...
curl -X PUT "%BASE_URL%/api/admin/users/1/toggle-status" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json"

echo.
echo 9. Testing Change User Role...
curl -X PUT "%BASE_URL%/api/admin/users/1/role" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json" ^
  -d "{\"role\":\"LECTURER\"}"

echo.
echo 10. Testing Bulk Update Status...
curl -X PUT "%BASE_URL%/api/admin/users/bulk/status" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json" ^
  -d "{\"userIds\":[2,3,4],\"active\":false}"

echo.
echo 11. Testing Get All Roles...
curl -X GET "%BASE_URL%/api/admin/users/roles" ^
  -H "Authorization: Bearer %ADMIN_TOKEN%" ^
  -H "Content-Type: application/json"

echo.
echo ========================================
echo ADMIN USER MANAGEMENT TESTS COMPLETED
echo ========================================
pause