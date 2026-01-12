-- Tạo database cho CollabSphere
CREATE DATABASE IF NOT EXISTS collabsphere_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Tạo user riêng cho ứng dụng (tùy chọn, có thể dùng root)
CREATE USER IF NOT EXISTS 'collabsphere_user' @'localhost' IDENTIFIED BY 'collabsphere_password';

GRANT ALL PRIVILEGES ON collabsphere_db.* TO 'collabsphere_user' @'localhost';

FLUSH PRIVILEGES;

-- Sử dụng database
USE collabsphere_db;

-- Xóa các bảng nếu tồn tại (theo thứ tự dependency)
DROP TABLE IF EXISTS notifications;

DROP TABLE IF EXISTS rubric_scores;

DROP TABLE IF EXISTS rubric_criteria;

DROP TABLE IF EXISTS rubrics;

DROP TABLE IF EXISTS whiteboard_data;

DROP TABLE IF EXISTS messages;

DROP TABLE IF EXISTS submissions;

DROP TABLE IF EXISTS tasks;

DROP TABLE IF EXISTS team_members;

DROP TABLE IF EXISTS teams;

DROP TABLE IF EXISTS milestones;

DROP TABLE IF EXISTS projects;

DROP TABLE IF EXISTS classroom_students;

DROP TABLE IF EXISTS classrooms;

DROP TABLE IF EXISTS users;

-- Tạo bảng users
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    role ENUM(
        'ADMIN',
        'LECTURER',
        'STUDENT',
        'STAFF',
        'HEAD_DEPARTMENT'
    ) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tạo bảng classrooms
CREATE TABLE classrooms (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(100) NOT NULL UNIQUE,
    lecturer_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (lecturer_id) REFERENCES users (id) ON DELETE CASCADE
);

-- Tạo bảng classroom_students (Many-to-Many)
CREATE TABLE classroom_students (
    classroom_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (classroom_id, student_id),
    FOREIGN KEY (classroom_id) REFERENCES classrooms (id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users (id) ON DELETE CASCADE
);

-- Tạo bảng projects
CREATE TABLE projects (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATETIME NOT NULL,
    classroom_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (classroom_id) REFERENCES classrooms (id) ON DELETE CASCADE
);

-- Tạo bảng milestones
CREATE TABLE milestones (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    due_date DATETIME NOT NULL,
    project_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);

-- Tạo bảng teams
CREATE TABLE teams (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    project_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);

-- Tạo bảng team_members (Many-to-Many)
CREATE TABLE team_members (
    team_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (team_id, user_id),
    FOREIGN KEY (team_id) REFERENCES teams (id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

-- Tạo bảng tasks
CREATE TABLE tasks (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status ENUM('TODO', 'DOING', 'DONE') NOT NULL DEFAULT 'TODO',
    priority INT NOT NULL DEFAULT 1,
    due_date DATETIME,
    team_id BIGINT NOT NULL,
    assignee_id BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (team_id) REFERENCES teams (id) ON DELETE CASCADE,
    FOREIGN KEY (assignee_id) REFERENCES users (id) ON DELETE SET NULL
);

-- Tạo bảng submissions
CREATE TABLE submissions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    link VARCHAR(500) NOT NULL,
    submitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    milestone_id BIGINT NOT NULL,
    team_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (milestone_id) REFERENCES milestones (id) ON DELETE CASCADE,
    FOREIGN KEY (team_id) REFERENCES teams (id) ON DELETE CASCADE
);

-- Tạo bảng messages
CREATE TABLE messages (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    content TEXT NOT NULL,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sender_id BIGINT NOT NULL,
    team_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users (id) ON DELETE CASCADE,
    FOREIGN KEY (team_id) REFERENCES teams (id) ON DELETE CASCADE
);

-- Tạo bảng whiteboard_data
CREATE TABLE whiteboard_data (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    team_id BIGINT NOT NULL,
    data_json JSON,
    FOREIGN KEY (team_id) REFERENCES teams (id) ON DELETE CASCADE
);

-- Tạo bảng rubrics
CREATE TABLE rubrics (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    project_id BIGINT NOT NULL,
    FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);

-- Tạo bảng rubric_criteria
CREATE TABLE rubric_criteria (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    max_score INT NOT NULL DEFAULT 100,
    weight DECIMAL(5, 4) NOT NULL DEFAULT 0.0000,
    rubric_id BIGINT NOT NULL,
    FOREIGN KEY (rubric_id) REFERENCES rubrics (id) ON DELETE CASCADE
);

-- Tạo bảng rubric_scores
CREATE TABLE rubric_scores (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    score INT NOT NULL,
    feedback TEXT,
    graded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criteria_id BIGINT NOT NULL,
    graded_by BIGINT NOT NULL,
    team_id BIGINT NOT NULL,
    FOREIGN KEY (criteria_id) REFERENCES rubric_criteria (id) ON DELETE CASCADE,
    FOREIGN KEY (graded_by) REFERENCES users (id) ON DELETE CASCADE,
    FOREIGN KEY (team_id) REFERENCES teams (id) ON DELETE CASCADE
);

-- Tạo bảng notifications
CREATE TABLE notifications (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    type VARCHAR(50) NOT NULL,
    action_url VARCHAR(500),
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id BIGINT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

-- Tạo các index để tối ưu performance
CREATE INDEX idx_users_email ON users (email);

CREATE INDEX idx_users_role ON users (role);

CREATE INDEX idx_classrooms_code ON classrooms (code);

CREATE INDEX idx_classrooms_lecturer ON classrooms (lecturer_id);

CREATE INDEX idx_projects_classroom ON projects (classroom_id);

CREATE INDEX idx_projects_deadline ON projects (deadline);

CREATE INDEX idx_milestones_project ON milestones (project_id);

CREATE INDEX idx_milestones_due_date ON milestones (due_date);

CREATE INDEX idx_teams_project ON teams (project_id);

CREATE INDEX idx_tasks_team ON tasks (team_id);

CREATE INDEX idx_tasks_assignee ON tasks (assignee_id);

CREATE INDEX idx_tasks_status ON tasks (status);

CREATE INDEX idx_tasks_due_date ON tasks (due_date);

CREATE INDEX idx_submissions_milestone ON submissions (milestone_id);

CREATE INDEX idx_submissions_team ON submissions (team_id);

CREATE INDEX idx_messages_team ON messages (team_id);

CREATE INDEX idx_messages_sender ON messages (sender_id);

CREATE INDEX idx_messages_timestamp ON messages (timestamp);

CREATE INDEX idx_whiteboard_data_team ON whiteboard_data (team_id);

CREATE INDEX idx_rubrics_project ON rubrics (project_id);

CREATE INDEX idx_rubric_criteria_rubric ON rubric_criteria (rubric_id);

CREATE INDEX idx_rubric_scores_criteria ON rubric_scores (criteria_id);

CREATE INDEX idx_rubric_scores_graded_by ON rubric_scores (graded_by);

CREATE INDEX idx_rubric_scores_team ON rubric_scores (team_id);

CREATE INDEX idx_notifications_user ON notifications (user_id);

CREATE INDEX idx_notifications_type ON notifications (type);

CREATE INDEX idx_notifications_is_read ON notifications (is_read);

CREATE INDEX idx_notifications_created_at ON notifications (created_at);