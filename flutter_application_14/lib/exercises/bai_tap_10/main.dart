import 'package:flutter/material.dart';

class SendFeedBackPage extends StatefulWidget {
  final String? title;
  const SendFeedBackPage({super.key, this.title});

  @override
  State<SendFeedBackPage> createState() => _SendFeedBackPageState();
}

class _SendFeedBackPageState extends State<SendFeedBackPage> {
  final formKey = GlobalKey<FormState>();
  final txtTen = TextEditingController();
  final txtGopY = TextEditingController();
  
  int soSao = 5;       
  String? ketQua;      

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.title ?? 'Gửi phản hồi'),
        backgroundColor: const Color.fromARGB(255, 176, 104, 45),
        foregroundColor: Colors.white,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            itemTen(),      
            const SizedBox(height: 20),
            itemChonSao(), 
            const SizedBox(height: 20),
            itemGopY(),     
            const SizedBox(height: 30),
            nutGui(),       
            const SizedBox(height: 30),
            hienThiKetQua(), 
          ],
        ),
      ),
    );
  }

  Widget itemTen() {
    return TextFormField(
      controller: txtTen,
      decoration: InputDecoration(
        labelText: 'Họ tên',
        prefixIcon: const Icon(Icons.person_outline),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        filled: true, fillColor: Colors.white,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Chưa nhập tên';
        return null;
      },
    );
  }

  Widget itemChonSao() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, color: Color.fromARGB(255, 176, 104, 45)),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButtonFormField<int>(
              value: soSao,
              decoration: const InputDecoration(
                border: InputBorder.none, 
                labelText: "Đánh giá",
              ),
              // Dùng List.generate tạo nhanh 5 dòng từ 1 đến 5 sao
              items: List.generate(5, (index) {
                int soThuTu = index + 1;
                return DropdownMenuItem(
                  value: soThuTu,
                  child: Text("$soThuTu sao"),
                );
              }),
              onChanged: (value) {
                setState(() {
                  soSao = value!; 
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget itemGopY() {
    return TextFormField(
      controller: txtGopY,
      maxLines: 5, // Tăng chiều cao để nhập được nhiều dòng
      decoration: InputDecoration(
        labelText: 'Nội dung góp ý',
        alignLabelWithHint: true, 
        prefixIcon: const Icon(Icons.comment),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        filled: true, fillColor: Colors.white,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Chưa nhập nội dung';
        return null;
      },
    );
  }

  Widget nutGui() {
    return Center(
      child: ElevatedButton.icon(
        icon: const Icon(Icons.send),
        label: const Text('Gửi phản hồi', style: TextStyle(fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 176, 104, 45),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: xuLyGui, 
      ),
    );
  }

  Widget hienThiKetQua() {
    // Nếu biến ketQua chưa có dữ liệu (null) thì ẩn widget này đi
    if (ketQua == null) return const SizedBox();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green),
      ),
      child: Text(
        ketQua!, 
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 16, color: Colors.green),
      ),
    );
  }

  void xuLyGui() {
    if (formKey.currentState!.validate()) {
      setState(() {
        ketQua = "Cảm ơn bạn ${txtTen.text}\n"
                 "Đánh giá: $soSao sao\n"
                 "Nội dung: ${txtGopY.text}";
      });
    }
  }
}