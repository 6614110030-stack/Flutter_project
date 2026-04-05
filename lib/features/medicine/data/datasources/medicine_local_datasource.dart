import '../models/medicine_model.dart';
import '../models/health_record_model.dart';

// เปลี่ยนมาใช้ In-memory เพื่อให้รันบน Web ได้โดยไม่มีปัญหา Isar
abstract class MedicineLocalDataSource {
  Future<List<MedicineModel>> getMedicines();
  Future<MedicineModel> addMedicine(MedicineModel medicine);
  Future<void> editMedicine(MedicineModel medicine);
  Future<void> deleteMedicine(int id);
  Future<List<HealthRecordModel>> getHealthRecords(int medicineId);
  Future<void> addHealthRecord(HealthRecordModel record);
}

class MedicineLocalDataSourceImpl implements MedicineLocalDataSource {
  final List<MedicineModel> _medicines = [];
  final List<HealthRecordModel> _records = [];

  MedicineLocalDataSourceImpl();

  @override
  Future<List<MedicineModel>> getMedicines() async {
    return _medicines;
  }

  @override
  Future<MedicineModel> addMedicine(MedicineModel medicine) async {
    medicine.id = _medicines.length + 1;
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
  }

  @override
  Future<List<HealthRecordModel>> getHealthRecords(int medicineId) async {
    return _records.where((r) => r.medicineId == medicineId).toList();
  }

  @override
  Future<void> addHealthRecord(HealthRecordModel record) async {
    record.id = _records.length + 1;
    _records.add(record);
  }
}
