# COLLABSPHERE API DOCUMENTATION FOR FRONTEND
## Tài liệu API đầy đủ cho Frontend Developer - CẬP NHẬT CHUẨN HÓA

### Base URL
```
http://localhost:8080
```

### Authentication
Sử dụng JWT Bearer Token trong header:
```
Authorization: Bearer <token>
```

---

## 📋 **MỤC LỤC**

1. [Authentication APIs](#1-authentication-apis)
2. [Admin User Management APIs](#2-admin-user-management-apis)
3. [Admin/Lecturer Classroom APIs](#3-adminlecturer-classroom-apis)
4. [Project Management APIs](#4-project-management-apis)
5. [Team Management APIs](#5-team-management-apis)
6. [Task Management APIs](#6-task-management-apis)
7. [Real-time Communication APIs](#7-real-time-communication-apis)
8. [File Management APIs](#8-file-management-apis)
9. [Staff Import APIs](#9-staff-import-apis)
10. [Grading & Rubric APIs](#10-grading--rubric-apis)
11. [Health Check APIs](#11-health-check-apis)

---

## ⚠️ **THAY ĐỔI QUAN TRỌNG**

**Cập nhật ngày:** 2024-11-20  
**Phiên bản:** 1.0.0-STANDARDIZED

### Các thay đổi chính:
1. **Chuẩn hóa endpoint paths** - Tất cả API paths đã được kiểm tra và cập nhật theo implementation thực tế
2. **Sửa lỗi Chat API endpoints** - Đã sửa đường dẫn từ `/api/teams/{teamId}/messages` thành `/api/chat/api/teams/{teamId}/messages`
3. **Cập nhật Task API** - Thêm endpoint `/api/tasks/my/dto` cho debugging
4. **Chuẩn hóa response format** - Tất cả response đều sử dụng `ApiResponse<T>` wrapper
5. **Thêm debugging endpoints** - Các endpoint có thêm error handling và logging

---

## 1. AUTHENTICATION APIs

### 1.1 Đăng nhập
**Endpoint:** `POST /api/auth/login`  
**Chức năng:** Xác thực người dùng và trả về JWT token  
**Role:** Public

**Request:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response Success:**
```json
{
  "status": "success",
  "message": "Login successful",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "type": "Bearer",
    "userId": 1,
    "email": "user@example.com",
    "fullName": "Nguyễn Văn A",
    "role": "STUDENT"
  }
}
```

**Response Error:**
```json
{
  "status": "error",
  "message": "Invalid email or password",
  "data": null
}
```

### 1.2 Đăng ký
**Endpoint:** `POST /api/auth/register`  
**Chức năng:** Tạo tài khoản mới (mặc định role STUDENT)  
**Role:** Public

**Request:**
```json
{
  "email": "newuser@example.com",
  "password": "password123",
  "fullName": "Nguyễn Văn B",
  "role": "STUDENT"
}
```

**Response Success:**
```json
{
  "status": "success",
  "message": "Registration successful",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "type": "Bearer",
    "userId": 2,
    "email": "newuser@example.com",
    "fullName": "Nguyễn Văn B",
    "role": "STUDENT"
  }
}
```

### 1.3 Lấy thông tin người dùng hiện tại
**Endpoint:** `GET /api/auth/me`  
**Chức năng:** Lấy thông tin profile của user đang đăng nhập  
**Role:** Authenticated

**Response:**
```json
{
  "status": "success",
  "message": "User profile retrieved",
  "data": {
    "id": 1,
    "email": "user@example.com",
    "fullName": "Nguyễn Văn A",
    "role": "STUDENT",
    "active": true,
    "createdAt": "2024-01-15T10:30:00",
    "lastLoginAt": "2024-11-20T09:15:00",
    "phoneNumber": "0123456789",
    "avatarUrl": "https://example.com/avatar.jpg"
  }
}
```

---

## 2. ADMIN USER MANAGEMENT APIs

### 2.1 Lấy danh sách người dùng
**Endpoint:** `GET /api/admin/users`  
**Chức năng:** Lấy danh sách user với filtering, pagination và sorting  
**Role:** ADMIN

**Query Parameters:**
- `keyword` (optional): Tìm kiếm theo email hoặc tên
- `role` (optional): Lọc theo vai trò (ADMIN, LECTURER, STUDENT, STAFF, HEAD_DEPARTMENT)
- `active` (optional): Lọc theo trạng thái (true/false)
- `page` (optional, default=0): Số trang
- `size` (optional, default=20): Số lượng mỗi trang
- `sortBy` (optional, default=id): Sắp xếp theo trường
- `sortDirection` (optional, default=asc): Hướng sắp xếp (asc/desc)

**Example:**
```
GET /api/admin/users?keyword=john&role=STUDENT&active=true&page=0&size=10&sortBy=fullName&sortDirection=asc
```

**Response:**
```json
{
  "status": "success",
  "message": "Users retrieved successfully",
  "data": {
    "content": [
      {
        "id": 1,
        "email": "john.doe@example.com",
        "fullName": "John Doe",
        "role": "STUDENT",
        "active": true,
        "createdAt": "2024-01-15T10:30:00",
        "lastLoginAt": "2024-11-20T09:15:00",
        "phoneNumber": "0123456789",
        "avatarUrl": null
      }
    ],
    "totalElements": 100,
    "totalPages": 10,
    "size": 10,
    "number": 0
  }
}
```

### 2.2 Lấy thông tin người dùng theo ID
**Endpoint:** `GET /api/admin/users/{id}`  
**Chức năng:** Lấy thông tin chi tiết của một user  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "User retrieved successfully",
  "data": {
    "id": 1,
    "email": "john.doe@example.com",
    "fullName": "John Doe",
    "role": "STUDENT",
    "active": true,
    "createdAt": "2024-01-15T10:30:00",
    "updatedAt": "2024-11-20T09:15:00",
    "lastLoginAt": "2024-11-20T09:15:00",
    "phoneNumber": "0123456789",
    "avatarUrl": null
  }
}
```

### 2.3 Tạo người dùng mới
**Endpoint:** `POST /api/admin/users`  
**Chức năng:** Tạo tài khoản người dùng mới  
**Role:** ADMIN

**Request:**
```json
{
  "email": "newuser@example.com",
  "password": "password123",
  "fullName": "Nguyễn Văn C",
  "role": "STUDENT"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "User created successfully",
  "data": {
    "id": 10,
    "email": "newuser@example.com",
    "fullName": "Nguyễn Văn C",
    "role": "STUDENT",
    "active": true,
    "createdAt": "2024-11-20T10:30:00",
    "updatedAt": "2024-11-20T10:30:00"
  }
}
```

### 2.4 Cập nhật thông tin người dùng
**Endpoint:** `PUT /api/admin/users/{id}`  
**Chức năng:** Cập nhật thông tin user (có thể cập nhật từng field riêng lẻ)  
**Role:** ADMIN

**Request:**
```json
{
  "email": "updated@example.com",
  "fullName": "Tên Đã Cập Nhật",
  "role": "LECTURER",
  "active": true,
  "newPassword": "newpassword123",
  "phoneNumber": "0987654321",
  "avatarUrl": "https://example.com/new-avatar.jpg"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "User updated successfully",
  "data": {
    "id": 1,
    "email": "updated@example.com",
    "fullName": "Tên Đã Cập Nhật",
    "role": "LECTURER",
    "active": true,
    "updatedAt": "2024-11-20T11:00:00",
    "phoneNumber": "0987654321",
    "avatarUrl": "https://example.com/new-avatar.jpg"
  }
}
```

### 2.5 Xóa người dùng (Soft Delete)
**Endpoint:** `DELETE /api/admin/users/{id}`  
**Chức năng:** Vô hiệu hóa tài khoản user (set active = false)  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "User deleted successfully",
  "data": "User has been deactivated"
}
```

### 2.6 Xóa vĩnh viễn người dùng
**Endpoint:** `DELETE /api/admin/users/{id}/permanent`  
**Chức năng:** Xóa hoàn toàn user khỏi database  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "User permanently deleted",
  "data": "User has been permanently removed"
}
```

### 2.7 Thay đổi vai trò người dùng
**Endpoint:** `PUT /api/admin/users/{id}/role`  
**Chức năng:** Thay đổi role của user  
**Role:** ADMIN

**Request:**
```json
{
  "role": "LECTURER"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "User role changed successfully",
  "data": {
    "id": 1,
    "email": "user@example.com",
    "fullName": "Nguyễn Văn A",
    "role": "LECTURER",
    "updatedAt": "2024-11-20T11:30:00"
  }
}
```

### 2.8 Thay đổi mật khẩu người dùng
**Endpoint:** `PUT /api/admin/users/{id}/password`  
**Chức năng:** Admin reset password cho user  
**Role:** ADMIN

**Request:**
```json
{
  "newPassword": "newpassword123"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "User password changed successfully",
  "data": {
    "id": 1,
    "email": "user@example.com",
    "fullName": "Nguyễn Văn A",
    "updatedAt": "2024-11-20T11:45:00"
  }
}
```

### 2.9 Bật/tắt trạng thái người dùng
**Endpoint:** `PUT /api/admin/users/{id}/toggle-status`  
**Chức năng:** Chuyển đổi trạng thái active/inactive của user  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "User status toggled successfully",
  "data": {
    "id": 1,
    "email": "user@example.com",
    "fullName": "Nguyễn Văn A",
    "active": false,
    "updatedAt": "2024-11-20T12:00:00"
  }
}
```

### 2.10 Tìm kiếm người dùng
**Endpoint:** `GET /api/admin/users/search?q=keyword`  
**Chức năng:** Tìm kiếm user theo email hoặc tên  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "Users found",
  "data": [
    {
      "id": 1,
      "email": "john@example.com",
      "fullName": "John Doe",
      "role": "STUDENT",
      "active": true
    }
  ]
}
```

### 2.11 Lấy người dùng theo vai trò
**Endpoint:** `GET /api/admin/users/role/{role}?page=0&size=20`  
**Chức năng:** Lấy danh sách user theo role cụ thể  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "Users retrieved by role",
  "data": [
    {
      "id": 1,
      "email": "student1@example.com",
      "fullName": "Sinh viên 1",
      "role": "STUDENT",
      "active": true
    }
  ]
}
```

### 2.12 Lấy người dùng đang hoạt động theo vai trò
**Endpoint:** `GET /api/admin/users/role/{role}/active`  
**Chức năng:** Lấy danh sách user active theo role  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "Active users retrieved by role",
  "data": [
    {
      "id": 1,
      "email": "lecturer1@example.com",
      "fullName": "Giảng viên 1",
      "role": "LECTURER",
      "active": true
    }
  ]
}
```

### 2.13 Thống kê người dùng
**Endpoint:** `GET /api/admin/users/statistics`  
**Chức năng:** Lấy thống kê số lượng user theo role và status  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "User statistics retrieved",
  "data": {
    "byRole": {
      "ADMIN": 2,
      "LECTURER": 15,
      "STUDENT": 150,
      "STAFF": 5,
      "HEAD_DEPARTMENT": 3
    },
    "byStatus": {
      "active": 170,
      "inactive": 5
    },
    "total": 175
  }
}
```

### 2.14 Cập nhật hàng loạt trạng thái người dùng
**Endpoint:** `PUT /api/admin/users/bulk/status`  
**Chức năng:** Cập nhật trạng thái cho nhiều user cùng lúc  
**Role:** ADMIN

**Request:**
```json
{
  "userIds": [1, 2, 3, 4, 5],
  "active": false
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Bulk update completed",
  "data": {
    "success": 4,
    "failed": 1,
    "total": 5
  }
}
```

### 2.15 Lấy danh sách vai trò
**Endpoint:** `GET /api/admin/users/roles`  
**Chức năng:** Lấy danh sách tất cả các role có trong hệ thống  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "User roles retrieved",
  "data": ["ADMIN", "LECTURER", "STUDENT", "STAFF", "HEAD_DEPARTMENT"]
}
```

---

## 3. ADMIN/LECTURER CLASSROOM APIs

### 3.1 Tạo lớp học
**Endpoint:** `POST /admin/classes`  
**Chức năng:** Tạo lớp học mới  
**Role:** ADMIN, LECTURER

**Request:**
```json
{
  "name": "Lập trình Web",
  "code": "IT4409"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Classroom created successfully",
  "data": {
    "id": 1,
    "name": "Lập trình Web",
    "code": "IT4409",
    "lecturer": {
      "id": 1,
      "email": "lecturer@example.com",
      "fullName": "GS. Nguyễn Văn C",
      "role": "LECTURER"
    }
  }
}
```

### 3.2 Lấy danh sách lớp học của mình
**Endpoint:** `GET /admin/classes`  
**Chức năng:** Lấy danh sách lớp học mà user đang phụ trách  
**Role:** ADMIN, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Classes retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Lập trình Web",
      "code": "IT4409",
      "lecturer": {
        "id": 1,
        "fullName": "GS. Nguyễn Văn C"
      }
    }
  ]
}
```

### 3.3 Lấy thông tin lớp học theo ID
**Endpoint:** `GET /admin/classes/{id}`  
**Chức năng:** Lấy thông tin chi tiết của lớp học  
**Role:** ADMIN, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Classroom retrieved successfully",
  "data": {
    "id": 1,
    "name": "Lập trình Web",
    "code": "IT4409",
    "lecturer": {
      "id": 1,
      "fullName": "GS. Nguyễn Văn C"
    },
    "students": [
      {
        "id": 2,
        "email": "student1@example.com",
        "fullName": "Sinh viên 1"
      }
    ]
  }
}
```

### 3.4 Thêm sinh viên vào lớp
**Endpoint:** `POST /admin/classes/{id}/students`  
**Chức năng:** Thêm sinh viên vào lớp học  
**Role:** ADMIN, LECTURER

**Request:**
```json
{
  "email": "student@example.com"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Student added to classroom successfully",
  "data": {
    "id": 1,
    "name": "Lập trình Web",
    "code": "IT4409"
  }
}
```

### 3.5 Xóa sinh viên khỏi lớp
**Endpoint:** `DELETE /admin/classes/{id}/students?email=student@example.com`  
**Chức năng:** Xóa sinh viên khỏi lớp học  
**Role:** ADMIN, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Student removed from classroom successfully",
  "data": {
    "id": 1,
    "name": "Lập trình Web",
    "code": "IT4409"
  }
}
```

### 3.6 Lấy lớp học theo mã lớp
**Endpoint:** `GET /admin/classes/code/{code}`  
**Chức năng:** Tìm lớp học bằng mã lớp  
**Role:** ADMIN, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Classroom retrieved successfully",
  "data": {
    "id": 1,
    "name": "Lập trình Web",
    "code": "IT4409",
    "lecturer": {
      "id": 1,
      "fullName": "GS. Nguyễn Văn C"
    }
  }
}
```

### 3.7 Lấy tất cả lớp học (ADMIN only)
**Endpoint:** `GET /admin/classes/all`  
**Chức năng:** Lấy danh sách tất cả lớp học trong hệ thống  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "All classrooms retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Lập trình Web",
      "code": "IT4409",
      "lecturer": {
        "id": 1,
        "fullName": "GS. Nguyễn Văn C",
        "email": "lecturer@example.com"
      }
    },
    {
      "id": 2,
      "name": "Cơ sở dữ liệu",
      "code": "IT3090",
      "lecturer": {
        "id": 2,
        "fullName": "TS. Trần Văn D",
        "email": "lecturer2@example.com"
      }
    }
  ]
}
```

### 3.8 Lấy tất cả lớp học với thông tin chi tiết (ADMIN only)
**Endpoint:** `GET /admin/classes/all/details`  
**Chức năng:** Lấy danh sách tất cả lớp học với thông tin lecturer và students  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "All classrooms with details retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Lập trình Web",
      "code": "IT4409",
      "lecturer": {
        "id": 1,
        "fullName": "GS. Nguyễn Văn C",
        "email": "lecturer@example.com"
      },
      "students": [
        {
          "id": 2,
          "fullName": "Sinh viên 1",
          "email": "student1@example.com"
        }
      ]
    }
  ]
}
```

### 3.9 Lấy tất cả lớp học (DTO format - Debugging)
**Endpoint:** `GET /admin/classes/all/dto`  
**Chức năng:** Lấy danh sách tất cả lớp học dưới dạng DTO (cho debugging)  
**Role:** ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "All classrooms retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Lập trình Web",
      "code": "IT4409",
      "lecturerId": 1,
      "lecturerName": "GS. Nguyễn Văn C",
      "lecturerEmail": "lecturer@example.com",
      "students": [
        {
          "id": 2,
          "fullName": "Sinh viên 1",
          "email": "student1@example.com"
        }
      ]
    }
  ]
}
```

---

## 4. PROJECT MANAGEMENT APIs

### 4.1 Tạo dự án
**Endpoint:** `POST /api/projects`  
**Chức năng:** Tạo dự án mới (trạng thái DRAFT)  
**Role:** ADMIN, LECTURER

**Request:**
```json
{
  "title": "Website Thương mại điện tử",
  "description": "Xây dựng website bán hàng online",
  "deadline": "2024-12-31T23:59:59",
  "classroomId": 1
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Project created successfully",
  "data": {
    "id": 1,
    "title": "Website Thương mại điện tử",
    "description": "Xây dựng website bán hàng online",
    "deadline": "2024-12-31T23:59:59",
    "status": "DRAFT",
    "classRoom": {
      "id": 1,
      "name": "Lập trình Web"
    }
  }
}
```
### 4.2 Lấy danh sách dự án theo lớp học
**Endpoint:** `GET /api/projects/classroom/{classroomId}`  
**Chức năng:** Lấy tất cả dự án của một lớp học  
**Role:** ADMIN, LECTURER, STUDENT

**Response:**
```json
{
  "status": "success",
  "message": "Projects retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Website Thương mại điện tử",
      "description": "Xây dựng website bán hàng online",
      "deadline": "2024-12-31T23:59:59",
      "status": "APPROVED"
    }
  ]
}
```

### 4.3 Lấy dự án của giảng viên
**Endpoint:** `GET /api/projects/my`  
**Chức năng:** Lấy danh sách dự án mà giảng viên đã tạo  
**Role:** LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "My projects retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Website Thương mại điện tử",
      "status": "PENDING",
      "classRoom": {
        "name": "Lập trình Web"
      }
    }
  ]
}
```

### 4.4 Lấy thông tin dự án theo ID
**Endpoint:** `GET /api/projects/{id}`  
**Chức năng:** Lấy thông tin chi tiết của dự án  
**Role:** ADMIN, LECTURER, STUDENT

**Response:**
```json
{
  "status": "success",
  "message": "Project retrieved successfully",
  "data": {
    "id": 1,
    "title": "Website Thương mại điện tử",
    "description": "Xây dựng website bán hàng online",
    "deadline": "2024-12-31T23:59:59",
    "status": "APPROVED",
    "classRoom": {
      "id": 1,
      "name": "Lập trình Web",
      "code": "IT4409"
    },
    "milestones": [
      {
        "id": 1,
        "title": "Phase 1: UI Design",
        "dueDate": "2024-11-30T23:59:59"
      }
    ]
  }
}
```

### 4.5 Tạo milestone cho dự án
**Endpoint:** `POST /api/projects/{id}/milestones`  
**Chức năng:** Thêm cột mốc cho dự án  
**Role:** ADMIN, LECTURER

**Request:**
```json
{
  "title": "Milestone 1: Thiết kế UI/UX",
  "description": "Hoàn thành thiết kế giao diện người dùng",
  "dueDate": "2024-11-30T23:59:59"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Milestone created successfully",
  "data": {
    "id": 1,
    "title": "Milestone 1: Thiết kế UI/UX",
    "description": "Hoàn thành thiết kế giao diện người dùng",
    "dueDate": "2024-11-30T23:59:59",
    "project": {
      "id": 1,
      "title": "Website Thương mại điện tử"
    }
  }
}
```

### 4.6 Lấy milestones của dự án
**Endpoint:** `GET /api/projects/{id}/milestones`  
**Chức năng:** Lấy danh sách milestone của dự án  
**Role:** ADMIN, LECTURER, STUDENT

**Response:**
```json
{
  "status": "success",
  "message": "Milestones retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Phase 1: UI Design",
      "description": "Thiết kế giao diện",
      "dueDate": "2024-11-30T23:59:59"
    },
    {
      "id": 2,
      "title": "Phase 2: Backend Development",
      "description": "Phát triển backend",
      "dueDate": "2024-12-15T23:59:59"
    }
  ]
}
```

### 4.7 Gửi dự án để duyệt
**Endpoint:** `PUT /api/projects/{id}/submit`  
**Chức năng:** Chuyển dự án từ DRAFT sang PENDING để chờ duyệt  
**Role:** LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Project submitted for approval",
  "data": {
    "id": 1,
    "title": "Website Thương mại điện tử",
    "status": "PENDING"
  }
}
```

