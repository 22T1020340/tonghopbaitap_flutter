import 'package:flutter/material.dart';
import 'dart:math';


class HomeScreen extends StatefulWidget {
  final String title;
  const HomeScreen({super.key, required this.title});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int count = 0; 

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

  void _updateCount(int newValue) {
    setState(() {
      count = newValue;
      currentColor = _getRandomColor(); // ĐỔI MÀU MỖI LẦN
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.deepPurple, 
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: 80,
                color: currentColor,
                fontWeight: FontWeight.bold,
              ),
              child: Text('$count'),
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Giảm
                ElevatedButton(
                  onPressed: () => _updateCount(count - 1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: const Text("Giảm", style: TextStyle(fontSize: 24)),
                ),

                const SizedBox(width: 20),

                // Nút Đặt lại
                ElevatedButton(
                  onPressed: () => _updateCount(0), 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: const Text("Đặt lại", style: TextStyle(fontSize: 22)),
                ),

                const SizedBox(width: 20),

                // Nút Tăng
                ElevatedButton(
                  onPressed: () => _updateCount(count + 1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  ),
                  child: const Text("Tăng", style: TextStyle(fontSize: 24)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}