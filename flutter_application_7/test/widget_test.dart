import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_7/main.dart';

void main() {
  testWidgets('Kiểm tra nhập form và nhấn nút Xác nhận', (WidgetTester tester) async {
   
    await tester.pumpWidget(MaterialApp(home: MyWidget()));

    expect(find.byType(TextFormField), findsOneWidget);
    expect(find.text('Xác nhận'), findsOneWidget);

    
    await tester.tap(find.text('Xác nhận'));
    await tester.pump();
    expect(find.text('Vui lòng nhập tên'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Quan');
    await tester.tap(find.text('Xác nhận'));
    await tester.pump(); 
   
    expect(find.text('Dữ liệu hợp lệ!'), findsOneWidget);
  });
}
