import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  final String? title;
  const RegisterPage({super.key, this.title});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();
  final txtPass = TextEditingController(); 
  
  bool hienPass = false; 
  bool hienPass2 = false; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.title ?? 'Form Đăng ký'),
        backgroundColor: const Color(0xFF4A5BA6),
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
            const SizedBox(height: 20),
            itemTen(),      
            const SizedBox(height: 20),
            itemEmail(),
            const SizedBox(height: 20),
            itemPass(),     // Ô pass 
            const SizedBox(height: 20),
            itemPass2(),    // Ô pass xác nhận
            const SizedBox(height: 30),
            nutDangKy(),
          ],
        ),
      ),
    );
  }


  Widget itemTen() {
    return TextFormField(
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

  Widget itemEmail() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: 'Email',
        prefixIcon: const Icon(Icons.email_outlined),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        filled: true, fillColor: Colors.white,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Chưa nhập email';
        if (!value.contains('@')) return 'Email sai định dạng';
        return null;
      },
    );
  }

  Widget itemPass() {
    return TextFormField(
      controller: txtPass, 
      obscureText: !hienPass, 
      decoration: InputDecoration(
        labelText: 'Mật khẩu',
        prefixIcon: const Icon(Icons.lock_outline),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        filled: true, fillColor: Colors.white,
        // Nút mắt
        suffixIcon: IconButton(
          icon: Icon(hienPass ? Icons.visibility : Icons.visibility_off),
          onPressed: () {
            setState(() {
              hienPass = !hienPass; // Đảo trạng thái
            });
          },
        ),
      ),
      validator: (value) {
        if (value == null || value.length < 6) return 'Mật khẩu ngắn quá';
        return null;
      },
    );
  }

  Widget itemPass2() {
    return TextFormField(
      obscureText: !hienPass2, 
      decoration: InputDecoration(
        labelText: 'Nhập lại mật khẩu',
        prefixIcon: const Icon(Icons.lock_outline),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        filled: true, fillColor: Colors.white,
        suffixIcon: IconButton(
          icon: Icon(hienPass2 ? Icons.visibility : Icons.visibility_off),
          onPressed: () {
            setState(() {
              hienPass2 = !hienPass2;
            });
          },
        ),
      ),
      validator: (value) {
        if (value != txtPass.text) return 'Mật khẩu không khớp';
        return null;
      },
    );
  }

  Widget nutDangKy() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4A5BA6),
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          if (formKey.currentState!.validate()) {
            // Thông báo đơn giản
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Đăng ký thành công!')),
            );
          }
        },
        child: const Text('ĐĂNG KÝ', style: TextStyle(fontSize: 16)),
      ),
    );
  }
}