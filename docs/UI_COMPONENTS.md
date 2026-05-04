# 🎨 UI Components

This project includes a set of pre-built, styled UI components to ensure consistency across the application.

---

## 📸 Image Picker Bottom Sheet

A professional bottom sheet that allows users to pick an image from their Camera or Gallery.

### How to Use

You can trigger this bottom sheet from anywhere using the `AppFunctions` helper:

```dart
final XFile? image = await AppFunctions.showImagePickerBottomSheet(context);

if (image != null) {
  // Handle the picked image
  print("Image picked: ${image.path}");
}
```

### Components
- **Widget**: `DefaultImagePickerBottomSheet` (in `lib/common/widgets/`)
- **Helper**: `AppFunctions.showImagePickerBottomSheet(context)`

---

## 🔘 Default Button

A standardized button widget used throughout the app.

```dart
DefaultButtonWidget(
  onPressed: () => print("Clicked"),
  text: "Click Me",
  color: ColorManager.primary,
  textColor: ColorManager.white,
)
```

---

## 📝 Default Form Field

A standardized text input field with validation and consistent styling.

```dart
DefaultFormField(
  controller: myController,
  label: "Email",
  hint: "Enter your email",
  type: TextInputType.emailAddress,
  validator: (value) => value!.isEmpty ? "Required" : null,
)
```

---

## 💡 Best Practices
- **Never hardcode dimensions**: Use `ScreenUtil` (`.h`, `.w`, `.sp`).
- **Use Theme Colors**: Always use `ColorManager` to ensure consistency.
- **Localization**: Use `.tr()` on all strings.
