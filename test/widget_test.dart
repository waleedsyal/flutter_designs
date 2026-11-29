import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_designs/main.dart';

void main() {
  testWidgets('App boots and moves from the splash to the gallery', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Flutter Designs'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('Finly Wallet'), findsOneWidget);
  });
}
