// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRecordModel _$HealthRecordModelFromJson(Map<String, dynamic> json) =>
    HealthRecordModel()
      ..id = (json['id'] as num).toInt()
      ..medicineId = (json['medicineId'] as num).toInt()
      ..date = DateTime.parse(json['date'] as String)
      ..notes = json['notes'] as String?
      ..symptoms = json['symptoms'] as String?;

Map<String, dynamic> _$HealthRecordModelToJson(HealthRecordModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'medicineId': instance.medicineId,
      'date': instance.date.toIso8601String(),
      'notes': instance.notes,
      'symptoms': instance.symptoms,
    };
