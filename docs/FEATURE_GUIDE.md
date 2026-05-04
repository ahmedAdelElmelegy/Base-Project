# 🛠 Feature Development Guide

This guide explains how to add a new feature to the project while maintaining architectural consistency.

---

## Step 1: Create the Folder Structure
Navigate to `lib/featuers/` and create a new directory for your feature (e.g., `profile_settings`). Inside it, create the following folders:
- `cubit/`
- `models/`
- `view/`

## Step 2: Define the Data Model
Create your model in `models/your_feature_model.dart`. We recommend using `Equatable` for easy comparisons.

```dart
import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;

  const UserProfile({required this.id, required this.name});

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(id: json['id'], name: json['name']);
  }

  @override
  List<Object?> get props => [id, name];
}
```

## Step 3: Implement the State Management (Cubit)
Create `cubit/your_feature_cubit.dart` and `cubit/your_feature_state.dart`.

### Example State:
```dart
abstract class ProfileState {}
class ProfileInitial extends ProfileState {}
class ProfileLoading extends ProfileState {}
class ProfileSuccess extends ProfileState {
  final UserProfile data;
  ProfileSuccess(this.data);
}
class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}
```

### Example Cubit:
```dart
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  Future<void> getProfile() async {
    emit(ProfileLoading());
    final result = await DioHelper.getData(
      url: EndPoints.profile,
      fromJson: (json) => UserProfile.fromJson(json),
    );

    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (data) => emit(ProfileSuccess(data)),
    );
  }
}
```

## Step 4: Register Dependencies
If your Cubit needs to be available globally or via Dependency Injection, add it to `lib/app/di.dart`.

```dart
// Inside di.dart
instance.registerFactory<ProfileCubit>(() => ProfileCubit());
```

## Step 5: Build the View
Create your screens in `view/`. Use `BlocProvider` to provide the Cubit and `BlocBuilder` to react to state changes.

```dart
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => instance<ProfileCubit>()..getProfile(),
      child: Scaffold(
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) return Center(child: CircularProgressIndicator());
            if (state is ProfileSuccess) return Text(state.data.name);
            return SizedBox();
          },
        ),
      ),
    );
  }
}
```

## Step 6: Add to Router
Register your new screen in `lib/common/resources/app_router.dart`.

```dart
GoRoute(
  path: '/profile',
  builder: (context, state) => const ProfileScreen(),
),
```

---

## ✅ Best Practices
- **Use ScreenUtil**: Use `.h`, `.w`, and `.sp` for all dimensions.
- **Localization**: Never hardcode strings. Add them to `strings_manager.dart` and the translation JSON files.
- **Error Handling**: Always use the `result.fold` pattern when dealing with API calls.
