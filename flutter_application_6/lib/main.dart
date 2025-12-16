import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CounterScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CounterScreen extends StatefulWidget {
  @override
  _CounterScreenState createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int count = 7; // số ban đầu

  // Danh sách màu cho trước
  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.yellow,
    Colors.brown,
    Colors.cyan,
    Colors.indigo,
    Colors.amber,
  ];

  late Color currentColor; // màu hiện tại

  @override
  void initState() {
    super.initState();
    // Khởi tạo màu ban đầu ngẫu nhiên
    currentColor = _getRandomColor();
  }

  // Hàm lấy màu ngẫu nhiên
  Color _getRandomColor() {
    return colors[Random().nextInt(colors.length)];
  }

  // Hàm thay đổi số + đổi màu
  void _updateCount(int newValue) {
    setState(() {
      count = newValue;
      currentColor = _getRandomColor(); // ĐỔI MÀU MỖI LẦN
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ứng dụng đếm số")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Số + đổi màu ngẫu nhiên
            AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: 80,
                color: currentColor,
                fontWeight: FontWeight.bold,
              ),
              child: Text('$count'),
            ),
            SizedBox(height: 30),

            // 3 nút
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Giảm
                ElevatedButton(
                  onPressed: () => _updateCount(count - 1),
                  child: Text("Giảm", style: TextStyle(fontSize: 24)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                ),

                SizedBox(width: 20),

                // Nút Đặt lại
                ElevatedButton(
                  onPressed: () => _updateCount(0),
                  child: Text("Đặt lại", style: TextStyle(fontSize: 22)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                ),

                SizedBox(width: 20),

                // Nút Tăng
                ElevatedButton(
                  onPressed: () => _updateCount(count + 1),
                  child: Text("Tăng", style: TextStyle(fontSize: 24)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}