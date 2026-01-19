# 📚 Quick Start Guide - My Thesis/Project Log

## 🎯 การเริ่มต้นใช้งาน

### 1. ติดตั้ง Dependencies

```bash
flutter pub get
```

### 2. รันแอป

```bash
flutter run
```

## 📱 หน้าจอหลักของแอป

### Dashboard Screen (หน้าหลัก)

- **ตำแหน่ง**: `lib/screens/dashboard_screen.dart`
- **ความสามารถ**:
  - ✅ แสดงรายการงาน (ReorderableListView)
  - ✅ ลากและวางเพื่อเปลี่ยนลำดับ
  - ✅ ปัดเพื่อลบ (Dismissible)
  - ✅ แสดงสี Priority ตามระดับ
  - ✅ FAB Button (+) เพื่อเพิ่มงาน
  - ✅ กดแต่ละงานเพื่อดูรายละเอียด

### Add Task Screen (หน้าเพิ่มงาน)

- **ตำแหน่ง**: `lib/screens/add_task_screen.dart`
- **ฟอร์มที่มี**:
  - 📝 ชื่องาน (Required)
  - 📄 รายละเอียด (Min 10 characters)
  - 🔢 ระดับความสำคัญ 1-10 (Numeric only)
- **Validation**:
  - ❌ ชื่องาน: ห้ามว่าง
  - ❌ รายละเอียด: ต้อง ≥10 ตัวอักษร
  - ❌ ความสำคัญ: ต้อง 1-10

### Detail Screen (หน้าดูรายละเอียด)

- **ตำแหน่ง**: `lib/screens/detail_screen.dart`
- **แสดงข้อมูล**:
  - ✓ ชื่องาน
  - ✓ ระดับความสำคัญ (พร้อมสี)
  - ✓ รายละเอียดเต็ม
  - ✓ วันที่สร้าง

## 🏛️ โครงสร้างไฟล์

```
📦 lib
 ├📄 main.dart                 ← จุดเข้าแอป
 ├📁 models
 │  └📄 task_model.dart        ← โมเดล Task
 └📁 screens
    ├📄 dashboard_screen.dart   ← หน้าหลัก
    ├📄 add_task_screen.dart    ← หน้าเพิ่มงาน
    └📄 detail_screen.dart      ← หน้ารายละเอียด
```

## 🎨 ระบบสี Priority

| เลข  | ช่วง | สี     | ความหมาย |
| ---- | ---- | ------ | -------- |
| 1-3  | 🟢   | Green  | ไม่ด่วน  |
| 4-6  | 🟡   | Amber  | ปกติ     |
| 7-8  | 🟠   | Orange | ด่วน     |
| 9-10 | 🔴   | Red    | ด่วนมาก  |

## 🔄 User Flow

```
📱 เปิดแอป
    ↓
📋 Dashboard (ลิสต์งาน)
    ↓
➕ กด FAB Button
    ↓
📝 Add Task Screen (กรอกฟอร์ม)
    ↓
✅ Validate & Save
    ↓
📋 Dashboard (งานใหม่เข้ามา)
    ↓
🎯 ลากเปลี่ยนลำดับ (Reorder)
    ↓
👁️  กดงาน → Detail Screen
    ↓
🗑️ ปัดลบ (Dismiss)
    ↓
✨ งานถูกลบ
```

## 🛠️ วิธีการแก้ไข

### เปลี่ยนสีธีม

📁 `lib/main.dart`

```dart
theme: ThemeData(
  primarySwatch: Colors.blue,  // เปลี่ยนจุดนี้
  useMaterial3: true,
),
```

### เพิ่ม Feature ใหม่

1. สร้าง file ใน folder ที่เหมาะสม
2. นำเข้า (import) ในไฟล์ที่ต้องใช้
3. ทดสอบด้วย `flutter run`

### Debugging

```bash
flutter run -v  # Verbose mode
flutter logs     # ดูลอง
flutter doctor   # ตรวจสอบ environment
```

## 📦 Dependencies ที่ใช้

- `flutter`: SDK
- `cupertino_icons`: ^1.0.2

## 🚀 Build & Release

```bash
# Android
flutter build apk
flutter build appbundle

# iOS
flutter build ios

# Web
flutter build web
```

## 💡 Tips & Tricks

1. **Hot Reload**: กด `r` ใน terminal เพื่อ reload แอปโดยไม่ต้อง restart
2. **Hot Restart**: กด `R` ในการเปลี่ยนแปลงที่มีผลกระทบ
3. **ดูข้อมูล**: ใช้ `print()` หรือ `debugPrint()`
4. **ตรวจสอบ Errors**: ดู Debug Console ของ VS Code

## 🔗 ส่วนต่างๆของ Code ที่สำคัญ

### Task Model

📁 `lib/models/task_model.dart`

- ✓ Constructor
- ✓ copyWith method
- ✓ Equality operator

### Dashboard ReorderableListView

📁 `lib/screens/dashboard_screen.dart` - Line ~50

```dart
onReorder: _reorderTasks,
```

### Form Validation

📁 `lib/screens/add_task_screen.dart` - Line ~20-50

- `_validateName()`
- `_validateDescription()`
- `_validatePriority()`

## 📞 Support

ถ้าพบปัญหา:

1. ตรวจสอบ `flutter doctor`
2. ลบ `.dart_tool` และ `pubspec.lock` แล้ว `flutter pub get`
3. ดู Flutter documentation: https://flutter.dev

---

**Last Updated**: January 2026
**App Version**: 1.0.0
