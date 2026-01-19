# 🧪 Testing Checklist - My Thesis/Project Log

## Pre-Testing Setup

- [ ] Run `flutter pub get`
- [ ] Run `flutter run` successfully
- [ ] App opens without crashes
- [ ] No red errors in console

---

## Dashboard Screen Tests

### Empty State

- [ ] App opens with empty list
- [ ] Empty state message displays: "ยังไม่มีงาน"
- [ ] "กดปุ่ม + เพื่อเพิ่มงานใหม่" message shows
- [ ] Empty state icon displays (inbox icon)

### FAB Button Navigation

- [ ] FAB button visible at bottom right
- [ ] Tapping FAB navigates to Add Task Screen
- [ ] Add Task Screen opens successfully

### After Adding Task (Happy Path)

- [ ] Task appears in list after saving
- [ ] Task shows correct name
- [ ] Task shows priority as colored circle (1-10)
- [ ] Task shows priority label (ไม่ด่วน/ปกติ/ด่วน/ด่วนมาก)
- [ ] Drag handle icon visible

### ReorderableListView (Drag & Drop)

- [ ] Can long-press task to drag
- [ ] Can drag task up and down
- [ ] Task visual feedback shows during drag
- [ ] Task position updates after drop
- [ ] Multiple tasks can be reordered
- [ ] Order persists visually (session persistence)

### Dismissible (Swipe to Delete)

- [ ] Can swipe task left
- [ ] Can swipe task right
- [ ] Red background shows with trash icon
- [ ] Task deletes after swipe completes
- [ ] SnackBar appears: "ลบงาน '[name]' แล้ว"
- [ ] SnackBar disappears after 2 seconds
- [ ] Multiple swipes work correctly

### Priority Colors

- [ ] Priority 1-3: Green (🟢)
- [ ] Priority 4-6: Amber (🟡)
- [ ] Priority 7-8: Orange (🟠)
- [ ] Priority 9-10: Red (🔴)
- [ ] Colors display consistently

---

## Add Task Screen Tests

### Form Fields Display

- [ ] Task Name field visible
- [ ] Description field visible (multi-line)
- [ ] Priority field visible
- [ ] All fields have labels
- [ ] All fields have placeholders (hints)

### Field 1: Task Name Validation

- [ ] **Test Empty**: Leave empty → Click Save → Error: "กรุณากรอกชื่องาน"
- [ ] **Test Valid**: Enter "งานไทย" → Accept without error
- [ ] **Test Valid**: Enter "Task English" → Accept without error
- [ ] **Test Valid**: Enter "123#$%" → Accept without error
- [ ] Error message clears when text entered
- [ ] Multiple saves show validation correctly

### Field 2: Description Validation

- [ ] **Test Empty**: Leave empty → Click Save → Error: "กรุณากรอกรายละเอียด"
- [ ] **Test Too Short**: Enter "abc" (3 chars) → Error: "รายละเอียดต้องมีความยาวอย่างน้อย 10 ตัวอักษร"
- [ ] **Test Boundary**: Enter exactly 9 chars → Error shown
- [ ] **Test Boundary**: Enter exactly 10 chars → Error clears
- [ ] **Test Valid**: Enter long description → Accept
- [ ] Multi-line input works (Enter creates new line)
- [ ] Error message shows when < 10 chars
- [ ] Error message hides when >= 10 chars

### Field 3: Priority Validation

- [ ] **Test Empty**: Leave empty → Click Save → Error: "กรุณากรอกระดับความสำคัญ"
- [ ] **Test Non-Numeric**: Enter "abc" → Error: "ต้องเป็นตัวเลขเท่านั้น"
- [ ] **Test Too Low**: Enter "0" → Error: "ต้องอยู่ระหว่าง 1 ถึง 10"
- [ ] **Test Too High**: Enter "11" → Error: "ต้องอยู่ระหว่าง 1 ถึง 10"
- [ ] **Test Boundary Low**: Enter "1" → Accept
- [ ] **Test Boundary High**: Enter "10" → Accept
- [ ] **Test Valid**: Enter "5" → Accept
- [ ] Keyboard shows number pad only
- [ ] Letters cannot be typed in this field

### Priority Guide Section

- [ ] Guide box visible with colored indicators
- [ ] Shows "1-3: ไม่ด่วน 🟢"
- [ ] Shows "4-6: ปกติ 🟡"
- [ ] Shows "7-8: ด่วน 🟠"
- [ ] Shows "9-10: ด่วนมาก 🔴"
- [ ] Colors match actual priority colors

### Form Buttons

- [ ] **Save Button**: Labeled "บันทึกงาน"
- [ ] **Save Button**: Disables or shows error on invalid data
- [ ] **Save Button**: Successful save returns to Dashboard
- [ ] **Save Button**: New task appears in Dashboard list
- [ ] **Cancel Button**: Labeled "ยกเลิก"
- [ ] **Cancel Button**: Returns to Dashboard without saving
- [ ] **Cancel Button**: Task is not added to list

### Form Submission Success

- [ ] All fields valid → Save button works
- [ ] Task created with timestamp (now)
- [ ] Task has unique ID
- [ ] Returns to Dashboard
- [ ] New task appears at end of list
- [ ] Task shows correct data

---

## Detail Screen Tests

### Navigation to Detail

- [ ] Tapping task in Dashboard navigates to Detail Screen
- [ ] Detail Screen opens successfully
- [ ] App bar title shows "รายละเอียดงาน"

### Task Information Display

