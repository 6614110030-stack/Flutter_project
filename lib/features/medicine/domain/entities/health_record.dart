import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_record.freezed.dart';

@freezed
class HealthRecord with _$HealthRecord {
  const factory HealthRecord({
    required int id,
    required int medicineId,
    required DateTime date,
    String? notes,
    String? symptoms,
  }) = _HealthRecord;
}
