import 'package:record_log_app/features/counter/domain/entities/counter_entity.dart';
import 'package:record_log_app/features/counter/domain/repositories/counter_repository.dart';

/// Use case for incrementing the counter
///
/// Each use case represents a single business operation.
/// This encapsulates the business logic for incrementing the counter.
class IncrementCounterUseCase {
  final CounterRepository _repository;

  IncrementCounterUseCase(this._repository);

  /// Execute the use case
  Future<CounterEntity> call() async {
    return await _repository.increment();
  }
}