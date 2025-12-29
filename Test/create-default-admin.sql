-- Create default admin user for testing Admin User Management System
-- Password: admin123 (BCrypt encoded)

INSERT INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at
    )
VALUES (
        'admin@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'System Administrator',
        'ADMIN',
        true,
        NOW(),
        NOW()
    )
ON DUPLICATE KEY UPDATE
    password = '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
    updated_at = NOW();

-- Create some test users for demonstration
INSERT INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at,
        phone_number
    )
VALUES (
        'lecturer1@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'Dr. Nguyen Van A',
        'LECTURER',
        true,
        NOW(),
        NOW(),
        '0123456789'
    ),
    (
        'lecturer2@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'Prof. Tran Thi B',
        'LECTURER',
        true,
        NOW(),
        NOW(),
        '0987654321'
    ),
    (
        'student1@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'Le Van C',
        'STUDENT',
        true,
        NOW(),
        NOW(),
        '0111222333'
    ),
    (
        'student2@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'Pham Thi D',
        'STUDENT',
        true,
        NOW(),
        NOW(),
        '0444555666'
    ),
    (
        'student3@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'Hoang Van E',
        'STUDENT',
        false,
        NOW(),
        NOW(),
        '0777888999'
    ),
    (
        'staff1@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'Vu Thi F',
        'STAFF',
        true,
        NOW(),
        NOW(),
        '0123123123'
    ),
    (
        'head1@collabsphere.com',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
        'Do Van G',
        'HEAD_DEPARTMENT',
        true,
        NOW(),
        NOW(),
        '0456456456'
    )
ON DUPLICATE KEY UPDATE
    password = '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.',
    updated_at = NOW();

-- Show created users
SELECT
    id,
    email,
    full_name,
    role,
    active,
    created_at
FROM users
ORDER BY role, full_name;