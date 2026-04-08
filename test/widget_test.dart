import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:delivery/screens/home_screen.dart';

void main() {
  testWidgets('Home muestra Foodgo', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );

    expect(find.text('Foodgo'), findsOneWidget);
  });
}
