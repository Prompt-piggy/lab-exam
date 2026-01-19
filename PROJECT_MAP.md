# 📦 My Thesis/Project Log - Project Structure Map

📁 c:\Users\prompt\lab exam\
│
├── 📄 pubspec.yaml
│ └─ Flutter dependencies and project metadata
│
├── 📄 README.md
│ └─ Complete project documentation in Thai
│
├── 📄 QUICK_START.md
│ └─ Quick reference guide for getting started
│
├── 📄 DEVELOPER_NOTES.md
│ └─ Detailed code comments and implementation notes
│
├── 📄 .gitignore
│ └─ Git ignore patterns for Flutter projects
│
├── 📁 .github/
│ └── 📄 copilot-instructions.md
│ └─ VS Code Copilot instructions for the project
│
└── 📁 lib/
│
├── 📄 main.dart
│ ├─ App entry point
│ ├─ Theme configuration
│ └─ Material Design 3 setup
│
├── 📁 models/
│ └── 📄 task_model.dart
│ ├─ Task class definition
│ ├─ id: String (unique identifier)
│ ├─ name: String (task name)
│ ├─ description: String (min 10 chars)
│ ├─ priority: int (1-10)
│ ├─ createdAt: DateTime
│ └─ copyWith(), ==, hashCode methods
│
└── 📁 screens/
│
├── 📄 dashboard_screen.dart
│ ├─ MAIN SCREEN (หน้าหลัก)
│ ├─ ReorderableListView
│ │ └─ Allows drag & drop to reorder tasks
│ ├─ Dismissible Widget
│ │ └─ Swipe left/right to delete tasks
│ ├─ TaskTile Component
│ │ ├─ Priority circle (colored 1-10)
│ │ ├─ Task name
│ │ ├─ Priority label
│ │ └─ Drag handle icon
│ ├─ FAB Button (+)
│ │ └─ Navigate to Add Task Screen
│ ├─ Empty State
│ │ └─ Shows when no tasks
│ └─ Color System:
│ ├─ 1-3: Green (ไม่ด่วน)
│ ├─ 4-6: Amber (ปกติ)
│ ├─ 7-8: Orange (ด่วน)
│ └─ 9-10: Red (ด่วนมาก)
│
├── 📄 add_task_screen.dart
│ ├─ ADD TASK SCREEN (หน้าเพิ่มงาน)
│ ├─ Form with 3 fields:
│ │ ├─ 1. Task Name (String)
│ │ │ └─ Validation: Required (non-empty)
│ │ ├─ 2. Description (String, multi-line)
│ │ │ └─ Validation: Min 10 characters
│ │ └─ 3. Priority (int, 1-10)
│ │ └─ Validation: Numeric, 1-10
│ ├─ Validation methods:
│ │ ├─ \_validateName()
│ │ ├─ \_validateDescription()
│ │ └─ \_validatePriority()
│ ├─ Priority guide section
│ │ └─ Shows color-coded priority levels
│ ├─ Save Button
│ │ └─ Creates Task & returns via Navigator.pop
│ └─ Cancel Button
│ └─ Navigates back without saving
│
└── 📄 detail_screen.dart
├─ DETAIL SCREEN (หน้ารายละเอียด)
├─ Displays:
│ ├─ Task name (in card)
│ ├─ Priority (large circle + label)
│ ├─ Full description
│ ├─ Created date/time
│ └─ Info message
├─ Date Format: "DD/MM/YYYY เวลา HH:mm"
└─ Back button to Dashboard

# 📊 DATA FLOW DIAGRAM

User Opens App
↓
[Dashboard Screen] (ReorderableListView)
├─ If no tasks → Show Empty State
├─ If tasks exist → Show TaskTile list
│ ├─ Tap task → [Detail Screen] → Back to Dashboard
│ ├─ Drag task → Reorder in ReorderableListView
│ └─ Swipe task → Dismiss (delete) with SnackBar
│
└─ FAB Button (+)
↓
[Add Task Screen] (Form)
├─ Fill 3 Fields:
│ ├─ Task name
│ ├─ Description (10+ chars)
│ └─ Priority (1-10)
│
├─ Save Button
│ ├─ Validate all fields
│ ├─ If valid → Create Task
│ └─ Return to Dashboard (Pop with Task)
│
└─ Cancel Button
└─ Return to Dashboard (Pop without Task)

# 🔄 NAVIGATION MAP

Dashboard Screen
├─ → Add Task Screen (FAB Button / Navigator.push)
│ ├─ → Dashboard Screen (Save / Navigator.pop with Task)
│ └─ → Dashboard Screen (Cancel / Navigator.pop)
│
├─ → Detail Screen (Task Tap / Navigator.push)
│ └─ → Dashboard Screen (Back Button / Navigator.pop)
│
└─ → Delete (Dismiss / onDismissed)
└─ → Dashboard Screen (State update)

# 📋 KEY METHODS BY SCREEN

DashboardScreen:
├─ \_addTask(Task) → Add task to list
├─ \_deleteTask(String) → Remove task by id
├─ \_reorderTasks(int, int) → Handle ReorderableListView drag
├─ \_navigateToAddTask() → Push Add Task Screen
└─ \_navigateToDetail(Task) → Push Detail Screen

AddTaskScreen:
├─ \_validateName(String?) → Check if not empty
├─ \_validateDescription(String?) → Check length >= 10
├─ \_validatePriority(String?) → Check 1-10 numeric
└─ \_submitForm() → Validate and create Task

DetailScreen:
├─ \_getPriorityLabel(int) → Return label string
├─ \_getPriorityColor(int) → Return color by priority
└─ \_formatDate(DateTime) → Format as "DD/MM/YYYY เวลา HH:mm"

# 🎨 COLOR SCHEME

Priority Colors:
├─ 1-3: Colors.green (Green)
├─ 4-6: Colors.amber (Amber)
├─ 7-8: Colors.orange (Orange)
└─ 9-10: Colors.red (Red)

UI Colors:
├─ Background: Colors.grey[50/100]
├─ Border: Colors.grey[300]
├─ Text: Colors.black/Colors.white (theme)
├─ Info Box: Colors.blue[50]
├─ Delete/Dismiss: Colors.red

# 📱 SCREEN RESOLUTIONS SUPPORTED

✓ Mobile Phones (small screens 320dp - 480dp)
✓ Tablets (medium screens 600dp - 1200dp)  
✓ Desktop (large screens 1200dp+) \*via Flutter for Web
✓ Responsive design using:
├─ SizedBox
├─ Expanded
├─ SingleChildScrollView
└─ Default Material breakpoints

# ✨ FEATURES CHECKLIST

Core Features:
✓ ReorderableListView with drag & drop
✓ Dismissible swipe to delete
✓ Form validation (3 fields)
✓ Navigation between screens
✓ Empty state handling
✓ SnackBar notifications
✓ Color-coded priority system

Task Management:
✓ Create tasks with form
✓ View task details
✓ Reorder tasks
✓ Delete tasks
✓ Persistent display (session)

UI/UX:
✓ Material Design 3
✓ Dark theme support
✓ Responsive layout
✓ Input validation feedback
✓ Visual priority indicators

# 🚀 READY TO DEPLOY

For Android:
flutter build apk

For iOS:
flutter build ios

For Web:
flutter build web
