import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:record_log_app/features/counter/domain/entities/counter_entity.dart';

part 'counter_model.freezed.dart';
part 'counter_model.g.dart';

/// Counter data model for persistence
///
/// This is a Data Transfer Object (DTO) that handles serialization/deserialization.
/// It can be converted to and from the domain entity.
@freezed
class CounterModel with _$CounterModel {
  const factory CounterModel({
    required int value,
  }) = _CounterModel;

  const CounterModel._();

  /// From JSON
  factory CounterModel.fromJson(Map<String, dynamic> json) =>
      _$CounterModelFromJson(json);

  /// Convert to domain entity
  CounterEntity toEntity() {
    return CounterEntity(value: value);
  }

  /// Create from domain entity
  factory CounterModel.fromEntity(CounterEntity entity) {
    return CounterModel(value: entity.value);
  }
}