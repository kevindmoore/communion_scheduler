import 'package:flutter_test/flutter_test.dart';

import 'package:communion_scheduler/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CommunionSchedulerApp());
    expect(find.byType(CommunionSchedulerApp), findsOneWidget);
  });
}
