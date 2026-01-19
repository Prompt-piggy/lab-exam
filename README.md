# My Thesis/Project Log

แอปสำหรับติดตามความคืบหน้าของโครงงาน พร้อมฟีเจอร์การจัดลำดับ ลบ และจัดการงานอย่างมีประสิทธิภาพ

## 📱 ภาพรวมแอป

My Thesis/Project Log เป็นแอป Flutter ที่ช่วยนักศึกษาจัดการงานโครงการได้อย่างเป็นระบบ ด้วยการให้ระดับความสำคัญ บันทึกรายละเอียด และจัดลำดับความสำคัญตามความจำเป็น

## ✨ ฟีเจอร์หลัก

### 1. **Dashboard/List Screen (หน้าหลัก)**

- แสดงรายการงานทั้งหมด
- **ReorderableListView**: ลากและวางเพื่อจัดลำดับความสำคัญ
- **Dismissible**: ปัดซ้าย/ขวาเพื่อลบงาน
- แสดงระดับความสำคัญด้วยสีและตัวเลข
- Empty state เมื่อยังไม่มีงาน

### 2. **Add Task Screen (หน้าเพิ่มงาน)**

ฟอร์มกรอกข้อมูลงานใหม่พร้อม Validation:

#### ช่องกรอกข้อมูล 3 ช่อง:

**1. ชื่องาน (Task Name)**

- Input Type: Text Field
- Validation: ห้ามเป็นค่าว่าง (Required)

**2. รายละเอียด/หมายเหตุ (Description)**

- Input Type: Text Field (Multi-line)
- Validation: ต้องมีความยาวอย่างน้อย 10 ตัวอักษร

**3. ระดับความสำคัญ (Priority Score 1-10)**

- Input Type: Text Field (ตัวเลขเท่านั้น)
- Validation:
  - ต้องเป็นตัวเลข
  - ต้องอยู่ระหว่าง 1 ถึง 10

**Guide สำหรับระดับความสำคัญ:**

- 1-3: ไม่ด่วน 🟢
- 4-6: ปกติ 🟡
- 7-8: ด่วน 🟠
- 9-10: ด่วนมาก 🔴

### 3. **Detail Screen (หน้าดูรายละเอียด)**

- แสดงข้อมูลเชิงลึกของงาน
- ชื่องาน
- ระดับความสำคัญพร้อมเลจเบล
- รายละเอียดเต็ม
- วันที่และเวลาสร้างงาน

## 📊 User Journey (การไหลของผู้ใช้)

```
1. Start
   ↓
   เปิดแอปเจอ Dashboard (ลิสต์งาน)
   ↓
2. Add Task
   ↓
   กดปุ่ม Floating Action Button (+)
   ↓
   ไป Add Task Screen
   ↓
3. Validate & Save
   ↓
   กรอกชื่อ รายละเอียด ระดับความสำคัญ
   ↓
   กดบันทึก
   ↓
   ระบบ Validate ข้อมูล
   ↓
   ถ้า OK → เพิ่มงานใหม่ลงในลิสต์
   ↓
4. Reorder
   ↓
   ลากงานขึ้น/ลงเพื่อจัดลำดับความสำคัญ
   ↓
5. View Details
   ↓
   กดที่ชื่องานเพื่อดูรายละเอียด
   ↓
   ไป Detail Screen
   ↓
6. Delete
   ↓
   ปัดงานทิ้ง (Left/Right Dismiss)
   ↓
   ยืนยันการลบ
   ↓
   งานหายไปจากลิสต์
```

## 🏗️ โครงสร้างโปรเจกต์

```
lib/
├── main.dart                 # จุดเข้าของแอป
├── models/
│   └── task_model.dart       # โมเดล Task
└── screens/
    ├── dashboard_screen.dart # หน้าหลัก
    ├── add_task_screen.dart  # หน้าเพิ่มงาน
    └── detail_screen.dart    # หน้าดูรายละเอียด
```

## 🛠️ เทคโนโลยีที่ใช้

- **Framework**: Flutter 3.0+
- **Language**: Dart
- **UI Components**:
  - `ReorderableListView`: จัดลำดับรายการ
  - `Dismissible`: ลบด้วยการปัด
  - `Form` & `TextFormField`: ฟอร์มกรอกข้อมูล
  - `Material Design 3`

## 🚀 วิธีการติดตั้งและรัน

### ข้อกำหนดเบื้องต้น

- Flutter SDK 3.0 หรือสูงกว่า
- Dart SDK (มาพร้อมกับ Flutter)

### ขั้นตอนการติดตั้ง

1. **Clone/ดาวน์โหลดโปรเจกต์**

```bash
cd my_thesis_project
```

2. **ติดตั้ง Dependencies**

```bash
flutter pub get
```

3. **รันแอป**

```bash
flutter run
```

### รันบน Emulator เฉพาะ

```bash
# Android
flutter run -d emulator-5554

# iOS
flutter run -d simulator
```

## 📝 Validation Rules

### ชื่องาน

- ❌ ห้ามว่าง
- ✅ ต้องมีอย่างน้อย 1 ตัวอักษร

### รายละเอียด

- ❌ ห้ามว่าง
- ❌ น้อยกว่า 10 ตัวอักษร
- ✅ ต้องมีความยาว ≥ 10 ตัวอักษร

### ระดับความสำคัญ

- ❌ ห้ามว่าง
- ❌ ไม่ใช่ตัวเลข
- ❌ น้อยกว่า 1 หรือมากกว่า 10
- ✅ ต้องเป็นตัวเลข ในช่วง 1-10

## 🎨 Color Scheme

| ระดับ | สี        | ความหมาย |
| ----- | --------- | -------- |
| 1-3   | 🟢 Green  | ไม่ด่วน  |
| 4-6   | 🟡 Amber  | ปกติ     |
| 7-8   | 🟠 Orange | ด่วน     |
| 9-10  | 🔴 Red    | ด่วนมาก  |

## 📱 Responsive Design

แอปนี้ออกแบบมาให้ทำงานบน:

- 📱 Smartphone
- 📊 Tablet
- 🖥️ Desktop (เมื่อ Flutter for Web)

## 💾 Data Persistence (Optional Enhancement)

สำหรับเวอร์ชันในอนาคต สามารถเพิ่มได้:

- `shared_preferences` สำหรับข้อมูลง่ายๆ
- `sqflite` สำหรับ Local Database
- `firebase` สำหรับ Cloud Storage

## 🔧 Customization

### เปลี่ยนสีธีม

แก้ไขใน `lib/main.dart`:

```dart
theme: ThemeData(
  primarySwatch: Colors.blue,  // เปลี่ยนสีหลัก
  useMaterial3: true,
),
```

### เปลี่ยนข้อความ

ส่วนใหญ่เป็นภาษาไทย สามารถค้นหา `'` เพื่อปรับ

## 📄 ลิขสิทธิ์

โปรเจกต์นี้สร้างขึ้นเพื่อวัตถุประสงค์ทางการศึกษา

## 👨‍💻 ผู้พัฒนา

My Thesis/Project Log - Flutter Task Management Application
