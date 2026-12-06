# HabitPulse — Flutter Capstone Mobile Application

A complete, modular Flutter application built to satisfy all 28 peer-graded capstone deliverables, organized so every rubric file link maps directly to a dedicated file in the repository.

## Project Structure

```text
flutter_capstone_app/
├── README.md
├── USER_STORIES.md                        # Task 2: All 9 User Stories
├── pubspec.yaml                           # Dependencies (http, shared_preferences, flutter_local_notifications)
└── lib/
    ├── main.dart                          # App entry point & state initialization
    ├── models/
    │   └── habit_item.dart                # Data model for habits & API items
    ├── services/
    │   ├── storage_service.dart           # Task 16: Local Storage (SharedPreferences)
    │   ├── api_service.dart               # Task 19: External REST API Integration
    │   └── notification_service.dart      # Task 26: Local Notifications Setup & Trigger
    ├── widgets/
    │   └── settings_menu.dart             # Task 21: Settings Menu / Drawer Navigation
    └── screens/
        ├── signup_screen.dart             # Task 5: Sign-Up Screen & Validation Errors
        ├── login_screen.dart              # Task 8: Login Screen & Validation Errors
        ├── home_screen.dart               # Task 11: Home Screen with App Header Logo & Persistence
        ├── detail_screen.dart             # Task 13: Detail Screen with Item Information
        ├── api_explore_screen.dart        # Task 19/20: External API Data Display
        ├── settings_screen.dart           # Task 24: Settings Screen (Profile & Preferences)
        └── notifications_screen.dart      # Task 26/27/28: Notification Configuration & Test Trigger
```

## Rubric File Mapping

| Task | Deliverable | Repository File Path |
| :--- | :--- | :--- |
| **Task 2** | 9 User Stories Markdown | `USER_STORIES.md` |
| **Task 5** | Sign-Up Implementation | `lib/screens/signup_screen.dart` |
| **Task 8** | Login Implementation | `lib/screens/login_screen.dart` |
| **Task 11** | Home Screen Implementation | `lib/screens/home_screen.dart` |
| **Task 13** | Detail Screen Implementation | `lib/screens/detail_screen.dart` |
| **Task 16** | Local Storage Implementation | `lib/services/storage_service.dart` |
| **Task 19** | API Integration Implementation | `lib/services/api_service.dart` & `lib/screens/api_explore_screen.dart` |
| **Task 21** | Settings Menu Implementation | `lib/widgets/settings_menu.dart` |
| **Task 24** | Settings Screen Implementation | `lib/screens/settings_screen.dart` |
| **Task 26** | Notifications Implementation | `lib/services/notification_service.dart` & `lib/screens/notifications_screen.dart` |

## Getting Started

1. Ensure Flutter SDK (`>=3.0.0`) is installed.
2. Run `flutter pub get` to install dependencies (`http`, `shared_preferences`, `flutter_local_notifications`).
3. Run `flutter run` on an Android emulator, iOS simulator, or Chrome.
