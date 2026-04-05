import 'package:json_annotation/json_annotation.dart';
part 'ai_summary_dto.g.dart';

@JsonSerializable()
class AiSummaryDto {
  final String summary;
  final String sideEffects;
  final String warnings;
  final String category;

  AiSummaryDto({
    required this.summary,
    required this.sideEffects,
    required this.warnings,
    required this.category,
  });

  factory AiSummaryDto.fromJson(Map<String, dynamic> json) => _$AiSummaryDtoFromJson(json);
  Map<String, dynamic> toJson() => _$AiSummaryDtoToJson(this);
}
