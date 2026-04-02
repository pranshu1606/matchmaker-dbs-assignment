-- MySQL Database Schema for Matchmaker Project

CREATE DATABASE IF NOT EXISTS matchmaker_db;
USE matchmaker_db;

-- 1. Create the USERS table for Creators and Members
CREATE TABLE mm_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role ENUM('CREATOR', 'MEMBER') NOT NULL,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    skills TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Create the PROJECTS table containing Open Jobs
CREATE TABLE mm_projects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    creator_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    required_skills TEXT NOT NULL,
    required_members INT NOT NULL,
    current_members INT DEFAULT 0,
    status ENUM('OPEN', 'CLOSED') DEFAULT 'OPEN',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (creator_id) REFERENCES mm_users(id) ON DELETE CASCADE
);

-- 3. Create the APPLICATIONS table where Members apply to Projects
CREATE TABLE mm_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT,
    member_id INT,
    status ENUM('PENDING', 'ACCEPTED', 'REJECTED') DEFAULT 'PENDING',
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES mm_projects(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES mm_users(id) ON DELETE CASCADE
);
