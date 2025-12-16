import 'package:flutter/material.dart';

class ClassroomScreen extends StatelessWidget {
  const ClassroomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final classes = [
      {
        'title': 'XML và ứng dụng - Nhóm 1',
        'code': '2025-2026.1.TIN4583.001',
        'students': '58 học viên',
        'image':
            'https://images.unsplash.com/photo-1498079022511-d15614cb1c02?w=800&auto=format&fit=crop&q=60',
      },
      {
        'title': 'Lập trình ứng dụng cho các thiết bị di động - Nhóm 3',
        'code': '2025-2026.1.TIN4403.003',
        'students': '55 học viên',
        'image':
            'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800&auto=format&fit=crop&q=60',
      },
      {
        'title': 'Lập trình ứng dụng cho các thiết bị di động - Nhóm 6',
        'code': '2025-2026.1.TIN4403.006',
        'students': '52 học viên',
        'image':
            'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=800&auto=format&fit=crop&q=60',
      },
      {
        'title': 'Lập trình ứng dụng cho các thiết bị di động - Nhóm 5',
        'code': '2025-2026.1.TIN4403.005',
        'students': '50 học viên',
        'image':
            'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=800&auto=format&fit=crop&q=60',
      },
      {
        'title': 'Lập trình ứng dụng cho các thiết bị di động - Nhóm 3',
        'code': '2025-2026.1.TIN4403.003',
        'students': '52 học viên',
        'image':
            'https://images.unsplash.com/photo-1498079022511-d15614cb1c02?w=800&auto=format&fit=crop&q=60',
      },
    ];

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: classes.length,
        itemBuilder: (context, index) {
          final item = classes[index];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  // Ảnh nền
                  Image.network(
                    item['image']!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),

                  // Lớp phủ mờ
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),

                  // Nội dung chữ
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Hàng tiêu đề + icon
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                item['title']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Transform.translate(
                              offset: const Offset(0, -4),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                constraints:
                                    const BoxConstraints(minWidth: 30),
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.more_horiz,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        // Mã lớp
                        Text(
                          item['code']!,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),

                        const Spacer(), // tạo khoảng cân dưới

                        // Số học viên (khoảng cách đều so với trên)
                        Text(
                          item['students']!,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
