import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:medpocket/features/medicine/domain/entities/medicine.dart';
import 'package:medpocket/features/medicine/domain/repositories/medicine_repository.dart';
import 'package:medpocket/features/medicine/domain/usecases/edit_medicine_usecase.dart';
import 'package:medpocket/core/error/failures.dart';


class FakeMedicine extends Fake implements Medicine {}
class MockMedicineRepository extends Mock implements MedicineRepository {}

void main() {
  late EditMedicineUseCase usecase;
  late MockMedicineRepository mockRepo;

  setUpAll(() {
    registerFallbackValue(FakeMedicine());
  });

  setUp(() {
    mockRepo = MockMedicineRepository();
    usecase = EditMedicineUseCase(mockRepo);
  });

  final medicine = Medicine(
    id: 1,
    name: 'Paracetamol',
    dosage: '500',
    instructions: 'หลังอาหาร',
    category: 'ยาลดไข้',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  test('should return Medicine on success', () async {
    when(() => mockRepo.editMedicine(any())).thenAnswer((_) async => Right(medicine));
    final result = await usecase(medicine);
    expect(result, Right(medicine));
  });

  test('should return Failure on error', () async {
    when(() => mockRepo.editMedicine(any())).thenAnswer((_) async => Left(ServerFailure()));
    final result = await usecase(medicine);
    expect(result, Left(ServerFailure()));
  });
}