### 4.8 Phê duyệt dự án
**Endpoint:** `PUT /api/projects/{id}/approve`  
**Chức năng:** Duyệt dự án (chuyển sang APPROVED)  
**Role:** HEAD_DEPARTMENT, ADMIN

**Request Parameters:**
- `comment` (optional): "Dự án được phê duyệt"

**Response:**
```json
{
  "status": "success",
  "message": "Project approved successfully",
  "data": {
    "id": 1,
    "title": "Website Thương mại điện tử",
    "status": "APPROVED"
  }
}
```

### 4.9 Từ chối dự án
**Endpoint:** `PUT /api/projects/{id}/reject`  
**Chức năng:** Từ chối dự án (chuyển sang REJECTED)  
**Role:** HEAD_DEPARTMENT, ADMIN

**Request:**
```json
{
  "reason": "Đề tài chưa rõ ràng, cần bổ sung mô tả chi tiết"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Project rejected",
  "data": {
    "id": 1,
    "title": "Website Thương mại điện tử",
    "status": "REJECTED",
    "rejectionReason": "Đề tài chưa rõ ràng, cần bổ sung mô tả chi tiết"
  }
}
```

### 4.10 Lấy dự án chờ duyệt
**Endpoint:** `GET /api/projects/pending`  
**Chức năng:** Lấy danh sách dự án đang chờ duyệt  
**Role:** HEAD_DEPARTMENT, ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "Pending projects retrieved",
  "data": [
    {
      "id": 1,
      "title": "Website Thương mại điện tử",
      "description": "Xây dựng website bán hàng online",
      "status": "PENDING",
      "classRoom": {
        "name": "Lập trình Web",
        "lecturer": {
          "fullName": "GS. Nguyễn Văn C"
        }
      }
    }
  ]
}
```

### 4.11 Lấy dự án đã được duyệt
**Endpoint:** `GET /api/projects/approved`  
**Chức năng:** Lấy danh sách dự án đã được duyệt  
**Role:** STUDENT, LECTURER, ADMIN

**Response:**
```json
{
  "status": "success",
  "message": "Approved projects retrieved",
  "data": [
    {
      "id": 1,
      "title": "Website Thương mại điện tử",
      "description": "Xây dựng website bán hàng online",
      "status": "APPROVED",
      "deadline": "2024-12-31T23:59:59"
    }
  ]
}
```

---

## 5. TEAM MANAGEMENT APIs

### 5.1 Tự động tạo nhóm
**Endpoint:** `POST /api/teams/auto-generate`  
**Chức năng:** Tự động chia sinh viên thành các nhóm  
**Role:** ADMIN, LECTURER

**Request:**
```json
{
  "projectId": 1,
  "teamSize": 5
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Teams generated successfully. Created 6 teams.",
  "data": [
    {
      "id": 1,
      "name": "Team 1",
      "project": {
        "id": 1,
        "title": "Website Thương mại điện tử"
      },
      "members": [
        {
          "id": 2,
          "fullName": "Sinh viên 1",
          "email": "student1@example.com"
        }
      ]
    }
  ]
}
```

### 5.2 Lấy nhóm theo dự án
**Endpoint:** `GET /api/teams/project/{projectId}`  
**Chức năng:** Lấy danh sách nhóm của một dự án  
**Role:** ADMIN, LECTURER, STUDENT

**Response:**
```json
{
  "status": "success",
  "message": "Teams retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Team 1",
      "members": [
        {
          "id": 2,
          "fullName": "Sinh viên 1",
          "email": "student1@example.com"
        }
      ]
    }
  ]
}
```

### 5.3 Lấy nhóm của tôi
**Endpoint:** `GET /api/teams/my`  
**Chức năng:** Lấy danh sách nhóm mà user tham gia  
**Role:** STUDENT, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "My teams retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Team 1",
      "project": {
        "id": 1,
        "title": "Website Thương mại điện tử"
      },
      "members": [
        {
          "id": 2,
          "fullName": "Sinh viên 1"
        }
      ]
    }
  ]
}
```

