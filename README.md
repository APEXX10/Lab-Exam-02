# AI Scan Calorie 📱

AI Scan Calorie เป็นแอปพลิเคชันอัจฉริยะที่ช่วยให้ผู้ใช้ติดตามการบริโภคอาหาร คำนวณแคลอรี่ และจัดการเป้าหมายสุขภาพ โดยใช้เทคโนโลยี AI ในการสแกนอาหารจากรูปภาพ

## ✨ คุณสมบัติหลัก

- 🔍 **AI Food Detection**: สแกนอาหารจากรูปภาพเพื่อตรวจจับและคำนวณแคลอรี่
- 📊 **Daily Calorie Tracking**: ติดตามแคลอรี่ที่บริโภคต่อวัน
- 🎯 **Personalized Goals**: คำนวณแคลอรี่ที่ควรบริโภคตามข้อมูลส่วนตัว
- 📈 **Progress Charts**: แสดงกราฟความก้าวหน้าในการลด/เพิ่มน้ำหนัก
- 🏃‍♂️ **Activity Levels**: ปรับตามระดับกิจกรรมประจำวัน
- 🎨 **Modern UI**: อินเทอร์เฟซที่ทันสมัยและใช้งานง่าย

## 🏗️ สถาปัตยกรรม (Clean Architecture)

โปรเจกต์นี้ใช้ **Clean Architecture** ซึ่งแบ่งออกเป็น 3 ชั้นหลัก:

### 📁 โครงสร้างโปรเจกต์

```
lib/
├── core/                 # Core utilities และ helper functions
├── data/                 # Data Layer - Implementations
│   ├── local/           # Local storage (SharedPreferences, SQLite)
│   ├── models/          # Data models
│   ├── repositories/    # Repository implementations
│   └── services/        # External services (API, AI detection)
├── domain/              # Domain Layer - Business Logic
│   ├── entities/        # Business entities
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Use cases / Business rules
└── presentation/        # Presentation Layer - UI
    ├── cubit/          # State management (Bloc/Cubit)
    ├── screens/        # UI Screens
    └── widgets/        # Reusable UI components
```

### 🔄 Flow ของข้อมูล

```
Presentation → Domain → Data → External Services
     ↑           ↑        ↑
     └───────────┴────────┘
```

## 🛠️ เทคโนโลยีที่ใช้

- **Framework**: Flutter
- **State Management**: Flutter Bloc/Cubit
- **Architecture**: Clean Architecture
- **AI/ML**: Google ML Kit (Food Detection)
- **Storage**: SharedPreferences, SQLite
- **Networking**: Dio HTTP Client
- **Charts**: FL Chart
- **Routing**: Auto Route

## 📋 ข้อกำหนดระบบ

- Flutter SDK: ^3.6.0
- Dart SDK: ^3.6.0
- Android Studio / VS Code
- Android SDK (สำหรับ Android development)
- Xcode (สำหรับ iOS development - Mac only)

## 🚀 การติดตั้งและรันโปรเจกต์

### 1. Clone Repository

```bash
git clone https://github.com/your-username/ai_scan_calorie.git
cd ai_scan_calorie
```

### 2. ติดตั้ง Dependencies

```bash
flutter pub get
```

### 3. Generate Code (สำหรับ json_serializable)

```bash
flutter pub run build_runner build
```

### 4. รันแอปพลิเคชัน

#### สำหรับ Android:
```bash
flutter run
```

#### สำหรับ iOS (Mac only):
```bash
flutter run --platform ios
```

#### สำหรับ Web:
```bash
flutter run -d chrome
```

### 5. Build สำหรับ Production

#### Android APK:
```bash
flutter build apk --release
```

#### iOS (Mac only):
```bash
flutter build ios --release
```

## � วิธีการคำนวณแคลอรี่

แอปพลิเคชันใช้สูตรทางวิทยาศาสตร์ในการคำนวณ:

### Basal Metabolic Rate (BMR)
ใช้ **Mifflin-St Jeor Equation**:
- **ชาย**: BMR = 88.362 + (13.397 × น้ำหนัก) + (4.799 × ส่วนสูง) - (5.677 × อายุ)
- **หญิง**: BMR = 447.593 + (9.247 × น้ำหนัก) + (3.098 × ส่วนสูง) - (4.330 × อายุ)

### Total Daily Energy Expenditure (TDEE)
BMR × Activity Multiplier:
- Sedentary (นั่งทำงาน): 1.2x
- Light (ออกกำลังเบาๆ): 1.375x
- Moderate (ออกกำลังปานกลาง): 1.55x
- Active (ออกกำลังหนัก): 1.725x
- Very Active (ออกกำลังมาก): 1.9x

### ปรับตามเป้าหมาย:
- **ลดน้ำหนัก**: TDEE × 0.8 (20% deficit)
- **เพิ่มกล้ามเนื้อ**: TDEE × 1.15 (15% surplus)
- **รักษาน้ำหนัก**: TDEE (ไม่ปรับ)

## 📱 การใช้งานแอปพลิเคชัน

1. **ตั้งค่าโปรไฟล์**: กรอกข้อมูลส่วนตัว (น้ำหนัก, ส่วนสูง, อายุ, เพศ, ระดับกิจกรรม)
2. **คำนวณเป้าหมาย**: แอปจะคำนวณแคลอรี่ที่ควรบริโภคต่อวัน
3. **สแกนอาหาร**: ถ่ายรูปอาหารเพื่อให้ AI วิเคราะห์และคำนวณแคลอรี่
4. **ติดตามความก้าวหน้า**: ดูสถิติและกราฟการบริโภคอาหาร

## 🔧 การปรับแต่ง

### เพิ่มอาหารใหม่:
- ไปที่ `lib/data/models/food_item.dart` เพื่อดูโมเดลข้อมูล
- เพิ่ม logic ใน `lib/domain/usecases/` สำหรับ business rules ใหม่

### ปรับแต่ง UI:
- Screens: `lib/presentation/screens/`
- Widgets: `lib/presentation/widgets/`
- Themes: `lib/main.dart`

### เพิ่ม API ใหม่:
- Services: `lib/data/services/`
- Repository interfaces: `lib/domain/repositories/`

## 📊 Dependencies หลัก

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_bloc: ^8.1.6

  # AI & ML
  google_ml_kit: ^0.18.0

  # Networking
  dio: ^5.4.0

  # Storage
  shared_preferences: ^2.3.4
  sqflite: ^2.3.0

  # UI Components
  fl_chart: ^0.70.0
  percent_indicator: ^4.2.4

  # Code Generation
  json_annotation: ^4.9.0
  json_serializable: ^6.9.2
  build_runner: ^2.4.14

  # Navigation
  auto_route: ^7.8.4

  # Dependency Injection
  get_it: ^7.6.0
```

