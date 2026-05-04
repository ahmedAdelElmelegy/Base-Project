# 🚀 Getting Started with Base Project

This guide will walk you through the steps to use this base project as a foundation for your new Flutter application.

---

## 1. 📋 Clone and Initialize

1.  **Copy the Project**: Copy the entire contents of this project to your new project directory.
2.  **Clean Dependencies**:
    ```bash
    flutter clean
    flutter pub get
    ```

## 2. 📛 Rename the Project

To change the package name (e.g., from `com.example.base_project` to `com.yourcompany.newapp`):

### Automated Way (Recommended)
Use the [change_app_package_name](https://pub.dev/packages/change_app_package_name) package:
1. Add it to `dev_dependencies` in `pubspec.yaml`.
2. Run:
   ```bash
   flutter pub run change_app_package_name:main com.yourcompany.newapp
   ```

### Manual Way
If you prefer manual renaming, ensure you update:
- `pubspec.yaml` (`name` field).
- `android/app/build.gradle` (`applicationId`).
- `ios/Runner/Info.plist` (`CFBundleIdentifier`).
- All import statements in `lib/` (search and replace `package:base_project/` with `package:your_new_name/`).

## 3. 🔥 Firebase Configuration

The base project is pre-configured with Firebase. To set it up for your new app:

1.  Create a new project in the [Firebase Console](https://console.firebase.google.com/).
2.  Add Android and iOS apps to the Firebase project.
3.  Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS).
4.  Replace the existing files in:
    - `android/app/google-services.json`
    - `ios/Runner/GoogleService-Info.plist`
5.  Run `flutterfire configure` if you have the FlutterFire CLI installed to update `lib/firebase_options.dart`.

## 🎨 4. Update Branding

### Colors & Theme
Modify the following files in `lib/common/resources/`:
- `color_manager.dart`: Update primary, secondary, and accent colors.
- `theme_manager.dart`: Adjust global theme settings (light/dark mode).

### Fonts
1.  Add your `.ttf` files to `assets/fonts/`.
2.  Update `pubspec.yaml` under the `fonts:` section.
3.  Update `lib/common/resources/font_manager.dart`.

### Icons & Splash Screen
1.  **App Icon**: Use the [flutter_launcher_icons](https://pub.dev/packages/flutter_launcher_icons) package.
2.  **Splash Screen**: Update `lib/featuers/splash/` and adjust the duration in `lib/app/app_constants.dart`.

## 🌐 5. API Configuration

Update the `baseUrl` in `lib/app/app_constants.dart`:
```dart
class AppConstants {
  static const String baseUrl = 'https://api.yourdomain.com/v1';
}
```

## 🏗 6. Next Steps

Now that your project is set up, you can start adding features. See the [Feature Guide](FEATURE_GUIDE.md) for more details.
