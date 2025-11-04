import 'package:record_log_app/features/counter/domain/entities/counter_entity.dart';

/// Abstract repository for counter operations
///
/// This defines the contract that must be implemented by the data layer.
/// Following the Dependency Inversion Principle, the domain layer defines
/// the interface, and the data layer provides the implementation.
abstract class CounterRepository {
  /// Get the current counter value
  Future<CounterEntity> getCounter();

  /// Increment the counter by 1
  Future<CounterEntity> increment();

  /// Decrement the counter by 1
  Future<CounterEntity> decrement();

  /// Reset the counter to 0
  Future<CounterEntity> reset();

  /// Set the counter to a specific value
  Future<CounterEntity> setValue(int value);
}