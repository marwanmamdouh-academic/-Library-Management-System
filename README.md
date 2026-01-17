# Library Management System (Flutter)

## Overview

Library Management System is an academic Flutter mobile application focused on managing books, user authentication, and book discovery. The system emphasizes clean architecture, state management with Provider, and seamless API integration for a modern mobile experience.

---

## Objectives

* Apply Flutter architectural principles with clean code structure
* Implement state management using Provider pattern
* Integrate RESTful API services using Dio
* Enable user authentication (Login & Sign Up)
* Provide book browsing, searching, and detailed viewing functionality

---

## Technologies Used

* **Language:** Dart
* **Framework:** Flutter
* **State Management:** Provider
* **HTTP Client:** Dio
* **Platforms:** Android, iOS, Web, Windows, macOS, Linux
* **Tools:** Android Studio / VS Code, Git, GitHub

---

## System Architecture

The project follows a clean layered architecture:

* **Models:** Represent domain entities (Book, User, Auth)
* **Providers:** Handle state management and business logic
* **Services:** Manage API communication and data fetching
* **Screens:** Render UI and manage user interaction
* **Widgets:** Reusable UI components

State management is implemented using **Provider** for reactive and efficient UI updates.

---

## Core Features

### User Authentication

* User login with email and password
* New user registration (Sign Up)
* Authentication state management
* Secure session handling

### Book Management

* Browse all available books
* View detailed book information (title, author, price, rating, description)
* Display book cover images
* Show book ratings with visual indicators

### Search Functionality

* Search books by name
* Real-time search results
* Navigate to book details from search results

### Navigation

* Seamless navigation between screens
* Book list to book detail navigation
* Search screen integration

---

## Project Structure

```
lib/
├── Models/
│   ├── AuthModel.dart      # Authentication & User models
│   └── Book.dart           # Book & BookModel classes
├── Provider/
│   ├── AuthProvider.dart   # Authentication state management
│   └── BookProvider.dart   # Book state management
├── Screens/
│   ├── login.dart          # Login screen
│   ├── SignUp.dart         # Registration screen
│   ├── Book.dart           # Book listing screen
│   ├── BookDetail.dart     # Book detail view
│   └── search.dart         # Search functionality
├── Serviecs/
│   ├── AuthServies.dart    # Authentication API services
│   └── BookServiecs.dart   # Book API services
├── Widgets/
│   └── ...                 # Reusable widgets
└── main.dart               # Application entry point
```

---

## Data Models

### Book Model

| Field       | Type   | Description           |
|-------------|--------|-----------------------|
| id          | int    | Unique identifier     |
| title       | String | Book title            |
| author      | String | Author name           |
| description | String | Book description      |
| price       | num    | Book price            |
| rate        | num    | Book rating           |
| imageUrl    | String | Cover image URL       |

### User Model

| Field       | Type   | Description           |
|-------------|--------|-----------------------|
| name        | String | User's full name      |
| email       | String | User's email address  |
| phoneNumber | String | User's phone number   |

---

## Dependencies

| Package         | Purpose                          |
|-----------------|----------------------------------|
| flutter         | Core framework                   |
| provider        | State management                 |
| dio             | HTTP client for API calls        |
| cupertino_icons | iOS-style icons                  |

---

## Learning Outcomes

* Practical understanding of Flutter architecture
* Experience with Provider state management pattern
* Managing API integration using Dio
* Building responsive and cross-platform mobile applications
* Implementing user authentication flows
* Designing clean navigation between connected screens

---


## License

This project is for academic purposes.
