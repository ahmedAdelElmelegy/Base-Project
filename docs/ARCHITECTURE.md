# 🏗 Project Architecture

This project follows a **Feature-First Clean Architecture** approach. This ensures scalability, maintainability, and clear separation of concerns.

---

## 📂 Folder Structure

The core logic resides in the `lib/` directory, divided into three main pillars:

### 1. `app/` (Core Configuration)
Contains global application logic and configurations that don't belong to a specific feature.
- `app.dart`: The root widget (`MyApp`) that configures `MaterialApp`, `GoRouter`, and `EasyLocalization`.
- `di.dart`: Dependency Injection setup using `GetIt`.
- `app_prefs.dart`: Wrapper for `SharedPreferences` to handle local storage (tokens, settings).
- `app_constants.dart`: Global constants like API base URLs and durations.
- `app_functions.dart`: Global utility functions.

### 2. `common/` (Shared Resources)
Reusable resources, widgets, and utilities shared across all features.
- `network/`: 
  - `dio_helper.dart`: Wrapper for `Dio` with interceptors and common logic.
  - `either.dart`: Functional error handling using the `Either` pattern.
  - `end_points.dart`: Centralized API endpoints.
  - `error_handler.dart`: Mapping API errors to user-friendly messages.
- `resources/`: 
  - `color_manager.dart`, `font_manager.dart`, `styles_manager.dart`: UI Design System.
  - `assets_manager.dart`: Centralized paths for images, icons, and animations.
  - `app_router.dart`: Centralized navigation using `GoRouter`.
  - `strings_manager.dart`: Key-based strings for localization.
- `widgets/`: Common UI components like custom buttons, text fields, and loaders.

### 3. `featuers/` (Business Logic)
Each feature is encapsulated in its own directory. A typical feature structure:
- `view/`: UI layer (Screens and feature-specific widgets).
- `cubit/`: State management layer using `flutter_bloc`.
- `models/`: Data models specific to this feature.

---

## 🛠 Core Technologies

### State Management
We use [flutter_bloc](https://pub.dev/packages/flutter_bloc). 
- **Cubit** is preferred for simple state transitions.
- **Bloc** is used for more complex event-based logic.

### Networking
We use [Dio](https://pub.dev/packages/dio) for HTTP requests.
- All requests return an `Either<Failure, T>` to ensure error handling is explicit and safe.
- `Failure` contains the error message and status code.

### Dependency Injection
We use [GetIt](https://pub.dev/packages/get_it).
- Singletons and factories are registered in `lib/app/di.dart`.
- This decouples classes from their dependencies, making the code easier to test.

### Navigation
We use [GoRouter](https://pub.dev/packages/go_router).
- Routes are defined centrally in `lib/common/resources/app_router.dart`.
- Supports nested navigation and deep linking.

### Localization
We use [EasyLocalization](https://pub.dev/packages/easy_localization).
- Translations are stored in `assets/translations/` as JSON files.
- Supports RTL/LTR switching seamlessly.

### Responsive Design
We use [flutter_screenutil](https://pub.dev/packages/flutter_screenutil).
- Ensures that dimensions, fonts, and spacing scale correctly across different screen sizes.
- Always use `.sp` for fonts, `.h` for heights, and `.w` for widths.
