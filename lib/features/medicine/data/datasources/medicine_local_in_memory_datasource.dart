import 'package:medpocket/features/medicine/data/datasources/medicine_local_datasource.dart';
import 'package:medpocket/features/medicine/data/models/medicine_model.dart';
import 'package:medpocket/features/medicine/data/models/health_record_model.dart';

/// Simple in-memory implementation of [MedicineLocalDataSource] for web.
///
/// This is used when running on platforms where Isar is not available.
class MedicineLocalInMemoryDataSource implements MedicineLocalDataSource {
  final List<MedicineModel> _medicines = [];
  final List<HealthRecordModel> _healthRecords = [];

  @override
  Future<List<MedicineModel>> getMedicines() async {
    return List.unmodifiable(_medicines);
  }

  @override
  Future<MedicineModel> addMedicine(MedicineModel medicine) async {
    // Use a simple incrementing id (starting from 1) for web compatibility.
    final nextId = (_medicines.map((m) => m.id).fold<int>(0, (prev, id) => id > prev ? id : prev)) + 1;
    medicine.id = nextId;
    _medicines.add(medicine);
    return medicine;
  }

  @override
  Future<void> editMedicine(MedicineModel medicine) async {
    final index = _medicines.indexWhere((m) => m.id == medicine.id);
    if (index != -1) {
      _medicines[index] = medicine;
    }
  }

  @override
  Future<void> deleteMedicine(int id) async {
    _medicines.removeWhere((m) => m.id == id);
    _healthRecords.removeWhere((r) => r.medicineId == id);
  }

  @override
  Future<List<HealthRecordModel>> getHealthRecords(int medicineId) async {
    return _healthRecords.where((r) => r.medicineId == medicineId).toList();
  }

  @override
  Future<void> addHealthRecord(HealthRecordModel record) async {
    final nextId = (_healthRecords.map((r) => r.id).fold<int>(0, (prev, id) => id > prev ? id : prev)) + 1;
    record.id = nextId;
    _healthRecords.add(record);
  }
}
