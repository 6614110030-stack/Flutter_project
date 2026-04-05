// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fda_drug_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FdaDrugResponseDto _$FdaDrugResponseDtoFromJson(Map<String, dynamic> json) =>
    FdaDrugResponseDto(
      drugInteractions: json['drugInteractions'] as List<dynamic>?,
      warnings: json['warnings'] as List<dynamic>?,
      dosageAndAdministration:
          json['dosageAndAdministration'] as List<dynamic>?,
      indicationsAndUsage: json['indicationsAndUsage'] as List<dynamic>?,
    );

Map<String, dynamic> _$FdaDrugResponseDtoToJson(FdaDrugResponseDto instance) =>
    <String, dynamic>{
      'drugInteractions': instance.drugInteractions,
      'warnings': instance.warnings,
      'dosageAndAdministration': instance.dosageAndAdministration,
      'indicationsAndUsage': instance.indicationsAndUsage,
    };
