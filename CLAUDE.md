# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application named `record_log_app`. It's a cross-platform project supporting Android, iOS, web, Linux, macOS, and Windows. Currently, the project is at its initial template stage with a basic counter demo app.

## Development Environment

- **Flutter SDK**: Dart SDK ^3.9.2
- **Platforms**: Android, iOS, Web, Linux, macOS, Windows
- **Linting**: Uses `flutter_lints` package (^5.0.0) with rules defined in `analysis_options.yaml`
- **Recommended IDE**: Android Studio (Google's official IDE for Flutter)
- **State Management**: Riverpod (recommended for scalability and clean code)

### Android Studio Setup

Android Studio is the official recommended IDE for Flutter development. It provides:
- Comprehensive Flutter and Dart plugin support
- Advanced debugging tools
- Built-in Android emulator
- Visual layout editor
- Hot reload and hot restart
- Performance profiling tools

Install the Flutter and Dart plugins from Android Studio's plugin marketplace (Settings → Plugins).

### Riverpod Setup

Riverpod is the recommended state management solution for this project. To add Riverpod:

```bash
# Add dependencies to pubspec.yaml
flutter pub add flutter_riverpod
flutter pub add riverpod_annotation
flutter pub add dev:riverpod_generator
flutter pub add dev:build_runner
flutter pub add dev:custom_lint
flutter pub add dev:riverpod_lint

# Run code generation (when using generated providers)
dart run build_runner watch --delete-conflicting-outputs
```

Key Riverpod concepts:
- **Providers**: Define pieces of state or logic that can be accessed anywhere
- **ConsumerWidget**: Widgets that can read providers
- **Ref**: Reference object used to interact with providers
- **ProviderScope**: Root widget that enables Riverpod (wrap MaterialApp)

## Common Commands

### Running the Application
```bash
# Run on default device
flutter run

# Run on specific device
flutter devices  # List available devices
flutter run -d <device_id>

# Run in debug mode with hot reload enabled (default)
flutter run

# Run in release mode
flutter run --release
```

### Building
```bash
# Build APK for Android
flutter build apk

# Build app bundle for Android
flutter build appbundle

# Build for iOS
flutter build ios

# Build for web
flutter build web

# Build for macOS
flutter build macos

# Build for Linux
flutter build linux

# Build for Windows
flutter build windows
```

### Testing
```bash
# Run all tests
flutter test

# Run a single test file
flutter test test/widget_test.dart

# Run tests with coverage
flutter test --coverage
```

### Code Quality
```bash
# Analyze code for issues
flutter analyze

# Format code
flutter format lib/ test/

# Check formatting without making changes
flutter format --set-exit-if-changed lib/ test/
```

### Dependencies
```bash
# Install dependencies
flutter pub get

# Update dependencies
flutter pub upgrade

# Check for outdated dependencies
flutter pub outdated
```

### Development Tools
```bash
# Clean build artifacts
flutter clean

# Show doctor summary (environment setup)
flutter doctor

# Show detailed doctor report
flutter doctor -v
```

## Project Structure

- `lib/` - Main Dart source code
  - `main.dart` - Application entry point, contains MyApp and MyHomePage widgets
- `test/` - Test files
  - `widget_test.dart` - Widget tests for the main app
- `android/` - Android-specific native code and configuration
- `ios/` - iOS-specific native code and configuration
- `web/` - Web-specific files
- `linux/` - Linux-specific native code
- `macos/` - macOS-specific native code
- `windows/` - Windows-specific native code
- `pubspec.yaml` - Project dependencies and metadata
- `analysis_options.yaml` - Dart analyzer and linter configuration

## Architecture Notes

The current application follows standard Flutter architecture:
- **MyApp**: Root widget that sets up MaterialApp with theme configuration
- **MyHomePage**: Stateful widget demonstrating state management with a counter
- **State Management**: Currently uses basic `setState()` for local state

### Recommended Project Structure with Riverpod

When expanding this app with Riverpod, organize code as follows:

```
lib/
├── main.dart                    # App entry point with ProviderScope
├── models/                      # Data models and entities
│   └── *.dart
├── providers/                   # Riverpod providers
│   ├── *.dart                  # Provider definitions
│   └── *.g.dart                # Generated provider code
├── features/                    # Feature-based organization
│   └── feature_name/
│       ├── presentation/       # UI layer (screens, widgets)
│       ├── domain/            # Business logic
│       └── data/              # Data sources and repositories
├── shared/                      # Shared utilities and widgets
│   ├── widgets/               # Reusable widgets
│   └── utils/                 # Helper functions
└── services/                    # External services (API, storage, etc.)
```

### Riverpod Best Practices

1. **Wrap app with ProviderScope** in `main.dart`:
```dart
void main() {
  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}
```

2. **Use ConsumerWidget** instead of StatelessWidget when reading providers:
```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(myProvider);
    return Text('$value');
  }
}
```

3. **Use code generation** with `@riverpod` annotation for type safety:
```dart
@riverpod
class Counter extends _$Counter {
  @override
  int build() => 0;

  void increment() => state++;
}
```

4. **Separate providers by concern**:
- State providers in `lib/providers/`
- Repository providers in respective feature folders
- Service providers in `lib/services/`

5. **Use ref.read() for one-time reads** (e.g., in callbacks) and **ref.watch() for reactive updates**