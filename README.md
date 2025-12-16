# Real Estate Project Management

A real estate project management web application to manage, track its contracts, implementation and maintanance.

## Key Features

### 1. Core Project Management
-   **Project Dashboard:** High-level overview of all projects (status, milestones, budget vs. actual).
-   **Task & Workflow Automation:** Assign, track, prioritize tasks, set deadlines, manage dependencies.
-   **Document Management:** Central repository for permits, contracts, floor plans, invoices, etc..
-   **Budget & Financials:** Track expenses, revenues, profitability, cost control.

### 2. Real Estate Specific Features
-   **Property Lifecycle Tracking:** From land acquisition, construction phases, marketing, sales, to handover.
-   **Sales & Lead Management:** CRM integration for tracking prospects, nurturing leads, managing offers.
-   **Inventory Management:** Real-time status of units (sold, available, booked).
-   **Marketing & Listing Management:** Push property details to portals, manage campaigns.

### 3. Collaboration & Communication
-   **Team Communication:** In-app chat, file sharing, virtual meetings, notifications.
-   **Role-Based Access (RBAC):** Different views/permissions for management, sales, finance, site teams.

### 4. Technical & Security
-   **Security:** Secure login (MFA), data encryption, activity logs, compliance (GDPR/CCPA).
-   **Mobile-First Design:** Responsive, accessible on all devices.
-   **Integration:** APIs for accounting, marketing tools, maps, etc..
-   **Scalability:** Handle growing data and users.

### 5. User Experience (UX/UI)
-   **Intuitive Interface:** Easy navigation, clear data presentation.
-   **Reporting & Analytics:** Custom reports on project health, sales performance, financials.

## Deployment Guide

### Prerequisites
- Java 17 or higher
- Maven 3.6 or higher
- Node.js 16 or higher
- MySQL 8 or higher

### Backend
1.  Navigate to the `backend` directory.
2.  Update the `application.properties` file with your MySQL database credentials.
3.  Run `mvn spring-boot:run` to start the backend server.

### Frontend
1.  Navigate to the `frontend` directory.
2.  Run `npm install` to install the dependencies.
3.  Run `npm start` to start the frontend development server.

## Database
The `db` directory contains SQL scripts to pre-fill the database with sample data.

1.  Connect to your MySQL database.
2.  Run the scripts in the `db` directory to create the schema and populate the tables.

## Copyright
Copyright (c) 2025, Shrikara Kaudambady
