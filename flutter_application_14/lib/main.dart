import 'package:flutter/material.dart';

import 'exercises/bai_tap_1/home_screen.dart' as bt1; 
import 'exercises/bai_tap_2/classroom.dart' as bt2; 
import 'exercises/bai_tap_3/classroom.dart' as bt3; 
import 'exercises/bai_tap_4/main.dart' as bt4;
import 'exercises/bai_tap_5/my_place.dart' as bt5; 
import 'exercises/bai_tap_6/main.dart' as bt6; 
import 'exercises/bai_tap_7/main.dart' as bt7;
import 'exercises/bai_tap_8/main.dart' as bt8;
import 'exercises/bai_tap_9/main.dart' as bt9;
import 'exercises/bai_tap_10/main.dart' as bt10;
import 'exercises/bai_tap_11/my_product.dart' as bt11; 
import 'exercises/bai_tap_12/my_news.dart' as bt12;    
import 'exercises/bai_tap_13/login.dart' as bt13;  
import 'exercises/bai_tap_14/home_page.dart' as bt14;    


void main() {
  runApp(const MasterApp());
}

class MasterApp extends StatelessWidget {
  const MasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tổng hợp Bài tập',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  

  Widget _buildNavItem(BuildContext context, String title, Widget Function() widgetBuilder) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context) => widgetBuilder()));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài Tập"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.deepPurple),
              accountName: const Text( 
                "Võ Minh Quân",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text("22T1020340"), 
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: FlutterLogo(),
              ),
            ),
            
            _buildNavItem(context, 'Bài 1: Nút bấm', () => const bt1.HomeScreen(title: 'Bài 1: Counter Demo')),
            _buildNavItem(context, 'Bài 2: Danh sách lớp học', () => const bt2.ClassroomScreen()),
            _buildNavItem(context, 'Bài 3: Danh sách lớp học - 2', () => const bt3.Classroom()),
            _buildNavItem(context, 'Bài 4: Bài tập đổi màu', () => bt4.ColorChangerApp()),
            _buildNavItem(context, 'Bài 5: Địa điểm yêu thích', () => const bt5.MyPlace()),           
            _buildNavItem(context, 'Bài 6: Thay đổi số lượng và màu', () => const bt6.HomeScreen(title: 'Bài 6: Xử lý ảnh')),
            _buildNavItem(context, 'Bài 7: Form đăng nhập', () => bt7.LoginPage()),
            _buildNavItem(context, 'Bài 8: Form đăng ký', () => bt8.RegisterPage()),
            _buildNavItem(context, 'Bài 9: Tính BMI', () => bt9.BMIPage()),
            _buildNavItem(context, 'Bài 10: Gửi phản hồi', () => bt10.SendFeedBackPage()),
            _buildNavItem(context, 'Bài 11: Quản lý Sản phẩm (API)', () => const bt11.MyProduct()),
            _buildNavItem(context, 'Bài 12: Tin tức Tesla (API)', () => const bt12.MyNews()),
            _buildNavItem(context, 'Bài 13: Đăng nhập (API)', () => const bt13.LoginPage()),
            _buildNavItem(context, 'Bài 14: Hồ sơ người dùng', () => const bt14.HomePage()),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Tổng hợp Bài tập Flutter",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.deepPurple),
            ),
            const SizedBox(height: 16),
            Text(
              "Sinh viên: Võ Minh Quân", 
              style: TextStyle(fontSize: 18, color: Colors.grey[700]),
            ),
            Text(
              "Mã số: 22T1020340", 
              style: TextStyle(fontSize: 18, color: Colors.grey[700]),
            ),
            const SizedBox(height: 30),
            
          ],
        ),
      ),
    );
  }
}