CREATE DATABASE IF NOT EXISTS realestate;

USE realestate;

CREATE TABLE roles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(255),
    last_name VARCHAR(255)
);

CREATE TABLE user_roles (
    user_id BIGINT,
    role_id BIGINT,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

CREATE TABLE projects (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(255),
    manager_id BIGINT,
    FOREIGN KEY (manager_id) REFERENCES users(id)
);

CREATE TABLE properties (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2),
    status VARCHAR(255),
    project_id BIGINT,
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

CREATE TABLE leads (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(255),
    status VARCHAR(255),
    source VARCHAR(255)
);

CREATE TABLE clients (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(255),
    status VARCHAR(255),
    lead_id BIGINT,
    FOREIGN KEY (lead_id) REFERENCES leads(id)
);

CREATE TABLE tasks (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(255),
    project_id BIGINT,
    assignee_id BIGINT,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (assignee_id) REFERENCES users(id)
);

CREATE TABLE documents (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    type VARCHAR(255),
    project_id BIGINT,
    content_id VARCHAR(255),
    content_length BIGINT,
    mime_type VARCHAR(255),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

INSERT INTO roles (name) VALUES
('ROLE_ADMIN'),
('ROLE_PROJECT_MANAGER'),
('ROLE_SALES_AGENT'),
('ROLE_SITE_TEAM');

INSERT INTO users (username, password, email, first_name, last_name) VALUES
('admin', '$2a$10$N.yP6p3gM0g2/s.Yn5/L/OfsJDRaA0jG1x.K.OQ7.t5uA9vG2.z6q', 'admin@example.com', 'Admin', 'User'),
('manager', '$2a$10$N.yP6p3gM0g2/s.Yn5/L/OfsJDRaA0jG1x.K.OQ7.t5uA9vG2.z6q', 'manager@example.com', 'Manager', 'User'),
('sales', '$2a$10$N.yP6p3gM0g2/s.Yn5/L/OfsJDRaA0jG1x.K.OQ7.t5uA9vG2.z6q', 'sales@example.com', 'Sales', 'User');

INSERT INTO user_roles (user_id, role_id) VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO projects (name, description, start_date, end_date, status, manager_id) VALUES
('Greenwood Heights', 'A new residential complex with modern amenities.', '2024-01-01', '2026-12-31', 'PLANNING', 2),
('Ocean View Towers', 'Luxury apartments with a stunning ocean view.', '2025-06-01', '2028-12-31', 'IN_PROGRESS', 2);

INSERT INTO properties (name, description, price, status, project_id) VALUES
('GH-A101', '2BHK Apartment', 500000.00, 'AVAILABLE', 1),
('OV-B202', '3BHK Penthouse', 1200000.00, 'BOOKED', 2);

INSERT INTO leads (name, email, phone, status, source) VALUES
('John Doe', 'john.doe@example.com', '1234567890', 'NEW', 'WEBSITE'),
('Jane Smith', 'jane.smith@example.com', '0987654321', 'QUALIFIED', 'REFERRAL');

INSERT INTO clients (name, email, phone, status, lead_id) VALUES
('Jane Smith', 'jane.smith@example.com', '0987654321', 'ACTIVE', 2);

INSERT INTO tasks (name, description, start_date, end_date, status, project_id, assignee_id) VALUES
('Get Permits', 'Obtain all necessary permits for construction.', '2024-01-15', '2024-03-31', 'IN_PROGRESS', 1, 2),
('Foundation Work', 'Lay the foundation for the building.', '2024-04-01', '2024-06-30', 'TODO', 1, 2);
