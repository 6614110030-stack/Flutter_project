// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_summary_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AiSummaryHiveModelAdapter extends TypeAdapter<AiSummaryHiveModel> {
  @override
  final int typeId = 0;

  @override
  AiSummaryHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AiSummaryHiveModel(
      summary: fields[0] as String,
      sideEffects: fields[1] as String,
      warnings: fields[2] as String,
      category: fields[3] as String,
      cachedAt: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, AiSummaryHiveModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.summary)
      ..writeByte(1)
      ..write(obj.sideEffects)
      ..writeByte(2)
      ..write(obj.warnings)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.cachedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AiSummaryHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiSummaryHiveModel _$AiSummaryHiveModelFromJson(Map<String, dynamic> json) =>
    AiSummaryHiveModel(
      summary: json['summary'] as String,
      sideEffects: json['sideEffects'] as String,
      warnings: json['warnings'] as String,
      category: json['category'] as String,
      cachedAt: DateTime.parse(json['cachedAt'] as String),
    );

Map<String, dynamic> _$AiSummaryHiveModelToJson(AiSummaryHiveModel instance) =>
    <String, dynamic>{
      'summary': instance.summary,
      'sideEffects': instance.sideEffects,
      'warnings': instance.warnings,
      'category': instance.category,
      'cachedAt': instance.cachedAt.toIso8601String(),
    };
