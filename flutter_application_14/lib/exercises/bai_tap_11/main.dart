import 'package:flutter/material.dart';
import 'package:flutter_application_11/my_product.dart' as my;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cửa hàng',
      home: const my.MyProduct(),
    );
  }
}