import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:record_log_app/features/counter/data/datasources/counter_local_datasource.dart';
import 'package:record_log_app/features/counter/data/repositories/counter_repository_impl.dart';
import 'package:record_log_app/features/counter/domain/entities/counter_entity.dart';
import 'package:record_log_app/features/counter/domain/repositories/counter_repository.dart';
import 'package:record_log_app/features/counter/domain/usecases/get_counter_usecase.dart';
import 'package:record_log_app/features/counter/domain/usecases/increment_counter_usecase.dart';

part 'counter_providers.g.dart';

// ============================================================================
// Dependency Injection Providers
// ============================================================================

/// Provides SharedPreferences instance
@Riverpod(keepAlive: true)
Future<SharedPreferences> sharedPreferences(Ref ref) async {
  return await SharedPreferences.getInstance();
}

/// Provides CounterLocalDataSource
@Riverpod(keepAlive: true)
Future<CounterLocalDataSource> counterLocalDataSource(Ref ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return CounterLocalDataSourceImpl(prefs);
}

/// Provides CounterRepository
@Riverpod(keepAlive: true)
Future<CounterRepository> counterRepository(Ref ref) async {
  final dataSource = await ref.watch(counterLocalDataSourceProvider.future);
  return CounterRepositoryImpl(dataSource);
}

/// Provides GetCounterUseCase
@riverpod
Future<GetCounterUseCase> getCounterUseCase(Ref ref) async {
  final repository = await ref.watch(counterRepositoryProvider.future);
  return GetCounterUseCase(repository);
}

/// Provides IncrementCounterUseCase
@riverpod
Future<IncrementCounterUseCase> incrementCounterUseCase(Ref ref) async {
  final repository = await ref.watch(counterRepositoryProvider.future);
  return IncrementCounterUseCase(repository);
}

// ============================================================================
// ViewModel / State Provider
// ============================================================================

/// Counter ViewModel
///
/// This is the ViewModel in MVVM pattern. It manages the UI state and
/// handles user interactions by calling appropriate use cases.
@riverpod
class CounterViewModel extends _$CounterViewModel {
  @override
  Future<CounterEntity> build() async {
    // Load initial counter value
    final getCounterUseCase = await ref.read(getCounterUseCaseProvider.future);
    return await getCounterUseCase();
  }

  /// Increment the counter
  Future<void> increment() async {
    // Show loading state
    state = const AsyncLoading();

    // Execute use case
    final incrementUseCase = await ref.read(incrementCounterUseCaseProvider.future);
    state = await AsyncValue.guard(() async {
      return await incrementUseCase();
    });
  }
}