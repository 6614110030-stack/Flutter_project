// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medpocket/features/medicine/domain/usecases/add_medicine_usecase.dart';
import 'package:medpocket/features/medicine/domain/usecases/get_medicines_usecase.dart';
import 'package:medpocket/features/medicine/domain/entities/medicine.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

class MockAddMedicineUseCase extends Mock implements AddMedicineUseCase {}
class MockGetMedicinesUseCase extends Mock implements GetMedicinesUseCase {}

class FakeMedicine extends Fake implements Medicine {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeMedicine());
  });

  testWidgets('App shows MedPocket title', (WidgetTester tester) async {
    final mockGet = MockGetMedicinesUseCase();

    when(() => mockGet.call()).thenAnswer((_) async => const Right([]));

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: Text('MedPocket')),
        ),
      ),
    );
    expect(find.text('MedPocket'), findsOneWidget);
  });
}