### 5.4 Lấy thông tin nhóm theo ID
**Endpoint:** `GET /api/teams/{id}`  
**Chức năng:** Lấy thông tin chi tiết của nhóm  
**Role:** ADMIN, LECTURER, STUDENT (member)

**Response:**
```json
{
  "status": "success",
  "message": "Team retrieved successfully",
  "data": {
    "id": 1,
    "name": "Team 1",
    "project": {
      "id": 1,
      "title": "Website Thương mại điện tử",
      "deadline": "2024-12-31T23:59:59"
    },
    "members": [
      {
        "id": 2,
        "fullName": "Sinh viên 1",
        "email": "student1@example.com",
        "role": "STUDENT"
      }
    ]
  }
}
```

### 5.5 Thêm thành viên vào nhóm
**Endpoint:** `POST /api/teams/{teamId}/members/{userId}`  
**Chức năng:** Thêm sinh viên vào nhóm  
**Role:** ADMIN, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Member added to team successfully",
  "data": {
    "id": 1,
    "name": "Team 1",
    "members": [
      {
        "id": 2,
        "fullName": "Sinh viên 1"
      },
      {
        "id": 3,
        "fullName": "Sinh viên 2"
      }
    ]
  }
}
```

### 5.6 Xóa thành viên khỏi nhóm
**Endpoint:** `DELETE /api/teams/{teamId}/members/{userId}`  
**Chức năng:** Xóa sinh viên khỏi nhóm  
**Role:** ADMIN, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Member removed from team successfully",
  "data": {
    "id": 1,
    "name": "Team 1",
    "members": [
      {
        "id": 2,
        "fullName": "Sinh viên 1"
      }
    ]
  }
}
```

