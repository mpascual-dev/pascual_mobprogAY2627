import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:pascual_mobprog/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('facebook'), findsOneWidget);
  });
}