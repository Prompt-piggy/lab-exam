// FILE: lib/models/task_model.dart
// PURPOSE: Task data model with all necessary properties and methods

class Task {
final String id; // Unique identifier (timestamp-based)
final String name; // Task name
final String description; // Task details (min 10 chars)
final int priority; // Priority score 1-10
final DateTime createdAt; // Creation timestamp

// Constructor
Task({
required this.id,
required this.name,
required this.description,
required this.priority,
required this.createdAt,
});

// Creates a copy with optional field changes
Task copyWith({...}) { ... }

// For ReorderableListView and Set operations
@override
bool operator ==(Object other) => ...

@override
int hashCode => id.hashCode;
}

---

// FILE: lib/screens/dashboard_screen.dart
// PURPOSE: Main screen displaying all tasks with reorder and delete capabilities

class DashboardScreen extends StatefulWidget {
// Shows list of tasks with ReorderableListView
// Each task is wrapped in Dismissible widget

Key Features:

1. ReorderableListView (Line ~50)
   - onReorder: \_reorderTasks
   - Uses ValueKey(task.id) for identification

2. Dismissible (Line ~65)
   - DismissDirection.horizontal
   - Shows red background with trash icon
   - Triggers SnackBar on dismiss

3. TaskTile Widget (Line ~130+)
   - Shows priority as colored circle
   - Displays priority label (ไม่ด่วน/ปกติ/ด่วน/ด่วนมาก)
   - Shows drag handle icon

4. Empty State (Line ~45) - Shows when tasks list is empty - Friendly message with icon
   }

---

// FILE: lib/screens/add_task_screen.dart
// PURPOSE: Form for adding new tasks with validation

class AddTaskScreen extends StatefulWidget {
Form Fields:

1. Task Name
   Validation: \_validateName()
   - Cannot be empty
   - Error: "กรุณากรอกชื่องาน"

2. Description (Multi-line)
   Validation: \_validateDescription()
   - Cannot be empty
   - Minimum 10 characters
   - Errors:
     - "กรุณากรอกรายละเอียด"
     - "รายละเอียดต้องมีความยาวอย่างน้อย 10 ตัวอักษร"

3. Priority (Numbers only)
   Validation: \_validatePriority()
   - Cannot be empty
   - Must be numeric
   - Must be 1-10
   - Errors:
     - "กรุณากรอกระดับความสำคัญ"
     - "ต้องเป็นตัวเลขเท่านั้น"
     - "ต้องอยู่ระหว่าง 1 ถึง 10"

Priority Color Guide:

- 1-3: Green (ไม่ด่วน)
- 4-6: Amber (ปกติ)
- 7-8: Orange (ด่วน)
- 9-10: Red (ด่วนมาก)

On Submit:

1. Validate all fields using \_formKey.currentState!.validate()
2. Create new Task with unique ID
3. Pop with Task object back to Dashboard
4. Dashboard receives task and adds to list
   }

---

// FILE: lib/screens/detail_screen.dart
// PURPOSE: Display full task details

class DetailScreen extends StatelessWidget {
Shows:

1. Task name (in card)
2. Priority (large circle with number + label)
3. Full description
4. Created date/time
5. Info message
6. Back button

Priority Color System:
\_getPriorityColor(int priority):

- 1-3: Green
- 4-6: Amber
- 7-8: Orange
- 9-10: Red

Date Format: "DD/MM/YYYY เวลา HH:mm"
}

---

// FILE: lib/main.dart
// PURPOSE: App entry point and theme configuration

class MyThesisApp extends StatelessWidget {
Theme Settings:

- primarySwatch: Colors.blue
- useMaterial3: true

Dark Theme Supported

Home: DashboardScreen
}

---

IMPORTANT IMPLEMENTATION DETAILS:

1. ReorderableListView
   ✓ Must have ValueKey for each child
   ✓ onReorder callback reorders list
   ✓ Handles oldIndex and newIndex

2. Dismissible Widget
   ✓ Wrapped around TaskTile inside ReorderableListView
   ✓ Background & secondaryBackground for left/right swipe
   ✓ onDismissed calls \_deleteTask()

3. Form Validation
   ✓ Uses GlobalKey<FormState>
   ✓ TextFormField with validator parameter
   ✓ Call validate() before submit

4. Navigation
   ✓ Navigator.push for adding tasks
   ✓ Expect Task object back from Add screen
   ✓ Navigator.pop(context, task) to return

5. State Management
   ✓ All screens use setState for updates
   ✓ Tasks list stored in DashboardScreen state
   ✓ No external state management (simple approach)

---

TESTING CHECKLIST:

□ Add task with valid data → should appear in list
□ Try to submit empty form → should show validation errors
□ Description < 10 chars → should show error
□ Priority not 1-10 → should show error
□ Reorder tasks → should update list order
□ Swipe to delete → should remove task and show SnackBar
□ Tap task → should navigate to detail screen
□ Back button works → should return to dashboard
□ Empty state appears when no tasks
□ FAB button navigates to add screen
□ Theme changes work (light/dark mode)
