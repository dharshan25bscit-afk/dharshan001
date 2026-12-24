# SHIELDA — Cyber Safety & Legal Awareness App

A modern, offline-first **Flutter** mobile application built with Material 3 and a professional **blue and white** theme (with optional dark mode).

## Features

- **Home Dashboard** — Hero banner, learning progress bar, best quiz score, quick actions, daily cyber safety tip, and featured awareness topics.
- **Awareness Topics (Searchable & Filterable)** — 6 core topics covering Phishing & Scams, Online Financial Fraud, Identity Theft & Impersonation, Harassment & Cyberbullying, Account Hacking & Privacy, and Digital Evidence & Reporting.
- **Topic Detail View** — Plain-language explanations, real-world examples (with warning signs and lawful next steps), numbered lawful action steps, "what to avoid" guidance, legal awareness notes, bookmark toggle, and "Mark as Read" progress tracking.
- **Interactive Knowledge Check (Quiz)** — 10 scenario-based questions filterable by topic, with instant feedback, educational explanations, progress bar, and saved best score.
- **Quick Reference Handbook** — Offline tabbed guide containing:
  - Interactive **Emergency Action Steps** checklist
  - Searchable **Key Terms & Legal Glossary**
  - **Official Helplines & Reporting Channels** with copy-to-clipboard support
- **Responsive Navigation** — Bottom `NavigationBar` on phones and `NavigationRail` on tablets/desktop/web.
- **Offline Persistence** — Saves completed topics, bookmarks, checklist state, best quiz score, and theme preference locally via `shared_preferences`.

## Running & Building on Your Machine

> **Note:** During project generation, the `flutter` CLI was not found on PATH (though Android SDK is present at `C:\Users\dhars\AppData\Local\Android\Sdk` and Java is installed). Install the Flutter SDK first from [https://docs.flutter.dev/get-started/install/windows](https://docs.flutter.dev/get-started/install/windows) and add `flutter\bin` to your `PATH`.

Once Flutter is installed, run from this folder (`Common-Template/Source-Code`):

```powershell
# Generate platform files (android/) if not yet created
flutter create . --project-name shielda --org com.example.shielda --platforms=android,web

# Fetch dependencies
flutter pub get

# Verify code and run tests
flutter analyze
flutter test

# Preview on Chrome (web)
flutter run -d chrome --web-port=8080

# Run on a connected Android device or emulator
flutter run

# Build a release APK to install on Android mobile
flutter build apk --release
```

The compiled Android APK will be created at:
`build/app/outputs/flutter-apk/app-release.apk`
