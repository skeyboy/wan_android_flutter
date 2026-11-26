import 'package:base_widgets/pages/login_register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('login page switches to registration and back', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginRegisterPage()));

    expect(find.text('登录'), findsOneWidget);
    expect(find.text('确认密码'), findsNothing);

    await tester.tap(find.widgetWithText(TextButton, '没有账号？去注册'));
    await tester.pump();

    expect(find.text('注册'), findsOneWidget);
    expect(find.text('确认密码'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, '已有账号？去登录'));
    await tester.pump();

    expect(find.text('登录'), findsOneWidget);
    expect(find.text('确认密码'), findsNothing);
  });
}
