# Task App - Laboratory 4

## Course

**Application of Artificial Intelligence in Mobile Devices**
Laboratory 4 – Local Storage and Project Refactoring

## Author

Ahmed Azab

---

# Overview

This project is a Flutter-based Task Management Application developed as part of Laboratory 4.

The application extends the functionality implemented in Laboratory 3 by introducing:

* Local data persistence using SharedPreferences
* JSON serialization and deserialization
* Automatic loading and saving of tasks
* Project refactoring for improved maintainability
* Separation of UI responsibilities into dedicated widgets

---

# Learning Objectives

The purpose of this laboratory was to:

* Understand local storage mechanisms in Flutter
* Work with SharedPreferences
* Implement asynchronous operations using Future, async, and await
* Serialize and deserialize objects using JSON
* Refactor Flutter applications into multiple layers
* Improve code readability and maintainability
* Use navigation and callback functions between screens

---

# Features

## Task Management

The application supports full CRUD functionality:

* Create new tasks
* Read and display tasks
* Update existing tasks
* Delete tasks

---

## Task Completion

Users can mark tasks as completed using a checkbox.

Completed tasks are visually distinguished using a strikethrough text style.

---

## Persistent Local Storage

Tasks are automatically saved to local storage.

Data remains available after:

* Closing the application
* Restarting the application
* Refreshing the application

SharedPreferences is used as the storage mechanism.

---

## Automatic Loading

When the application starts:

1. Tasks are loaded from local storage.
2. The user interface is updated automatically.
3. Previously saved tasks become immediately available.

---

## Refactored Architecture

The application follows a layered architecture:

```text
lib/
│
├── main.dart
│
├── models/
│   └── task.dart
│
├── services/
│   └── local_storage.dart
│
├── presentation/
│   ├── screens/
│   │   └── my_home_page.dart
│   │
│   └── widgets/
│       └── task_details_screen.dart
```

---

# Project Components

## Task Model

Represents a task object containing:

* Task title
* Completion status

Additionally provides:

* toJson()
* fromJson()

for JSON conversion.

---

## LocalStorage Service

Responsible for:

* Saving task lists
* Loading task lists
* Managing SharedPreferences
* JSON encoding and decoding

---

## MyHomePage

Main application screen responsible for:

* Displaying tasks
* Handling user actions
* Managing application state
* Loading and saving data

---

## TaskDetailsScreen

Dedicated screen used for:

* Adding new tasks
* Editing existing tasks

This refactoring improves maintainability by separating task editing logic from the main screen.

---

# Technologies Used

* Flutter
* Dart
* Material Design
* SharedPreferences
* JSON Serialization

---

# Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  shared_preferences: ^2.5.4
```

---

# Running the Project

## Install Dependencies

```bash
flutter pub get
```

## Run on Chrome

```bash
flutter run -d chrome
```

## Run on macOS

```bash
flutter run -d macos
```

---

# Expected Application Behavior

The application allows users to:

* Add tasks
* Edit tasks
* Delete tasks
* Mark tasks as completed
* Save tasks permanently
* Automatically reload tasks on startup

---

# Laboratory Outcomes

This laboratory demonstrates:

* Persistent local storage in Flutter
* JSON data handling
* Asynchronous programming
* Navigation between screens
* Callback-based communication
* Refactoring for scalable application design

The final application provides a complete task management solution with local data persistence and a maintainable architecture.

---

# Screenshots

Include screenshots before submission:

### Main Screen

Screenshot of task list.

### Add Task Screen

Screenshot of TaskDetailsScreen when adding a task.

### Edit Task Screen

Screenshot of TaskDetailsScreen when editing a task.

### Saved Tasks

Screenshot demonstrating that tasks remain available after restarting the application.

---

# License

This project was created for educational purposes as part of:

**Application of Artificial Intelligence in Mobile Devices**
Laboratory 4 – Local Storage and Project Refactoring
