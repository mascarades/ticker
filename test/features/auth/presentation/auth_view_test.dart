import 'package:custom_library/presentation/auth/pages/auth_page.dart';
import 'package:custom_library/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Golden-тест для AuthView', (WidgetTester tester) async {
    final Widget testWidget = AppWrapper(
      child: AuthPage(),
    );
    await tester.pumpWidget(testWidget);

    expect(find.byType(AuthPage), matchesGoldenFile('golden_files/auth_view.png'));
  });
}
