import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:module_15_live_test/app.dart';

void main() {
  testWidgets('Contact list UI loads properly', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(
      const Size(430, 900),
    );

    addTearDown(() async {
      await tester.binding.setSurfaceSize(null);
    });

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Contact List'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.text('Add'), findsOneWidget);

    expect(find.text('Hossain'), findsNWidgets(2));
    expect(find.text('Abdullah'), findsOneWidget);

    expect(find.text('01845-999999'), findsNWidgets(2));
    expect(find.byType(ListTile), findsNWidgets(5));
  });
}