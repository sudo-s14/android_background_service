import 'package:flutter_test/flutter_test.dart';

import 'package:switch_monitor/app.dart';
import 'package:switch_monitor/main.dart';

void main() {
  testWidgets('App renders Switch Monitor title', (WidgetTester tester) async {
    await tester.pumpWidget(const App(startCallback: startCallback));
    expect(find.text('Switch Monitor'), findsOneWidget);
  });
}
