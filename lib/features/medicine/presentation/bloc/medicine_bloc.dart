import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/entities/health_record.dart';
import '../../domain/usecases/get_medicines_usecase.dart';
import '../../domain/usecases/add_medicine_usecase.dart';
import '../../domain/usecases/delete_medicine_usecase.dart';
import '../../domain/usecases/edit_medicine_usecase.dart';
import '../../domain/usecases/get_health_records_usecase.dart';
import '../../domain/usecases/add_health_record_usecase.dart';

part 'medicine_event.dart';
part 'medicine_state.dart';

class MedicineBloc extends Bloc<MedicineEvent, MedicineState> {
  final GetMedicinesUseCase getMedicines;
  final AddMedicineUseCase addMedicine;
  final DeleteMedicineUseCase? deleteMedicine;
  final EditMedicineUseCase? editMedicine;
  final GetHealthRecordsUseCase? getHealthRecords;
  final AddHealthRecordUseCase? addHealthRecord;

  MedicineBloc({
    required this.getMedicines,
    required this.addMedicine,
    this.deleteMedicine,
    this.editMedicine,
    this.getHealthRecords,
    this.addHealthRecord,
  }) : super(MedicineLoading()) {
    on<LoadMedicines>((event, emit) async {
      emit(MedicineLoading());
      final result = await getMedicines();
      result.fold(
        (failure) => emit(MedicineError()),
        (medicines) => emit(MedicineLoaded(medicines)),
      );
    });

    on<AddMedicine>((event, emit) async {
      // Capture current medicines BEFORE changing state
      final currentMedicines = state is MedicineLoaded ? (state as MedicineLoaded).medicines : <Medicine>[];
      emit(MedicineLoading());
      final result = await addMedicine(event.medicine);
      result.fold(
        (failure) => emit(MedicineError()),
        (medicine) {
          emit(MedicineLoaded([...currentMedicines, medicine]));
        },
      );
    });

    on<DeleteMedicine>((event, emit) async {
      if (deleteMedicine == null) return;
      // Capture current medicines BEFORE changing state
      final currentMedicines = state is MedicineLoaded ? (state as MedicineLoaded).medicines : <Medicine>[];
      emit(MedicineLoading());
      final result = await deleteMedicine!(event.id);
      result.fold(
        (failure) => emit(MedicineError()),
        (_) {
          final updated = currentMedicines.where((m) => m.id != event.id).toList();
          emit(MedicineLoaded(updated));
        },
      );
    });

    on<EditMedicine>((event, emit) async {
      if (editMedicine == null) return;
      // Capture current medicines BEFORE changing state
      final currentMedicines = state is MedicineLoaded ? (state as MedicineLoaded).medicines : <Medicine>[];
      emit(MedicineLoading());
      final existingMedicine = currentMedicines.firstWhere((m) => m.id == event.id);
      final updatedMedicine = existingMedicine.copyWith(
        name: event.name,
        dosage: event.dosage,
        category: event.category,
        instructions: event.instructions,
        updatedAt: DateTime.now(),
      );
      final result = await editMedicine!(updatedMedicine);
      result.fold(
        (failure) => emit(MedicineError()),
        (medicine) {
          final updated = currentMedicines.map((m) => m.id == event.id ? medicine : m).toList();
          emit(MedicineLoaded(updated));
        },
      );
    });

    on<GetHealthRecords>((event, emit) async {
      if (getHealthRecords == null) return;
      emit(MedicineLoading());
      final result = await getHealthRecords!(event.medicineId);
      result.fold(
        (failure) => emit(MedicineError()),
        (records) => emit(HealthRecordsLoaded(records)),
      );
    });

    on<AddHealthRecord>((event, emit) async {
      if (addHealthRecord == null) return;
      emit(MedicineLoading());
      final result = await addHealthRecord!(event.record);
      result.fold(
        (failure) => emit(MedicineError()),
        (_) {
          // Reload health records after adding
          if (getHealthRecords != null) {
            emit(HealthRecordsLoaded(const []));
          } else {
            emit(MedicineLoaded(const []));
          }
        },
      );
    });
  }
}
