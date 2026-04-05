import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';
part 'ai_summary_hive_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class AiSummaryHiveModel extends HiveObject {
  @HiveField(0)
  String summary;
  @HiveField(1)
  String sideEffects;
  @HiveField(2)
  String warnings;
  @HiveField(3)
  String category;
  @HiveField(4)
  DateTime cachedAt;

  AiSummaryHiveModel({
    required this.summary,
    required this.sideEffects,
    required this.warnings,
    required this.category,
    required this.cachedAt,
  });

  factory AiSummaryHiveModel.fromJson(Map<String, dynamic> json) => _$AiSummaryHiveModelFromJson(json);
  Map<String, dynamic> toJson() => _$AiSummaryHiveModelToJson(this);
}