### 5.7 Xóa tất cả nhóm của dự án
**Endpoint:** `DELETE /api/teams/project/{projectId}`  
**Chức năng:** Xóa tất cả nhóm của một dự án  
**Role:** ADMIN, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "All teams deleted successfully",
  "data": "Deleted 6 teams for project"
}
```

---

## 6. TASK MANAGEMENT APIs

### 6.1 Tạo task
**Endpoint:** `POST /api/tasks`  
**Chức năng:** Tạo công việc mới cho nhóm  
**Role:** STUDENT (team member), LECTURER

**Request:**
```json
{
  "title": "Thiết kế database",
  "description": "Thiết kế cơ sở dữ liệu cho hệ thống",
  "teamId": 1,
  "priority": 2,
  "dueDate": "2024-11-30T23:59:59",
  "assigneeId": 2
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Task created successfully",
  "data": {
    "id": 1,
    "title": "Thiết kế database",
    "description": "Thiết kế cơ sở dữ liệu cho hệ thống",
    "status": "TODO",
    "priority": 2,
    "dueDate": "2024-11-30T23:59:59",
    "team": {
      "id": 1,
      "name": "Team 1"
    },
    "assignee": {
      "id": 2,
      "fullName": "Sinh viên 1"
    }
  }
}
```

### 6.2 Cập nhật trạng thái task
**Endpoint:** `PUT /api/tasks/{id}/status`  
**Chức năng:** Thay đổi trạng thái task (TODO → DOING → DONE)  
**Role:** STUDENT (team member), LECTURER

**Request:**
```json
{
  "status": "DOING"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Task status updated successfully",
  "data": {
    "id": 1,
    "title": "Thiết kế database",
    "status": "DOING",
    "updatedAt": "2024-11-20T14:30:00"
  }
}
```

### 6.3 Gán task cho thành viên
**Endpoint:** `PUT /api/tasks/{id}/assign`  
**Chức năng:** Gán task cho một thành viên trong nhóm  
**Role:** STUDENT (team member), LECTURER

**Request:**
```json
{
  "assigneeId": 3
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Task assigned successfully",
  "data": {
    "id": 1,
    "title": "Thiết kế database",
    "assignee": {
      "id": 3,
      "fullName": "Sinh viên 2"
    }
  }
}
```

### 6.4 Cập nhật thông tin task
**Endpoint:** `PUT /api/tasks/{id}`  
**Chức năng:** Cập nhật thông tin task  
**Role:** STUDENT (team member), LECTURER

**Request:**
```json
{
  "title": "Thiết kế database cập nhật",
  "description": "Thiết kế cơ sở dữ liệu với các bảng mới",
  "priority": 3,
  "dueDate": "2024-12-01T23:59:59"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Task updated successfully",
  "data": {
    "id": 1,
    "title": "Thiết kế database cập nhật",
    "description": "Thiết kế cơ sở dữ liệu với các bảng mới",
    "priority": 3,
    "dueDate": "2024-12-01T23:59:59"
  }
}
```

### 6.5 Xóa task
**Endpoint:** `DELETE /api/tasks/{id}`  
**Chức năng:** Xóa task  
**Role:** STUDENT (team member), LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Task deleted successfully",
  "data": "Task has been removed"
}
```

