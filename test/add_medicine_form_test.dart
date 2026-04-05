
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medpocket/features/medicine/presentation/bloc/medicine_bloc.dart';
import 'package:medpocket/features/medicine/presentation/pages/add_medicine_page.dart';
import 'package:medpocket/features/medicine/presentation/cubit/language_cubit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:medpocket/features/medicine/domain/usecases/add_medicine_usecase.dart';
import 'package:medpocket/features/medicine/domain/usecases/get_medicines_usecase.dart';
import 'package:medpocket/features/medicine/domain/entities/medicine.dart';

class FakeMedicine extends Fake implements Medicine {}


class MockAddMedicineUseCase extends Mock implements AddMedicineUseCase {}
class MockGetMedicinesUseCase extends Mock implements GetMedicinesUseCase {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeMedicine());
  });
  late MockAddMedicineUseCase mockAddMedicine;
  late MockGetMedicinesUseCase mockGetMedicines;

  setUp(() {
    mockAddMedicine = MockAddMedicineUseCase();
    mockGetMedicines = MockGetMedicinesUseCase();
    final medicine = Medicine(
      id: 1,
      name: 'Paracetamol',
      dosage: '500',
      instructions: 'หลังอาหาร',
      category: 'ยาทั่วไป',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    when(() => mockAddMedicine.call(any())).thenAnswer((_) async => Right(medicine));
    when(() => mockGetMedicines.call()).thenAnswer((_) async => const Right([]));
  });

  testWidgets('shows error when name is empty', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MultiBlocProvider(
            providers: [
              BlocProvider<MedicineBloc>(
                create: (_) => MedicineBloc(getMedicines: mockGetMedicines, addMedicine: mockAddMedicine),
              ),
              BlocProvider<LanguageCubit>(
                create: (_) => LanguageCubit(),
              ),
            ],
            child: AddMedicinePage(),
          ),
        ),
      ),
    );
    await tester.tap(find.text('บันทึกข้อมูลยา'));
    await tester.pump();
    expect(find.text('กรุณากรอกชื่อยา'), findsOneWidget);
  });

  testWidgets('validator passes when all fields valid', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MultiBlocProvider(
            providers: [
              BlocProvider<MedicineBloc>(
                create: (_) => MedicineBloc(getMedicines: mockGetMedicines, addMedicine: mockAddMedicine),
              ),
              BlocProvider<LanguageCubit>(
                create: (_) => LanguageCubit(),
              ),
            ],
            child: AddMedicinePage(),
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextFormField).at(0), 'Paracetamol');
    await tester.enterText(find.byType(TextFormField).at(1), '500');
    await tester.tap(find.text('บันทึกข้อมูลยา'));
    await tester.pump();
    expect(find.text('กรุณากรอกชื่อยา'), findsNothing);
  });
}
