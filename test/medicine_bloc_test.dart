import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:medpocket/features/medicine/domain/entities/medicine.dart';
import 'package:medpocket/features/medicine/domain/usecases/get_medicines_usecase.dart';
import 'package:medpocket/features/medicine/domain/usecases/add_medicine_usecase.dart';
import 'package:medpocket/features/medicine/domain/usecases/edit_medicine_usecase.dart';
import 'package:medpocket/features/medicine/presentation/bloc/medicine_bloc.dart';
import 'package:medpocket/core/error/failures.dart';


class FakeMedicine extends Fake implements Medicine {}
class MockGetMedicinesUseCase extends Mock implements GetMedicinesUseCase {}
class MockAddMedicineUseCase extends Mock implements AddMedicineUseCase {}
class MockEditMedicineUseCase extends Mock implements EditMedicineUseCase {}

void main() {
  late MedicineBloc bloc;
  late MockGetMedicinesUseCase mockGetMedicines;
  late MockAddMedicineUseCase mockAddMedicine;
  late MockEditMedicineUseCase mockEditMedicine;

  setUpAll(() {
    registerFallbackValue(FakeMedicine());
  });

  setUp(() {
    mockGetMedicines = MockGetMedicinesUseCase();
    mockAddMedicine = MockAddMedicineUseCase();
    mockEditMedicine = MockEditMedicineUseCase();
    bloc = MedicineBloc(getMedicines: mockGetMedicines, addMedicine: mockAddMedicine, editMedicine: mockEditMedicine);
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

  test('emits [Loading, Loaded] when AddMedicine is successful', () async {
    when(() => mockAddMedicine(any())).thenAnswer((_) async => Right(medicine));
    bloc.add(AddMedicine(medicine));
    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<MedicineLoading>(),
        isA<MedicineLoaded>(),
      ]),
    );
  });

  test('emits [Loading, Error] when AddMedicine fails', () async {
    when(() => mockAddMedicine(any())).thenAnswer((_) async => Left(ServerFailure()));
    bloc.add(AddMedicine(medicine));
    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<MedicineLoading>(),
        isA<MedicineError>(),
      ]),
    );
  });

  test('emits [Loading, Loaded] when EditMedicine is successful', () async {
    when(() => mockGetMedicines()).thenAnswer((_) async => Right([medicine]));
    when(() => mockEditMedicine(any())).thenAnswer((_) async => Right(medicine.copyWith(name: 'Updated Name')));
    
    bloc.add(LoadMedicines());
    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<MedicineLoading>(),
        isA<MedicineLoaded>(),
      ]),
    );
    
    bloc.add(EditMedicine(id: 1, name: 'Updated Name', dosage: '1000', category: 'ยาปฏิชีวนะ', instructions: 'ก่อนอาหาร'));
    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<MedicineLoading>(),
        isA<MedicineLoaded>(),
      ]),
    );
  });

  test('emits [Loading, Error] when EditMedicine fails', () async {
    when(() => mockGetMedicines()).thenAnswer((_) async => Right([medicine]));
    when(() => mockEditMedicine(any())).thenAnswer((_) async => Left(ServerFailure()));
    
    bloc.add(LoadMedicines());
    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<MedicineLoading>(),
        isA<MedicineLoaded>(),
      ]),
    );
    
    bloc.add(EditMedicine(id: 1, name: 'Updated Name', dosage: '1000', category: 'ยาปฏิชีวนะ', instructions: 'ก่อนอาหาร'));
    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<MedicineLoading>(),
        isA<MedicineError>(),
      ]),
    );
  });
}
