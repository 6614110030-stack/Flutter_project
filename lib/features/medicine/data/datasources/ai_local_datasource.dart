import 'package:hive/hive.dart';
import '../models/ai_summary_hive_model.dart';

abstract class AiLocalDataSource {
  Future<AiSummaryHiveModel?> getCachedSummary(String medicineName);
  Future<void> cacheSummary(String medicineName, AiSummaryHiveModel summary);
}

class AiLocalDataSourceImpl implements AiLocalDataSource {
  final Box<AiSummaryHiveModel> box;
  AiLocalDataSourceImpl(this.box);

  @override
  Future<AiSummaryHiveModel?> getCachedSummary(String medicineName) async {
    return box.get(medicineName);
  }

  @override
  Future<void> cacheSummary(String medicineName, AiSummaryHiveModel summary) async {
    await box.put(medicineName, summary);
  }
}