### 6.6 Lấy tasks của nhóm
**Endpoint:** `GET /api/tasks/teams/{teamId}`  
**Chức năng:** Lấy tất cả task của một nhóm  
**Role:** STUDENT (team member), LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Team tasks retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Thiết kế database",
      "status": "TODO",
      "priority": 2,
      "dueDate": "2024-11-30T23:59:59",
      "assignee": {
        "id": 2,
        "fullName": "Sinh viên 1"
      }
    }
  ]
}
```

### 6.7 Lấy Kanban board
**Endpoint:** `GET /api/tasks/teams/{teamId}/kanban`  
**Chức năng:** Lấy dữ liệu Kanban board với 3 cột (TODO, DOING, DONE)  
**Role:** STUDENT (team member), LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Kanban board retrieved successfully",
  "data": {
    "TODO": [
      {
        "id": 1,
        "title": "Thiết kế database",
        "priority": 2,
        "assignee": {
          "fullName": "Sinh viên 1"
        }
      }
    ],
    "DOING": [
      {
        "id": 2,
        "title": "Phát triển API",
        "priority": 3,
        "assignee": {
          "fullName": "Sinh viên 2"
        }
      }
    ],
    "DONE": [
      {
        "id": 3,
        "title": "Thiết kế UI",
        "priority": 1,
        "assignee": {
          "fullName": "Sinh viên 3"
        }
      }
    ]
  }
}
```

### 6.8 Lấy tasks theo trạng thái
**Endpoint:** `GET /api/tasks/teams/{teamId}/status/{status}`  
**Chức năng:** Lấy tasks của nhóm theo trạng thái cụ thể  
**Role:** STUDENT (team member), LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Tasks retrieved by status",
  "data": [
    {
      "id": 1,
      "title": "Thiết kế database",
      "status": "TODO",
      "assignee": {
        "fullName": "Sinh viên 1"
      }
    }
  ]
}
```

### 6.9 Lấy tasks quá hạn
**Endpoint:** `GET /api/tasks/teams/{teamId}/overdue`  
**Chức năng:** Lấy danh sách task đã quá hạn của nhóm  
**Role:** STUDENT (team member), LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Overdue tasks retrieved",
  "data": [
    {
      "id": 1,
      "title": "Thiết kế database",
      "status": "TODO",
      "dueDate": "2024-11-15T23:59:59",
      "daysOverdue": 5,
      "assignee": {
        "fullName": "Sinh viên 1"
      }
    }
  ]
}
```

