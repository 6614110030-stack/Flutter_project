// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_summary_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiSummaryDto _$AiSummaryDtoFromJson(Map<String, dynamic> json) => AiSummaryDto(
      summary: json['summary'] as String,
      sideEffects: json['sideEffects'] as String,
      warnings: json['warnings'] as String,
      category: json['category'] as String,
    );

Map<String, dynamic> _$AiSummaryDtoToJson(AiSummaryDto instance) =>
    <String, dynamic>{
      'summary': instance.summary,
      'sideEffects': instance.sideEffects,
      'warnings': instance.warnings,
      'category': instance.category,
    };
