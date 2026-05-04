# 🚀 Base Project - Flutter Template

A robust, professional, and scalable Flutter base project designed to kickstart your development with best practices and Clean Architecture.

---

## ✨ Features

- 🏗 **Architecture**: Feature-First + simplified Clean Architecture.
- 🛠 **State Management**: `flutter_bloc` (Cubit).
- 🌐 **Networking**: `Dio` with professional error handling and functional programming (`Either`).
- 💉 **DI**: `GetIt` for dependency injection.
- 📍 **Navigation**: `GoRouter` for centralized routing.
- 🌍 **Localization**: `EasyLocalization` (supports RTL/LTR).
- 📱 **Responsive**: `flutter_screenutil` for multi-device support.
- 🔥 **Firebase**: Pre-configured with Firebase Core, Messaging, and Firestore.
- 🎨 **Design System**: Centralized managers for colors, fonts, styles, and assets.

---

## 📚 Documentation

Explore our detailed guides to get started:

1.  **[🚀 Getting Started](docs/GETTING_STARTED.md)**: How to use this project as a template for your new app.
2.  **[🏗 Project Architecture](docs/ARCHITECTURE.md)**: Understanding the folder structure and core logic.
3.  **[🛠 Feature Guide](docs/FEATURE_GUIDE.md)**: How to add new features following our standards.
4.  **[🎨 UI Components](docs/UI_COMPONENTS.md)**: Explore pre-built widgets and UI helpers.

---

## 🚀 Quick Start

1.  Clone the repository.
2.  Run `flutter pub get`.
3.  Configure Firebase (see [Getting Started](docs/GETTING_STARTED.md)).
4.  Run the app!

---

## 💡 Pro Tips

- Always use `ScreenUtil` for sizes to ensure the UI is responsive.
- Register global singletons in `di.dart`.
- Use `AssetsManager` for image paths to avoid typos.

Happy Coding! 💻
