# My Thesis/Project Log - Flutter App

## Project Overview
This is a Flutter mobile application for tracking thesis/project progress with task management capabilities including drag & drop reordering, dismissible items, and form validation.

## Project Structure
```
lib/
├── main.dart                 # App entry point
├── models/
│   └── task_model.dart       # Task data model
└── screens/
    ├── dashboard_screen.dart # Main list view with ReorderableListView & Dismissible
    ├── add_task_screen.dart  # Add new task form with validation
    └── detail_screen.dart    # View task details
```

## Key Features Implemented

### 1. ReorderableListView
- Located in Dashboard Screen
- Allows users to drag & drop tasks to reorder by priority
- Uses ValueKey(task.id) for unique identification

### 2. Dismissible Widget
- Located in Dashboard Screen
- Users can swipe left/right to delete tasks
- Shows red background with trash icon on swipe
- Displays SnackBar confirmation

### 3. Form Validation (3 Fields)
Located in Add Task Screen:

**Field 1: Task Name**
- Type: Text Field
- Validation: Required (non-empty)

**Field 2: Description**
- Type: Text Field (Multi-line)
- Validation: Minimum 10 characters required

**Field 3: Priority (1-10)**
- Type: Text Field (numbers only)
- Validation: Must be numeric, range 1-10

### 4. Navigation
- Dashboard → Add Task (FAB navigation)
- Dashboard → Detail (on task tap)
- Add Task → Dashboard (save/cancel)
- Detail → Dashboard (back button)

## Development Guidelines

### Running the App
```bash
flutter pub get
flutter run
```

### Code Style
- Follow Dart conventions
- Use meaningful variable names
- Keep widgets focused on single responsibility

### File Organization
- One screen per file
- Models in dedicated models folder
- Screens in dedicated screens folder

## Customization Points

### Theme
Edit `main.dart` to change theme colors and Material3 settings.

### Text & Labels
All Thai text can be found throughout screens and can be modified for localization.

### Priority Colors
Defined in dashboard_screen.dart and detail_screen.dart:
- 1-3: Green (ไม่ด่วน)
- 4-6: Amber (ปกติ)
- 7-8: Orange (ด่วน)
- 9-10: Red (ด่วนมาก)

## Dependencies
- flutter: SDK
- cupertino_icons: ^1.0.2

## Platform Support
- Android 5.0+
- iOS 11.0+
