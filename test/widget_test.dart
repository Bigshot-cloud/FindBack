import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:findback/app/app.dart';

void main() {
  testWidgets('FindBack smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: FindBackApp(),
      ),
    );

    // Verify that splash or initial screen is present
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
