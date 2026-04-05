import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_summary.freezed.dart';

@freezed
class AiSummary with _$AiSummary {
  const factory AiSummary({
    required String summary,
    required String sideEffects,
    required String warnings,
    required String category,
    required DateTime cachedAt,
  }) = _AiSummary;
}