- [ ] **Task Name**: Shows in heading section
- [ ] **Task Name**: Matches what was entered
- [ ] **Priority Circle**: Shows large colored circle
- [ ] **Priority Number**: Shows correct 1-10 number
- [ ] **Priority Label**: Shows correct label (ไม่ด่วน/ปกติ/ด่วน/ด่วนมาก)
- [ ] **Priority Label**: Shows correct color
- [ ] **Description**: Shows full multi-line description
- [ ] **Created Date**: Shows in format "DD/MM/YYYY เวลา HH:mm"

### Priority Color Verification

- [ ] Test Task with priority 1 → Green circle
- [ ] Test Task with priority 5 → Amber circle
- [ ] Test Task with priority 7 → Orange circle
- [ ] Test Task with priority 10 → Red circle

### Detail Screen Components

- [ ] Header with task name visible
- [ ] Priority section with circle and label
- [ ] Description section with full text
- [ ] Date/time section showing creation time
- [ ] Info box with helpful message
- [ ] Back button at bottom

### Back Navigation

- [ ] Back button visible
- [ ] Tapping Back returns to Dashboard
- [ ] Dashboard still shows all tasks
- [ ] Previous task state preserved

---

## Navigation Flow Tests

### Complete User Journey

- [ ] ✅ Start: App opens with empty Dashboard
- [ ] ✅ Add: FAB → Add Task Screen
- [ ] ✅ Fill: Enter all form data correctly
- [ ] ✅ Save: Click Save → Return to Dashboard
- [ ] ✅ View: New task appears in list
- [ ] ✅ Detail: Tap task → Detail Screen
- [ ] ✅ Back: Click Back → Dashboard
- [ ] ✅ Reorder: Drag task to new position
- [ ] ✅ Add Another: FAB → Add Task Screen again
- [ ] ✅ Fill & Save: Add second task
- [ ] ✅ View List: Both tasks show in correct order
- [ ] ✅ Delete: Swipe to delete first task
- [ ] ✅ Confirm: SnackBar shows deletion
- [ ] ✅ Verify: Only second task remains

### Multiple Task Scenarios

- [ ] Add 2 tasks → Both appear
- [ ] Add 5 tasks → All appear
- [ ] Reorder 3 tasks → Order changes
- [ ] Delete 1 → Others remain
- [ ] Delete all → Empty state shows
- [ ] Add after empty → Back to normal

---

## Error Handling Tests

### Invalid Form Submissions

- [ ] Submit with all fields empty → All errors show
- [ ] Submit with only name → Description error
- [ ] Submit with only description → Name and Priority errors
- [ ] Submit with invalid priority → Priority error shows
- [ ] Errors clear after fixing fields
- [ ] Can submit after fixing errors

### Edge Cases

- [ ] Task name with special characters → Works
- [ ] Task name with numbers → Works
- [ ] Description with links → Works (text only)
- [ ] Description with emoji → Works
- [ ] Priority "0" → Shows error
- [ ] Priority "11" → Shows error
- [ ] Priority "1.5" → Shows error (not numeric)
- [ ] Very long task name → Fits properly
- [ ] Very long description → Multi-line works

---

## UI/UX Tests

### Responsiveness

- [ ] Test on phone portrait mode
- [ ] Test on phone landscape mode
- [ ] All elements visible in both orientations
- [ ] Text readable on all screen sizes
- [ ] Buttons accessible in all orientations

### Visual Hierarchy

- [ ] App bar title clear and prominent
- [ ] Form labels clear and readable
- [ ] Error messages visible and red
- [ ] Buttons prominent and clickable
- [ ] Priority colors visually distinct

### Touch/Interaction

- [ ] All buttons easily tappable (48dp minimum)
- [ ] Form fields have adequate spacing
- [ ] No overlapping UI elements
- [ ] Feedback visible on button tap
- [ ] Text selection works properly

### Theme & Colors

- [ ] Light theme displays correctly
- [ ] Dark theme displays correctly
- [ ] Material Design 3 styling applied
- [ ] Colors consistent throughout app
- [ ] Text contrast adequate

---

## Performance Tests

### App Loading

- [ ] App starts quickly (< 3 seconds)
- [ ] Dashboard renders smoothly with 1 task
- [ ] Dashboard renders smoothly with 10 tasks
- [ ] Dashboard renders smoothly with 20 tasks
- [ ] Scrolling smooth with many tasks
- [ ] No lag when dragging tasks
- [ ] No lag when dismissing tasks

### Memory

- [ ] No memory leaks after multiple adds
- [ ] No memory leaks after multiple dismisses
- [ ] No memory leaks navigating back/forth
- [ ] App doesn't crash with many tasks

---

## Device/OS Tests

### Android Testing

- [ ] Test on Android emulator
- [ ] Test on real Android device (if available)
- [ ] Touch gestures work (tap, drag, swipe)
- [ ] Back button navigation works

### iOS Testing (if applicable)

- [ ] Test on iOS simulator
- [ ] Test on real iOS device (if available)
- [ ] Swipe gestures work correctly
- [ ] All fonts render properly

---

## Final Sign-Off

- [ ] All tests passed
- [ ] No crashes encountered
- [ ] All features working
- [ ] App ready for distribution
- [ ] Documentation complete

**Test Date**: ******\_\_\_******  
**Tester Name**: ******\_\_\_******  
**Status**: ✅ PASS / ❌ FAIL

---

## Bug Report Template

If you find any bugs, use this template:

```
### Bug Title
[Brief description]

### Steps to Reproduce
1.
2.
3.

### Expected Result
[What should happen]

### Actual Result
[What actually happened]

### Screenshots
[If applicable]

### Device/OS
[Model and OS version]
```

---

**Last Updated**: January 2026  
**App Version**: 1.0.0
