import 'package:flutter/material.dart';
import 'dart:math';


class ColorChangerApp extends StatefulWidget {
  const ColorChangerApp({super.key}); 

  @override
  _ColorChangerAppState createState() => _ColorChangerAppState();
}

class _ColorChangerAppState extends State<ColorChangerApp> {
  final List<Color> _colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.yellow,
    Colors.brown,
  ];

  Color _backgroundColor = Colors.purple; // màu khởi tạo

  void _changeColor() {
    setState(() {
      int randomIndex = Random().nextInt(_colors.length);
      _backgroundColor = _colors[randomIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        title: const Text('Bài 4: Ứng dụng Đổi màu nền'), 
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white, 
      ),
      body: Container(
        color: _backgroundColor,
        child: Center(
          child: ElevatedButton(
            onPressed: _changeColor,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: const Text(
              'Đổi màu',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}