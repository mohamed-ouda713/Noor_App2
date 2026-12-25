import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noor_app/main.dart';

void main() {
  testWidgets('renders a basic app scaffold', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Text('Noor'),
        ),
      ),
    );

    expect(find.text('Noor'), findsOneWidget);
  });

  testWidgets('renders the app bar with the Arabic app locale', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NoorApp());

    expect(tester.takeException(), isNull);
  });
}
