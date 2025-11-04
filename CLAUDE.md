# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application named `record_log_app`. It's a cross-platform project supporting Android, iOS, web, Linux, macOS, and Windows. The project follows **Feature-First + Clean Architecture (MVVM)** pattern with Riverpod 3.0 for state management and dependency injection.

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

### Code Generation
```bash
# Watch mode (automatically regenerates on file changes)
dart run build_runner watch --delete-conflicting-outputs

# One-time generation
dart run build_runner build --delete-conflicting-outputs
```

## Project Structure

```
lib/
├── main.dart                    # App entry point with ProviderScope
├── core/                        # Core/shared application code
│   ├── constants/              # App-wide constants
│   │   └── app_constants.dart
│   ├── theme/                  # App theme configuration
│   │   └── app_theme.dart
│   ├── errors/                 # Error handling
│   └── utils/                  # Utility functions
├── features/                    # Feature modules (Feature-First)
│   └── counter/                # Example: Counter feature
│       ├── data/               # Data layer
│       │   ├── models/        # DTOs with JSON serialization
│       │   ├── repositories/  # Repository implementations
│       │   └── datasources/   # Data sources (API, local DB)
│       ├── domain/             # Domain/Business logic layer
│       │   ├── entities/      # Business entities
│       │   ├── repositories/  # Repository interfaces
│       │   └── usecases/      # Use cases (business operations)
│       └── presentation/       # Presentation layer (MVVM)
│           ├── pages/         # Pages/Screens (View)
│           ├── widgets/       # Reusable UI components
│           └── providers/     # ViewModels (Riverpod)
└── shared/                     # Shared across features
    ├── widgets/               # Reusable widgets
    └── extensions/            # Extension methods

test/                           # Test files
android/                        # Android platform code
ios/                            # iOS platform code
web/                            # Web platform code
linux/                          # Linux platform code
macos/                          # macOS platform code
windows/                        # Windows platform code
pubspec.yaml                    # Dependencies
analysis_options.yaml           # Linter configuration
```

## Architecture: Feature-First + Clean Architecture (MVVM)

This project follows a **Feature-First** approach combined with **Clean Architecture** principles and **MVVM** pattern.

### Clean Architecture Layers

Each feature is organized into three layers:

#### 1. Domain Layer (Business Logic)
The innermost layer, containing business logic and entities. **No dependencies on other layers.**

- **Entities**: Pure Dart classes representing business models (using Freezed)
- **Repositories (Abstract)**: Interfaces defining data operations
- **Use Cases**: Single-responsibility classes for business operations

Example:
```dart
// domain/entities/counter_entity.dart
@freezed
class CounterEntity with _$CounterEntity {
  const factory CounterEntity({required int value}) = _CounterEntity;
}

// domain/repositories/counter_repository.dart
abstract class CounterRepository {
  Future<CounterEntity> getCounter();
  Future<CounterEntity> increment();
}

// domain/usecases/increment_counter_usecase.dart
class IncrementCounterUseCase {
  final CounterRepository _repository;
  IncrementCounterUseCase(this._repository);

  Future<CounterEntity> call() => _repository.increment();
}
```

#### 2. Data Layer (Data Access)
Implements data operations defined in the domain layer.

- **Models**: DTOs with JSON serialization (using Freezed + json_serializable)
- **Repositories (Implementation)**: Concrete implementations of domain repositories
- **Data Sources**: Handle actual data fetching (API, local storage, etc.)

Example:
```dart
// data/models/counter_model.dart
@freezed
class CounterModel with _$CounterModel {
  const factory CounterModel({required int value}) = _CounterModel;
  factory CounterModel.fromJson(Map<String, dynamic> json) => _$CounterModelFromJson(json);

  CounterEntity toEntity() => CounterEntity(value: value);
}

// data/datasources/counter_local_datasource.dart
class CounterLocalDataSourceImpl {
  Future<CounterModel> getCounter();
  Future<CounterModel> saveCounter(CounterModel counter);
}

// data/repositories/counter_repository_impl.dart
class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource _dataSource;
  // Implements domain repository interface
}
```

#### 3. Presentation Layer (UI + MVVM)
Handles UI and user interactions using the MVVM pattern.

- **Pages**: Screen widgets (View in MVVM)
- **Widgets**: Reusable UI components
- **Providers**: ViewModels managing UI state (using Riverpod)

Example:
```dart
// presentation/providers/counter_providers.dart
@riverpod
class CounterViewModel extends _$CounterViewModel {
  @override
  Future<CounterEntity> build() async {
    final getCounterUseCase = ref.read(getCounterUseCaseProvider);
    return await getCounterUseCase();
  }

  Future<void> increment() async {
    state = const AsyncLoading();
    final incrementUseCase = ref.read(incrementCounterUseCaseProvider);
    state = await AsyncValue.guard(() async {
      return await incrementUseCase();
    });
  }
}

// presentation/pages/counter_page.dart
class CounterPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterViewModelProvider);
    return counterState.when(
      data: (counter) => CounterDisplay(value: counter.value),
      loading: () => CircularProgressIndicator(),
      error: (error, stack) => ErrorWidget(error),
    );
  }
}
```

### Dependency Flow

```
Presentation Layer (UI/ViewModel)
        ↓ depends on
    Domain Layer (Use Cases/Entities)
        ↓ depends on (interfaces only)
    Data Layer (Repositories/Data Sources)
```

**Key Principle**: Dependencies point inward. The domain layer has no dependencies on other layers.

### Dependency Injection with Riverpod

All dependencies are managed through Riverpod providers:

```dart
// Providers for DI
@Riverpod(keepAlive: true)
CounterLocalDataSource counterLocalDataSource(Ref ref) { }

@Riverpod(keepAlive: true)
CounterRepository counterRepository(Ref ref) {
  final dataSource = ref.watch(counterLocalDataSourceProvider);
  return CounterRepositoryImpl(dataSource);
}

@riverpod
IncrementCounterUseCase incrementCounterUseCase(Ref ref) {
  final repository = ref.watch(counterRepositoryProvider);
  return IncrementCounterUseCase(repository);
}
```

### Adding a New Feature

1. Create feature directory structure:
```bash
mkdir -p lib/features/new_feature/{data/{models,repositories,datasources},domain/{entities,repositories,usecases},presentation/{pages,widgets,providers}}
```

2. Implement layers in order:
   - **Domain first**: Entities → Repository interfaces → Use cases
   - **Data second**: Models → Data sources → Repository implementations
   - **Presentation last**: Providers (ViewModels) → Widgets → Pages

3. Wire dependencies in providers file

4. Run code generation:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Best Practices

- **Use Freezed** for all data classes (entities and models)
- **One use case = one business operation**
- **ViewModels** handle all UI logic and state
- **Pages/Widgets** are kept as simple as possible (just UI)
- **Repository interfaces** in domain, implementations in data
- **Test each layer independently** (unit tests for domain/data, widget tests for presentation)