### 6.10 Lấy tasks được gán cho tôi
**Endpoint:** `GET /api/tasks/my`  
**Chức năng:** Lấy tất cả task được gán cho user hiện tại  
**Role:** STUDENT, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "My tasks retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Thiết kế database",
      "status": "TODO",
      "priority": 2,
      "dueDate": "2024-11-30T23:59:59",
      "team": {
        "id": 1,
        "name": "Team 1",
        "project": {
          "title": "Website Thương mại điện tử"
        }
      }
    }
  ]
}
```

### 6.10.1 Lấy tasks được gán cho tôi (DTO format - Debugging)
**Endpoint:** `GET /api/tasks/my/dto`  
**Chức năng:** Lấy tất cả task được gán cho user hiện tại (format DTO để debugging)  
**Role:** STUDENT, LECTURER  
**Ghi chú:** Endpoint này được thêm để debug lỗi 500 ở `/api/tasks/my`

**Response:**
```json
{
  "status": "success",
  "message": "My tasks retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Thiết kế database",
      "description": "Thiết kế cơ sở dữ liệu cho hệ thống",
      "status": "TODO",
      "priority": 2,
      "dueDate": "2024-11-30T23:59:59",
      "teamId": 1,
      "teamName": "Team 1",
      "projectTitle": "Website Thương mại điện tử",
      "assigneeId": 2,
      "assigneeName": "Sinh viên 1"
    }
  ]
}
```

### 6.11 Lấy tasks của tôi theo trạng thái
**Endpoint:** `GET /api/tasks/my/status/{status}`  
**Chức năng:** Lấy task của user theo trạng thái  
**Role:** STUDENT, LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "My tasks retrieved successfully",
  "data": [
    {
      "id": 1,
      "title": "Thiết kế database",
      "status": "DOING",
      "team": {
        "name": "Team 1"
      }
    }
  ]
}
```

### 6.12 Lấy thông tin task theo ID
**Endpoint:** `GET /api/tasks/{id}`  
**Chức năng:** Lấy thông tin chi tiết của task  
**Role:** STUDENT (team member), LECTURER LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Task retrieved successfully",
  "data": {
    "id": 1,
    "title": "Thiết kế database",
    "description": "Thiết kế cơ sở dữ liệu cho hệ thống",
    "status": "TODO",
    "priority": 2,
    "dueDate": "2024-11-30T23:59:59",
    "createdAt": "2024-11-20T10:00:00",
    "updatedAt": "2024-11-20T14:30:00",
    "team": {
      "id": 1,
      "name": "Team 1",
      "project": {
        "title": "Website Thương mại điện tử"
      }
    },
    "assignee": {
      "id": 2,
      "fullName": "Sinh viên 1",
      "email": "student1@example.com"
    }
  }
}
```

---

## 7. REAL-TIME COMMUNICATION APIs

### 7.1 WebSocket Connection
**Endpoint:** `ws://localhost:8080/ws`  
**Chức năng:** Kết nối WebSocket cho real-time communication  
**Protocol:** SockJS + STOMP

**Connection Example (JavaScript):**
```javascript
const socket = new SockJS('http://localhost:8080/ws');
const stompClient = Stomp.over(socket);

stompClient.connect({}, function (frame) {
    console.log('Connected: ' + frame);
    
    // Subscribe to team chat
    stompClient.subscribe('/topic/team/1', function (message) {
        const chatMessage = JSON.parse(message.body);
        displayMessage(chatMessage);
    });
    
    // Subscribe to whiteboard updates
    stompClient.subscribe('/topic/whiteboard/1', function (message) {
        const drawEvent = JSON.parse(message.body);
        handleDrawEvent(drawEvent);
    });
});
```

### 7.2 Gửi tin nhắn chat
**WebSocket Destination:** `/app/chat/{teamId}`  
**Chức năng:** Gửi tin nhắn real-time cho nhóm  
**Role:** STUDENT (team member), LECTURER

**Send Message:**
```javascript
stompClient.send("/app/chat/1", {}, JSON.stringify({
    content: "Hello team!",
    senderId: 2,
    teamId: 1
}));
```

**Received Message Format:**
```json
{
  "id": 1,
  "content": "Hello team!",
  "timestamp": "2024-11-20T15:30:00",
  "sender": {
    "id": 2,
    "fullName": "Sinh viên 1",
    "avatarUrl": null
  },
  "teamId": 1
}
```

### 7.3 Lấy lịch sử chat
**Endpoint:** `GET /api/chat/api/teams/{teamId}/messages`  
**Chức năng:** Lấy lịch sử tin nhắn của nhóm  
**Role:** STUDENT (team member), LECTURER

**Query Parameters:**
- `page` (optional, default=0): Số trang
- `size` (optional, default=50): Số tin nhắn mỗi trang

**Response:**
```json
{
  "status": "success",
  "message": "Messages retrieved successfully",
  "data": [
    {
      "id": 1,
      "content": "Hello team!",
      "timestamp": "2024-11-20T15:30:00",
      "sender": {
        "id": 2,
        "fullName": "Sinh viên 1",
        "avatarUrl": null
      }
    }
  ]
}
```

