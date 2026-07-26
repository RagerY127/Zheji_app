import 'package:flutter_test/flutter_test.dart';

import 'package:zheji_app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ZhejiApp());
    expect(find.text('辙旅行迹'), findsOneWidget);
  });
}
