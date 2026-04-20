# 🚀 Base Project Guide | دليل المشروع الأساسي

Welcome to the **Base Project**! This project is designed to be a robust foundation for all your Flutter applications. It follows a **Feature-First** architecture with a simplified **Clean Architecture** approach.

---

## 🌍 Language / اللغة
- [English](#-english-guide)
- [العربية](#-الدليل-باللغة-العربية)

---

## 🇬🇧 English Guide

### 📂 Folder Structure
The project is organized into three main directories inside `lib/`:

1.  **`app/`**: Core application logic and configuration.
    - `app.dart`: The root widget (`MyApp`).
    - `di.dart`: Dependency Injection setup using `GetIt`.
    - `app_prefs.dart`: Manages `SharedPreferences` (token, language, onboarding state).
    - `app_constants.dart`: Global constants like `baseUrl`.
2.  **`common/`**: Shared resources and utilities.
    - `network/`: API handling using `Dio`, `DioHelper`, `ErrorHandler`, and `Either` for functional error handling.
    - `resources/`: Theme, Colors, Fonts, Assets, Strings, and Router management.
    - `widgets/`: Reusable components (buttons, text fields, etc.).
    - `base/`: Base classes for models and states.
3.  **`featuers/`**: Feature-specific logic (e.g., auth, home, profile). Each feature typically contains:
    - `view/`: Screens and widgets.
    - `cubit/`: State management using `flutter_bloc`.
    - `models/`: Data models specific to the feature.

### 🛠 Core Technologies
- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **Networking**: [dio](https://pub.dev/packages/dio) & [pretty_dio_logger](https://pub.dev/packages/pretty_dio_logger)
- **Dependency Injection**: [get_it](https://pub.dev/packages/get_it)
- **Navigation**: [go_router](https://pub.dev/packages/go_router)
- **Localization**: [easy_localization](https://pub.dev/packages/easy_localization)
- **Responsive UI**: [flutter_screenutil](https://pub.dev/packages/flutter_screenutil)
- **Local Storage**: [shared_preferences](https://pub.dev/packages/shared_preferences)

### 🚀 Getting Started

#### 1. Initialization
The app is initialized in `main.dart`. It sets up Firebase, Localization, Dio, and Dependency Injection.

#### 2. Adding a New Feature
1. Create a new folder under `lib/featuers/`.
2. Structure it with `view`, `cubit`, and `models`.
3. Add the screen to `lib/common/resources/app_router.dart`.
4. If the feature needs a global Cubit, register it in `lib/app/di.dart`.

#### 3. Handling API Calls
Use `DioHelper` from `common/network/`. It returns an `Either<Failure, T>` which helps in handling errors gracefully.
```dart
final response = await DioHelper.getData(
  url: EndPoints.someEndpoint,
  fromJson: (json) => MyModel.fromJson(json),
);

response.fold(
  (failure) => print(failure.message),
  (data) => print(data),
);
```

#### 4. Managing Assets
Add your files to the `assets/` folder and register them in `lib/common/resources/assets_manager.dart` to access them via constants.

---

## 🇪🇬 الدليل باللغة العربية

### 📂 هيكل المجلدات
ينقسم المشروع إلى ثلاثة مجلدات رئيسية داخل `lib/`:

1.  **`app/`**: يحتوي على الإعدادات الأساسية للتطبيق.
    - `di.dart`: إعداد (Dependency Injection) باستخدام مكتبة `GetIt`.
    - `app_prefs.dart`: إدارة التخزين المحلي (التوكن، اللغة، حالة التعريف بالتطبيق).
2.  **`common/`**: الموارد والمكونات المشتركة.
    - `network/`: التعامل مع الـ API باستخدام `DioHelper`.
    - `resources/`: إدارة الألوان، الخطوط، الصور، المسارات (Routing)، والنصوص.
    - `widgets/`: العناصر البرمجية (Widgets) التي تتكرر في أكثر من مكان.
3.  **`featuers/`**: يحتوي على مميزات التطبيق (Features). كل ميزة تحتوي على:
    - `view`: الواجهات.
    - `cubit`: إدارة الحالة.
    - `models`: نماذج البيانات.

### 🛠 التقنيات المستخدمة
- **إدارة الحالة**: `flutter_bloc`.
- **الشبكات (API)**: `dio`.
- **حقن التبعيات**: `get_it`.
- **التنقل بين الشاشات**: `go_router`.
- **الترجمة**: `easy_localization`.

### 🚀 كيف تبدأ؟

#### 1. إضافة ميزة جديدة (Feature)
- قم بإنشاء مجلد جديد داخل `lib/featuers/`.
- قسمه إلى `view`, `cubit`, `models`.
- أضف الشاشة الجديدة في ملف `lib/common/resources/app_router.dart`.

#### 2. التعامل مع الـ API
استخدم `DioHelper` للقيام بالطلبات. يعيد لك دائماً إما فشل (`Failure`) أو بيانات ناجحة (`Data`).

#### 3. إدارة الألوان والنصوص
- قم بتعديل `lib/common/resources/color_manager.dart` لإضافة ألوانك.
- قم بتعديل `lib/common/resources/strings_manager.dart` لإضافة النصوص.

---

## 💡 Pro Tips
- Always use `ScreenUtil` for sizes to ensure the UI is responsive.
- Register global singletons in `di.dart`.
- Use `AssetsManager` for image paths to avoid typos.

Happy Coding! 💻
