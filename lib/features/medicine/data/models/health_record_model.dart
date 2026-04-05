import 'package:json_annotation/json_annotation.dart';
part 'health_record_model.g.dart';

@JsonSerializable()
class HealthRecordModel {
  int id = 0;
  late int medicineId;
  late DateTime date;
  String? notes;
  String? symptoms;

  HealthRecordModel();

  factory HealthRecordModel.fromJson(Map<String, dynamic> json) => _$HealthRecordModelFromJson(json);
  Map<String, dynamic> toJson() => _$HealthRecordModelToJson(this);
}
