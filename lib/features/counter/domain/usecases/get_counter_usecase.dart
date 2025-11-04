import 'package:record_log_app/features/counter/domain/entities/counter_entity.dart';
import 'package:record_log_app/features/counter/domain/repositories/counter_repository.dart';

/// Use case for getting the current counter value
class GetCounterUseCase {
  final CounterRepository _repository;

  GetCounterUseCase(this._repository);

  /// Execute the use case
  Future<CounterEntity> call() async {
    return await _repository.getCounter();
  }
}