### 7.4 Lấy tin nhắn mới
**Endpoint:** `GET /api/chat/api/teams/{teamId}/messages/since?since=2024-11-20T15:00:00`  
**Chức năng:** Lấy tin nhắn mới từ thời điểm cụ thể  
**Role:** STUDENT (team member), LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Recent messages retrieved successfully",
  "data": [
    {
      "id": 2,
      "content": "How's the progress?",
      "timestamp": "2024-11-20T15:35:00",
      "sender": {
        "id": 3,
        "fullName": "Sinh viên 2"
      }
    }
  ]
}
```

### 7.5 Gửi sự kiện whiteboard
**WebSocket Destination:** `/app/whiteboard/{teamId}`  
**Chức năng:** Gửi dữ liệu vẽ real-time cho nhóm  
**Role:** STUDENT (team member), LECTURER

**Send Draw Event:**
```javascript
stompClient.send("/app/whiteboard/1", {}, JSON.stringify({
    type: "draw",
    x: 100,
    y: 150,
    prevX: 95,
    prevY: 145,
    color: "#000000",
    lineWidth: 2,
    userId: "2"
}));
```

**Received Draw Event Format:**
```json
{
  "type": "draw",
  "x": 100,
  "y": 150,
  "prevX": 95,
  "prevY": 145,
  "color": "#000000",
  "lineWidth": 2,
  "userId": "2",
  "timestamp": 1700486400000
}
```

### 7.6 Lấy dữ liệu whiteboard
**Endpoint:** `GET /api/whiteboards/{teamId}`  
**Chức năng:** Lấy dữ liệu whiteboard đã lưu của nhóm  
**Role:** STUDENT (team member), LECTURER

**Response:**
```json
{
  "status": "success",
  "message": "Whiteboard data retrieved",
  "data": {
    "id": 1,
    "teamId": 1,
    "dataJson": "{\"paths\":[{\"points\":[{\"x\":100,\"y\":150}],\"color\":\"#000000\",\"lineWidth\":2}]}"
  }
}
```

### 7.7 Lưu dữ liệu whiteboard
**Endpoint:** `POST /api/whiteboards/{teamId}`  
**Chức năng:** Lưu trạng thái whiteboard  
**Role:** STUDENT (team member), LECTURER

**Request:**
```json
{
  "dataJson": "{\"paths\":[{\"points\":[{\"x\":100,\"y\":150}],\"color\":\"#000000\",\"lineWidth\":2}]}"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Whiteboard data saved",
  "data": {
    "id": 1,
    "teamId": 1
  }
}
```

---

## 8. FILE MANAGEMENT APIs

### 8.1 Upload file
**Endpoint:** `POST /files/upload`  
**Chức năng:** Upload file tài liệu (PDF, DOC, ZIP, etc.)  
**Role:** Authenticated users  
**Content-Type:** `multipart/form-data`

**Request:**
```
Form Data:
- file: [File object]
- description: "Tài liệu thiết kế hệ thống"
```

**Response:**
```json
{
  "status": "success",
  "message": "File uploaded successfully",
  "data": {
    "fileName": "design_document_20241120_154500.pdf",
    "originalFileName": "design_document.pdf",
    "fileSize": 2048576,
    "contentType": "application/pdf",
    "uploadedAt": "2024-11-20T15:45:00",
    "downloadUrl": "/files/uploads/design_document_20241120_154500.pdf"
  }
}
```

### 8.2 Download file
**Endpoint:** `GET /files/uploads/{filename}`  
**Chức năng:** Download file đã upload  
**Role:** Authenticated users

**Response:** File binary data với appropriate headers

---

## 9. STAFF IMPORT APIs

### 9.1 Import users từ Excel
**Endpoint:** `POST /api/staff/import/users`  
**Chức năng:** Import danh sách người dùng từ file Excel  
**Role:** STAFF, ADMIN  
**Content-Type:** `multipart/form-data`

**Request:**
```
Form Data:
- file: users.xlsx
```

**Excel Format:**
| Email | FullName | Role | Password |
|-------|----------|------|----------|
| student1@example.com | Nguyễn Văn A | STUDENT | 123456 |
| lecturer1@example.com | GS. Trần Văn B | LECTURER | 123456 |

**Response:**
```json
{
  "status": "success",
  "message": "Import thành công",
  "data": "Đã import 50 người dùng thành công, 2 lỗi"
}
```

### 9.2 Import lớp học từ Excel
**Endpoint:** `POST /api/staff/import/classrooms`  
**Chức năng:** Import danh sách lớp học từ file Excel  
**Role:** STAFF, ADMIN  
**Content-Type:** `multipart/form-data`

**Request:**
```
Form Data:
- file: classrooms.xlsx
```

**Excel Format:**
| Name | Code | LecturerEmail | StudentEmails |
|------|------|---------------|---------------|
| Lập trình Web | IT4409 | lecturer@example.com | student1@example.com;student2@example.com |

**Response:**
```json
{
  "status": "success",
  "message": "Import lớp học thành công",
  "data": "Đã import 5 lớp học thành công, 1 lỗi"
}
```

---

## 10. GRADING & RUBRIC APIs

### 10.1 Tạo rubric
**Endpoint:** `POST /api/rubrics`  
**Chức năng:** Tạo rubric chấm điểm cho dự án  
**Role:** LECTURER, ADMIN

**Request:**
```json
{
  "name": "Rubric đánh giá dự án web",
  "description": "Tiêu chí đánh giá cho dự án website thương mại điện tử",
  "projectId": 1
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Rubric created successfully",
  "data": {
    "id": 1,
    "name": "Rubric đánh giá dự án web",
    "description": "Tiêu chí đánh giá cho dự án website thương mại điện tử",
    "project": {
      "id": 1,
      "title": "Website Thương mại điện tử"
    }
  }
}
```

### 10.2 Thêm tiêu chí vào rubric
**Endpoint:** `POST /api/rubrics/{rubricId}/criteria`  
**Chức năng:** Thêm tiêu chí chấm điểm vào rubric  
**Role:** LECTURER, ADMIN

**Request:**
```json
{
  "name": "Thiết kế giao diện",
  "description": "Đánh giá về tính thẩm mỹ và UX của giao diện",
  "weight": 0.3,
  "maxScore": 10.0
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Criteria added successfully",
  "data": {
    "id": 1,
    "name": "Thiết kế giao diện",
    "description": "Đánh giá về tính thẩm mỹ và UX của giao diện",
    "weight": 0.3,
    "maxScore": 10.0,
    "rubric": {
      "id": 1,
      "name": "Rubric đánh giá dự án web"
    }
  }
}
```

### 10.3 Chấm điểm theo rubric
**Endpoint:** `POST /api/rubrics/grades/rubric`  
**Chức năng:** Chấm điểm cho nhóm theo rubric  
**Role:** LECTURER, ADMIN

**Request:**
```json
{
  "teamId": 1,
  "rubricId": 1,
  "scores": [
    {
      "criteriaId": 1,
      "score": 8.5,
      "feedback": "Giao diện đẹp, cần cải thiện responsive"
    },
    {
      "criteriaId": 2,
      "score": 9.0,
      "feedback": "Code chất lượng cao"
    }
  ]
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Grading completed successfully",
  "data": {
    "teamId": 1,
    "rubricId": 1,
    "totalScore": 8.75,
    "maxScore": 10.0,
    "percentage": 87.5,
    "gradedAt": "2024-11-20T16:00:00"
  }
}
```

### 10.4 Lấy rubric của dự án
**Endpoint:** `GET /api/rubrics/project/{projectId}`  
**Chức năng:** Lấy danh sách rubric của dự án  
**Role:** LECTURER, ADMIN, STUDENT

**Response:**
```json
{
  "status": "success",
  "message": "Project rubrics retrieved",
  "data": [
    {
      "id": 1,
      "name": "Rubric đánh giá dự án web",
      "description": "Tiêu chí đánh giá cho dự án website thương mại điện tử",
      "criteriaCount": 5
    }
  ]
}
```

### 10.5 Lấy tiêu chí của rubric
**Endpoint:** `GET /api/rubrics/{rubricId}/criteria`  
**Chức năng:** Lấy danh sách tiêu chí của rubric  
**Role:** LECTURER, ADMIN, STUDENT

**Response:**
```json
{
  "status": "success",
  "message": "Rubric criteria retrieved",
  "data": [
    {
      "id": 1,
      "name": "Thiết kế giao diện",
      "description": "Đánh giá về tính thẩm mỹ và UX của giao diện",
      "weight": 0.3,
      "maxScore": 10.0
    },
    {
      "id": 2,
      "name": "Chất lượng code",
      "description": "Đánh giá về clean code và best practices",
      "weight": 0.4,
      "maxScore": 10.0
    }
  ]
}
```

### 10.6 Lấy điểm của nhóm
**Endpoint:** `GET /api/rubrics/team/{teamId}/scores`  
**Chức năng:** Lấy điểm số của nhóm theo tất cả rubric  
**Role:** LECTURER, ADMIN, STUDENT (team member)

**Response:**
```json
{
  "status": "success",
  "message": "Team scores retrieved",
  "data": [
    {
      "rubricId": 1,
      "rubricName": "Rubric đánh giá dự án web",
      "totalScore": 8.75,
      "maxScore": 10.0,
      "percentage": 87.5,
      "scores": [
        {
          "criteriaId": 1,
          "criteriaName": "Thiết kế giao diện",
          "score": 8.5,
          "maxScore": 10.0,
          "feedback": "Giao diện đẹp, cần cải thiện responsive"
        }
      ]
    }
  ]
}
```

### 10.7 Tính tổng điểm của nhóm
**Endpoint:** `GET /api/rubrics/team/{teamId}/rubric/{rubricId}/total`  
**Chức năng:** Tính tổng điểm có trọng số của nhóm theo rubric  
**Role:** LECTURER, ADMIN, STUDENT (team member)

**Response:**
```json
{
  "status": "success",
  "message": "Total score calculated",
  "data": {
    "teamId": 1,
    "rubricId": 1,
    "totalScore": 8.75,
    "maxScore": 10.0,
    "percentage": 87.5,
    "weightedScore": 8.75,
    "gradedAt": "2024-11-20T16:00:00"
  }
}
```

---

## 11. HEALTH CHECK APIs

### 11.1 Health check
**Endpoint:** `GET /api/health`  
**Chức năng:** Kiểm tra trạng thái hoạt động của hệ thống  
**Role:** Public

**Response:**
```json
{
  "status": "success",
  "message": "Application is healthy",
  "data": {
    "status": "UP",
    "timestamp": "2024-11-20T16:30:00",
    "application": "CollabSphere",
    "version": "1.0.0-FULL-SCOPE",
    "database": "UP",
    "databaseUrl": "jdbc:mysql://localhost:3306/collabsphere_db"
  }
}
```

### 11.2 Database test
**Endpoint:** `GET /api/database/test`  
**Chức năng:** Kiểm tra kết nối database cụ thể  
**Role:** Public

**Response:**
```json
{
  "status": "success",
  "message": "Database connection successful",
  "data": "Connected to: jdbc:mysql://localhost:3306/collabsphere_db using MySQL Connector/J"
}
```

---

## 📋 **ERROR HANDLING**

### Common Error Response Format
```json
{
  "status": "error",
  "message": "Error description",
  "data": null
}
```

### HTTP Status Codes
- `200 OK`: Request successful
- `400 Bad Request`: Validation errors, business rule violations
- `401 Unauthorized`: Missing or invalid token
- `403 Forbidden`: Insufficient permissions
- `404 Not Found`: Resource not found
- `409 Conflict`: Duplicate data (email already exists)
- `500 Internal Server Error`: Server error

### Common Error Messages
- `"Invalid email or password"` - Login failed
- `"Email already exists"` - Duplicate email during registration/update
- `"User not found"` - User ID doesn't exist
- `"Access denied"` - Insufficient permissions
- `"Token expired"` - JWT token has expired
- `"Cannot delete the last active admin"` - Admin protection rule
- `"Team not found"` - Team ID doesn't exist
- `"Project not found"` - Project ID doesn't exist

---

## 🔐 **AUTHENTICATION & AUTHORIZATION**

### JWT Token Usage
```javascript
// Include in all authenticated requests
headers: {
  'Authorization': 'Bearer ' + token,
  'Content-Type': 'application/json'
}
```

### Role-based Access Control
- **ADMIN**: Full system access
- **LECTURER**: Manage classes, projects, teams, grading
- **STUDENT**: Access workspace, tasks, team collaboration
- **STAFF**: Import data, manage users
- **HEAD_DEPARTMENT**: Approve/reject projects

### Token Expiration
- JWT tokens expire after 24 hours
- Frontend should handle 401 responses and redirect to login
- Refresh token mechanism not implemented (user must re-login)

---

## 🚀 **WEBSOCKET INTEGRATION**

### Connection Setup
```javascript
// Connect to WebSocket
const socket = new SockJS('http://localhost:8080/ws');
const stompClient = Stomp.over(socket);

