import 'package:flutter_test/flutter_test.dart';

import 'package:jupai_app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const JupaiApp());
    expect(find.text('首页'), findsOneWidget);
  });
}
