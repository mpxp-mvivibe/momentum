# Momentum 🚀

**Momentum** is a personal macOS and mobile dashboard built with Flutter (Dart) designed to centralize daily information, productivity tasks, calendar events, weather updates, and quick launchers into a single minimalist screen.

---

## ✨ Features

- 🕒 **Real-Time Clock & Date**: Displays live time and formatted date with SF Pro / Inter typography.
- ☀️ **Weather Widget**: Fetches current weather and conditions dynamically via `wttr.in` for any configured city, with auto-refresh and weather condition icons.
- 📅 **Calendar Widget**: Shows upcoming events, room locations, and times, with a dialog to add new events.
- 📋 **Interactive Task List**: Add, complete, and delete tasks with persistent storage using `shared_preferences`.
- 🎓 **ÉcoleDirecte Portal Status**: Monitor homework and assignments due with status indicators.
- ⚙️ **Settings Modal**: Easily switch between Light and Dark themes, configure weather location, and inspect sync statuses.
- 🚀 **Quick Launcher Bar**:
  - **Terminal**: Direct native launching on macOS (`Process.run('open', ['-a', 'Terminal'])`) or scheme fallback.
  - **Hellcase**: Quick browser launcher for `https://hellcase.com`.
  - **ÉcoleDirecte**: Direct web portal shortcut.
  - **Full Weather**: Detailed web forecast.

---

## 🛠️ Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- macOS (for native desktop execution) or iOS/Android emulator

### Running the App

```bash
# Fetch dependencies
flutter pub get

# Run on macOS native
flutter run -d macos

# Run tests
flutter test
```
