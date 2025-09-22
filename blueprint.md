
# Application Blueprint

## Overview

This document outlines the design, features, and workflow of the university admission application. The app is designed to serve two primary user roles: **Students** who are applying for admission and **Faculty** who review and manage these applications.

---

## Implemented Features & Design

### 1. Visual Design & Theming
- **Aesthetics**: The app uses a modern and clean design with a gradient background, rounded corners, and card-based UI elements to create a visually appealing and organized layout.
- **Color Scheme**: A primary color scheme is used for branding, with clear visual hierarchy for buttons and interactive elements.
- **Typography**: The app employs varied font sizes and weights to distinguish between headers, body text, and labels, enhancing readability.
- **Layout**: The interface is designed to be responsive and works well on both mobile and web, using single-scroll views to accommodate a large amount of content on smaller screens.

### 2. User Roles
- **Student**: The primary user, who can register, log in, and fill out a detailed application form.
- **Faculty**: An administrative user who can log in to a separate dashboard to view and manage student applications.

### 3. Core Features

#### Login Screen (`lib/login_screen.dart`)
- **Dual Authentication**: Users can log in using either their registered **username** or **email address**, along with their password.
- **Role Selection**: A toggle allows users to switch between "Student" and "Faculty" login modes.
- **Navigation**:
  - Links to the registration screen for new users.
  - A "Forgot Password" link for account recovery.

#### Registration Screen (`lib/registration_screen.dart`)
This is a comprehensive, multi-step form designed to capture all necessary information from a prospective student.
- **Personal Information**: Fields for Full Name, Username, Date of Birth, and Full Address.
- **Contact Verification**:
  - **Email & Mobile Fields**: Inputs for email and mobile number.
  - **Inline OTP UI**: Buttons to trigger a (simulated) OTP dispatch to the user's email and mobile number. Input fields appear directly on the form for the user to enter the received codes, avoiding the need for a separate screen.
- **Caste & Document Uploads**:
  - A dropdown menu to select a caste category (`General`, `EWS`, `SEBC`, `ST`, `SC`).
  - **Conditional File Uploads**: Based on the caste selection, specific file upload buttons appear:
    - `EWS`: "Upload EWS Certificate" button appears.
    - `SEBC`: "Upload Caste Certificate" and "Upload NCL Certificate" buttons appear.
    - `ST` / `SC`: "Upload Caste Certificate" button appears.
- **Academic Information**:
  - **Marksheet & ID Proof**: Dedicated buttons to upload marksheet and a general identity proof document.
  - **Dynamic Course Selection**:
    - A dropdown to select a **degree** (e.g., "Bachelor of Technology", "Medical", "Diploma").
    - A second dropdown is dynamically populated with the relevant **branches** or specializations for the selected degree.
- **Security**: A password field for account creation.

#### Dashboards
- **Student Dashboard (`lib/student_dashboard_screen.dart`)**: A placeholder screen for students after they log in. This is where they would eventually see their application status, profile information, etc.
- **Faculty Dashboard (`lib/faculty_dashboard_screen.dart`)**: A placeholder screen for faculty members. This is where they would eventually view and manage the list of student applications.

#### Forgot Password (`lib/forgot_password_screen.dart`)
- A simple screen allowing users to enter their email address to initiate a password reset process.

---
## Current Change Request
- **Objective**: Explain the complete workflow of the application.
- **Status**: Completed. The blueprint has been created, and the workflow is described below.

