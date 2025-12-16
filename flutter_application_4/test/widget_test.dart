import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_4/main.dart';

void main() {
  testWidgets('Test nút Đổi màu hoạt động', (WidgetTester tester) async {
    await tester.pumpWidget(ColorChangerApp());

    // Tìm nút "Đổi màu"
    final buttonFinder = find.text('Đổi màu');
    expect(buttonFinder, findsOneWidget);

    // Lấy màu nền ban đầu
    Scaffold scaffold = tester.firstWidget(find.byType(Scaffold));
    Color initialColor = (scaffold.backgroundColor ?? Colors.transparent);

    // Nhấn nút đổi màu
    await tester.tap(buttonFinder);
    await tester.pump();

    // Lấy lại màu nền sau khi đổi
    scaffold = tester.firstWidget(find.byType(Scaffold));
    Color newColor = (scaffold.backgroundColor ?? Colors.transparent);

    // Kiểm tra màu đã thay đổi
    expect(newColor != initialColor, true);
  });
}
