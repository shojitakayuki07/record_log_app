// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$sharedPreferencesHash() => r'd22b545aefe95500327f9dce52c645d746349271';

/// Provides SharedPreferences instance
///
/// Copied from [sharedPreferences].
@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = FutureProvider<SharedPreferences>.internal(
  sharedPreferences,
  name: r'sharedPreferencesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$sharedPreferencesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SharedPreferencesRef = FutureProviderRef<SharedPreferences>;
String _$counterLocalDataSourceHash() =>
    r'085364a1ec075f03d4be9ca6938b6c3d36500cba';

/// Provides CounterLocalDataSource
///
/// Copied from [counterLocalDataSource].
@ProviderFor(counterLocalDataSource)
final counterLocalDataSourceProvider =
    FutureProvider<CounterLocalDataSource>.internal(
      counterLocalDataSource,
      name: r'counterLocalDataSourceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$counterLocalDataSourceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CounterLocalDataSourceRef = FutureProviderRef<CounterLocalDataSource>;
String _$counterRepositoryHash() => r'694ed392254583d26732dffe2dc1058baf7df7e6';

/// Provides CounterRepository
///
/// Copied from [counterRepository].
@ProviderFor(counterRepository)
final counterRepositoryProvider = FutureProvider<CounterRepository>.internal(
  counterRepository,
  name: r'counterRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$counterRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CounterRepositoryRef = FutureProviderRef<CounterRepository>;
String _$getCounterUseCaseHash() => r'da179217fff2c75fd2140fea5bf8b95abc039c36';

/// Provides GetCounterUseCase
///
/// Copied from [getCounterUseCase].
@ProviderFor(getCounterUseCase)
final getCounterUseCaseProvider =
    AutoDisposeFutureProvider<GetCounterUseCase>.internal(
      getCounterUseCase,
      name: r'getCounterUseCaseProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$getCounterUseCaseHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetCounterUseCaseRef = AutoDisposeFutureProviderRef<GetCounterUseCase>;
String _$incrementCounterUseCaseHash() =>
    r'50a930e76414035c31902784380e4d58adbe6bc7';

/// Provides IncrementCounterUseCase
///
/// Copied from [incrementCounterUseCase].
@ProviderFor(incrementCounterUseCase)
final incrementCounterUseCaseProvider =
    AutoDisposeFutureProvider<IncrementCounterUseCase>.internal(
      incrementCounterUseCase,
      name: r'incrementCounterUseCaseProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$incrementCounterUseCaseHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IncrementCounterUseCaseRef =
    AutoDisposeFutureProviderRef<IncrementCounterUseCase>;
String _$counterViewModelHash() => r'5fb668db7f89e5e3eafacaa1024c9fcd508fdd38';

/// Counter ViewModel
///
/// This is the ViewModel in MVVM pattern. It manages the UI state and
/// handles user interactions by calling appropriate use cases.
///
/// Copied from [CounterViewModel].
@ProviderFor(CounterViewModel)
final counterViewModelProvider =
    AutoDisposeAsyncNotifierProvider<CounterViewModel, CounterEntity>.internal(
      CounterViewModel.new,
      name: r'counterViewModelProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$counterViewModelHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CounterViewModel = AutoDisposeAsyncNotifier<CounterEntity>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
