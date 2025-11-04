import 'package:record_log_app/features/counter/data/datasources/counter_local_datasource.dart';
import 'package:record_log_app/features/counter/data/models/counter_model.dart';
import 'package:record_log_app/features/counter/domain/entities/counter_entity.dart';
import 'package:record_log_app/features/counter/domain/repositories/counter_repository.dart';

/// Implementation of CounterRepository
///
/// This implements the repository interface defined in the domain layer.
/// It uses the data source to perform actual data operations and converts
/// between data models and domain entities.
class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource _localDataSource;

  CounterRepositoryImpl(this._localDataSource);

  @override
  Future<CounterEntity> getCounter() async {
    final model = await _localDataSource.getCounter();
    return model.toEntity();
  }

  @override
  Future<CounterEntity> increment() async {
    final current = await _localDataSource.getCounter();
    final updated = CounterModel(value: current.value + 1);
    final saved = await _localDataSource.saveCounter(updated);
    return saved.toEntity();
  }

  @override
  Future<CounterEntity> decrement() async {
    final current = await _localDataSource.getCounter();
    final updated = CounterModel(value: current.value - 1);
    final saved = await _localDataSource.saveCounter(updated);
    return saved.toEntity();
  }

  @override
  Future<CounterEntity> reset() async {
    final updated = const CounterModel(value: 0);
    final saved = await _localDataSource.saveCounter(updated);
    return saved.toEntity();
  }

  @override
  Future<CounterEntity> setValue(int value) async {
    final updated = CounterModel(value: value);
    final saved = await _localDataSource.saveCounter(updated);
    return saved.toEntity();
  }
}