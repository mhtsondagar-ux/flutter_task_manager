# Task Manager Mobile Application

## Project Overview
Task Manager is a Flutter-based mobile application that helps users organize and manage their daily tasks efficiently.

Users can add, edit, delete, search, filter, and update the status of their tasks.

## Features
- Add new tasks
- Edit existing tasks
- Delete tasks with confirmation
- Search tasks by title
- Filter tasks by All, Pending, and Completed
- Set task priority (Low, Medium, High)
- View task summary (Total, Pending, Completed, Due Today)
- Local data persistence using SQLite
- Empty state when no tasks are available

## Technologies Used
- Flutter
- Dart
- Provider (State Management)
- SQLite (Local Database)
- Material Design

## Packages Used
- provider
- sqflite
- path
- intl

## Project Architecture

The application follows a structured architecture to maintain clean and reusable code.

- Models: Contains task data models.
- Providers: Handles application state and business logic.
- Database: Manages SQLite database operations.
- Screens: Contains application screens.
- Widgets: Contains reusable UI components.
- Tests: Contains unit tests for task-related logic.

## State Management

Provider is used to manage the application state.

It handles task-related operations such as adding, editing, deleting, filtering, searching, and updating task status.

The ChangeNotifier notifies the UI whenever the task data changes.

## Local Data Storage

SQLite is used to store task information locally on the device.

Task data remains available even after closing and reopening the application.

The database is updated whenever a task is added, edited, or deleted.

## Installation and Setup

1. Clone the repository:

   `git clone https://github.com/mhtsondagar-ux/flutter_task_manager.git`

2. Open the project folder:

   `cd flutter_task_manager`

3. Install dependencies:

   `flutter pub get`

4. Run the application:

   `flutter run`

## Testing

Unit tests are included to verify task-related business logic.

Run tests using:

`flutter test`

## AI Tools Used

- ChatGPT: Assisted with understanding Flutter concepts, UI implementation guidance, debugging, and code explanations.

All submitted code has been reviewed and tested by the developer.

## Developer

Mohit Sondagar

Flutter Developer