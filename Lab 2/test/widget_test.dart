import 'package:flutter_test/flutter_test.dart';

import 'package:pascual_mobprog/main.dart';

void main() {
  testWidgets('Connectly opens and notifications tab is available',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Connectly'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);

    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Posted: photo'), findsWidgets);
  });
}
