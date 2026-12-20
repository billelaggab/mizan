import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mizan/app/app.dart';

void main() {
  testWidgets('MizanApp shows the placeholder landing screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MizanApp());

    expect(find.text('Mizan'), findsOneWidget);
    expect(find.text('ميزان'), findsOneWidget);
    expect(find.byIcon(Icons.balance_rounded), findsOneWidget);
  });
}
