import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:medpocket/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('เพิ่มยา E2E flow', (tester) async {
    // Start the app
    app.main();
    await tester.pumpAndSettle();
    
    // Tap the FAB to add medicine
    final fab = find.byType(FloatingActionButton);
    await tester.tap(fab);
    await tester.pumpAndSettle();
    
    // Fill the form
    await tester.enterText(find.byType(TextFormField).at(0), 'Paracetamol');
    await tester.enterText(find.byType(TextFormField).at(1), '500');
    await tester.enterText(find.byType(TextFormField).at(2), 'หลังอาหาร');
    
    // Tap Save
    await tester.tap(find.text('บันทึก'));
    await tester.pumpAndSettle();
    
    // Verify it exists in the list
    expect(find.text('Paracetamol'), findsOneWidget);
  });
}