// Connect with authentication
stompClient.connect({
  'Authorization': 'Bearer ' + token
}, function (frame) {
  console.log('Connected: ' + frame);
});
```

### Subscription Patterns
```javascript
// Team chat
stompClient.subscribe('/topic/team/' + teamId, handleChatMessage);

// Whiteboard updates
stompClient.subscribe('/topic/whiteboard/' + teamId, handleDrawEvent);

// Task updates (if implemented)
stompClient.subscribe('/topic/team/' + teamId + '/tasks', handleTaskUpdate);
```

### Sending Messages
```javascript
// Send chat message
stompClient.send('/app/chat/' + teamId, {}, JSON.stringify(messageData));

// Send draw event
stompClient.send('/app/whiteboard/' + teamId, {}, JSON.stringify(drawData));
```

---

## 📱 **FRONTEND INTEGRATION TIPS**

### 1. API Client Setup
```javascript
// Axios interceptor for authentication
axios.interceptors.request.use(config => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Handle token expiration
axios.interceptors.response.use(
  response => response,
  error => {
    if (error.response?.status === 401) {
      localStorage.removeItem('token');
      window.location.href = '/login';
    }
    return Promise.reject(error);
  }
);
```

### 2. Pagination Handling
```javascript
// Standard pagination parameters
const fetchUsers = async (page = 0, size = 20, keyword = '') => {
  const response = await axios.get('/api/admin/users', {
    params: { page, size, keyword, sortBy: 'fullName', sortDirection: 'asc' }
  });
  return response.data.data; // { content, totalElements, totalPages, etc. }
};
```

### 3. Real-time Updates
```javascript
// Handle real-time task updates
const handleTaskUpdate = (message) => {
  const update = JSON.parse(message.body);
  // Update local state
  setTasks(prevTasks => 
    prevTasks.map(task => 
      task.id === update.taskId 
        ? { ...task, status: update.newStatus }
        : task
    )
  );
};
```

### 4. File Upload
```javascript
// Upload file with progress
const uploadFile = async (file, onProgress) => {
  const formData = new FormData();
  formData.append('file', file);
  
  const response = await axios.post('/files/upload', formData, {
    headers: { 'Content-Type': 'multipart/form-data' },
    onUploadProgress: (progressEvent) => {
      const progress = Math.round(
        (progressEvent.loaded * 100) / progressEvent.total
      );
      onProgress(progress);
    }
  });
  
  return response.data.data;
};
```

---

**Lưu ý:** Tài liệu này được tạo dựa trên phân tích source code. Một số endpoint có thể cần được test thực tế để đảm bảo tính chính xác hoàn toàn.