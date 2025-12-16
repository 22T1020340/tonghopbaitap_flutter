import 'package:flutter/material.dart';

class ClassroomScreen extends StatelessWidget {
  const ClassroomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 2: Danh sách Lớp học'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: myBody(), 
    );
  }

  Widget myBody() {
    final classes = [
      {'title': 'XML và ứng dụng - Nhóm 1', 'code': 'TIN4583.001', 'students': '58', 'image': 'https://images.unsplash.com/photo-1498079022511-d15614cb1c02?w=800'},
      {'title': 'Lập trình Mobile - Nhóm 3', 'code': 'TIN4403.003', 'students': '55', 'image': 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800'},
      {'title': 'Lập trình Mobile - Nhóm 6', 'code': 'TIN4403.006', 'students': '52', 'image': 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=800'},
      {'title': 'Lập trình Mobile - Nhóm 5', 'code': 'TIN4403.005', 'students': '50', 'image': 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=800'},
      {'title': 'Lập trình Mobile - Nhóm 3', 'code': 'TIN4403.003', 'students': '52', 'image': 'https://images.unsplash.com/photo-1498079022511-d15614cb1c02?w=800'},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: List.generate(classes.length, (index) {
        return item(classes[index]);
      }),
    );
  }

  // Hàm item nhận vào dữ liệu (Map) để hiển thị
  Widget item(Map<String, String> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 120, 
      // Trang trí khung: Ảnh nền + Bo góc
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: NetworkImage(data['image']!),
          fit: BoxFit.cover, // Căng ảnh cho vừa khung
        ),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))
        ],
      ),
      child: Container(
        // Lớp phủ
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5), 
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    data['title']!,
                    style: const TextStyle(
                      color: Colors.white, 
                      fontWeight: FontWeight.bold, 
                      fontSize: 16
                    ),
                    maxLines: 1, 
                    overflow: TextOverflow.ellipsis, 
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.white),
              ],
            ),
            
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['code']!, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 4),
                Text("${data['students']} học viên", style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            )
          ],
        ),
      ),
    );
  }
}