# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application named `record_log_app`. It's a cross-platform project supporting Android, iOS, web, Linux, macOS, and Windows. Currently, the project is at its initial template stage with a basic counter demo app.

## Development Environment

- **Flutter SDK**: Dart SDK ^3.9.2
- **Platforms**: Android, iOS, Web, Linux, macOS, Windows
- **Linting**: Uses `flutter_lints` package (^5.0.0) with rules defined in `analysis_options.yaml`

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

When expanding this app, consider organizing code into:
- `lib/models/` - Data models
- `lib/screens/` or `lib/pages/` - Screen/page widgets
- `lib/widgets/` - Reusable widget components
- `lib/services/` - Business logic and API services
- `lib/utils/` - Helper functions and utilities