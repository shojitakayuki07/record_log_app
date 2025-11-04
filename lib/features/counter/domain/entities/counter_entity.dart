import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_entity.freezed.dart';

/// Counter entity representing the domain model
@freezed
class CounterEntity with _$CounterEntity {
  const factory CounterEntity({
    required int value,
  }) = _CounterEntity;

  const CounterEntity._();

  /// Check if counter is at zero
  bool get isZero => value == 0;

  /// Check if counter is positive
  bool get isPositive => value > 0;
}