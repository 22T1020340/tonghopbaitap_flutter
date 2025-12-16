import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BMIPage(title: 'Tính BMI'),
  ));
}

class BMIPage extends StatefulWidget {
  final String? title;
  const BMIPage({super.key, this.title});

  @override
  State<BMIPage> createState() => _BMIPageState();
}

class _BMIPageState extends State<BMIPage> {
  final formKey = GlobalKey<FormState>();
  final txtChieuCao = TextEditingController();
  final txtCanNang = TextEditingController();
  
  double? chiSo; 
  String ketQua = ""; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.title ?? 'Tính BMI'),
        backgroundColor: const Color.fromARGB(255, 12, 63, 44),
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
            const SizedBox(height: 40),
            itemChieuCao(),   
            const SizedBox(height: 20),
            itemCanNang(),    
            const SizedBox(height: 30),
            nutTinh(),       
            const SizedBox(height: 20),
            hienThiKetQua(),  
          ],
        ),
      ),
    );
  }

  Widget itemChieuCao() {
    return TextFormField(
      controller: txtChieuCao,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: 'Chiều cao (m)',
        hintText: 'Ví dụ: 1.75',
        prefixIcon: const Icon(Icons.height),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Chưa nhập chiều cao';
        if (double.tryParse(value) == null) return 'Phải nhập số nhé';
        return null;
      },
    );
  }

  Widget itemCanNang() {
    return TextFormField(
      controller: txtCanNang,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: 'Cân nặng (kg)',
        hintText: 'Ví dụ: 65',
        prefixIcon: const Icon(Icons.monitor_weight),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Chưa nhập cân nặng';
        if (double.tryParse(value) == null) return 'Phải nhập số nhé';
        return null;
      },
    );
  }

  Widget nutTinh() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.calculate),
        label: const Text('TÍNH BMI', style: TextStyle(fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 12, 63, 44),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: hamTinhToan, 
      ),
    );
  }

  Widget hienThiKetQua() {
    if (chiSo == null) {
      return const SizedBox(); 
    }

    return Column(
      children: [
        Text(
          "BMI: ${chiSo!.toStringAsFixed(2)}",
          style: const TextStyle(
            fontSize: 24, 
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 12, 63, 44),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Phân loại: $ketQua",
          style: const TextStyle(fontSize: 18, color: Colors.black87),
        ),
      ],
    );
  }

  void hamTinhToan() {
    if (formKey.currentState!.validate()) {
      double cao = double.parse(txtChieuCao.text);
      double nang = double.parse(txtCanNang.text);

      setState(() {
        chiSo = nang / (cao * cao);

        if (chiSo! < 18.5) {
          ketQua = "Thiếu cân";
        } else if (chiSo! < 24.9) {
          ketQua = "Bình thường";
        } else if (chiSo! < 29.9) {
          ketQua = "Thừa cân";
        } else {
          ketQua = "Béo phì";
        }
      });
    }
  }
}