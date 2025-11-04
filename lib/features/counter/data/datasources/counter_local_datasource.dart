import 'package:shared_preferences/shared_preferences.dart';
import 'package:record_log_app/features/counter/data/models/counter_model.dart';

/// Local data source for counter using SharedPreferences
///
/// This handles the actual data persistence using SharedPreferences.
/// In a real app, this could use a database, API, or other data source.
abstract class CounterLocalDataSource {
  Future<CounterModel> getCounter();
  Future<CounterModel> saveCounter(CounterModel counter);
}

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  static const String _counterKey = 'counter_value';
  final SharedPreferences _prefs;

  CounterLocalDataSourceImpl(this._prefs);

  @override
  Future<CounterModel> getCounter() async {
    final value = _prefs.getInt(_counterKey) ?? 0;
    return CounterModel(value: value);
  }

  @override
  Future<CounterModel> saveCounter(CounterModel counter) async {
    await _prefs.setInt(_counterKey, counter.value);
    return counter;
  }
}