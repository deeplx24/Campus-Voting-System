DROP DATABASE IF EXISTS voting_db;
CREATE DATABASE voting_db;
USE voting_db;

-- 1. Elections Table
CREATE TABLE elections (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    status ENUM('OPEN', 'CLOSED') DEFAULT 'OPEN'
);

-- 2. Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(50) NOT NULL,
    role ENUM('ADMIN', 'STUDENT') NOT NULL
);

-- 3. Candidates Table (Linked to Election)
CREATE TABLE candidates (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    vote_count INT DEFAULT 0,
    election_id INT,
    FOREIGN KEY (election_id) REFERENCES elections(id) ON DELETE CASCADE
);

-- 4. Votes Table (Tracks who voted in which election)
CREATE TABLE votes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    election_id INT,
    candidate_id INT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (election_id) REFERENCES elections(id) ON DELETE CASCADE,
    FOREIGN KEY (candidate_id) REFERENCES candidates(id) ON DELETE CASCADE,
    UNIQUE(user_id, election_id) -- One vote per user per election
);

-- 5. Audit Logs
CREATE TABLE audit_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Initial Data Seeding

-- Users
INSERT INTO users (username, password, role) VALUES ('admin', 'admin123', 'ADMIN');
INSERT INTO users (username, password, role) VALUES ('student1', 'pass123', 'STUDENT');
INSERT INTO users (username, password, role) VALUES ('student2', 'pass123', 'STUDENT');

-- Elections
INSERT INTO elections (title, description) VALUES ('IEEE Student Branch', 'Vote for the next IEEE SB Officers');
INSERT INTO elections (title, description) VALUES ('Sports Club', 'Elect your Sports Captains');
INSERT INTO elections (title, description) VALUES ('Class Representative', 'Choose the CR for CSE Batch 2025');

-- Candidates for IEEE (Election ID 1)
INSERT INTO candidates (name, position, election_id) VALUES ('Alice Smith', 'Chair', 1);
INSERT INTO candidates (name, position, election_id) VALUES ('Bob Jones', 'Vice Chair', 1);
INSERT INTO candidates (name, position, election_id) VALUES ('Charlie Brown', 'Secretary', 1);

-- Candidates for Sports (Election ID 2)
INSERT INTO candidates (name, position, election_id) VALUES ('David Lee', 'Cricket Captain', 2);
INSERT INTO candidates (name, position, election_id) VALUES ('Eve Miller', 'Football Captain', 2);

-- Candidates for CR (Election ID 3)
INSERT INTO candidates (name, position, election_id) VALUES ('Frank Wilson', 'Class Rep', 3);
INSERT INTO candidates (name, position, election_id) VALUES ('Grace Hoppers', 'Class Rep', 3);
