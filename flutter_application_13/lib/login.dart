import 'package:flutter/material.dart';
import 'model/user.dart';
import 'api.dart';

class AuthProvider {
  static String? token;
  static User? user;
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final key = GlobalKey<FormState>();
  final user = TextEditingController();
  final pass = TextEditingController();

  bool load = false;
  bool show = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng nhập hệ thống")),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: key,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person_pin, size: 100, color: Colors.blue),
              const SizedBox(height: 30),
              
              TextFormField(
                controller: user,
                decoration: const InputDecoration(
                  labelText: "Tên đăng nhập",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.isEmpty) ? "Chưa nhập tên" : null,
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: pass,
                obscureText: !show,
                decoration: InputDecoration(
                  labelText: "Mật khẩu",
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(show ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => show = !show),
                  ),
                ),
                validator: (v) => (v == null || v.isEmpty) ? "Chưa nhập mật khẩu" : null,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: load ? null : loginSubmit,
                  child: load
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("ĐĂNG NHẬP"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void loginSubmit() async {
    if (key.currentState!.validate()) {
      setState(() => load = true);
      try {
        // Gọi hàm login từ file api.dart
        var res = await login(user.text, pass.text);
        
        AuthProvider.token = res['token'];
        AuthProvider.user = res['user'] as User;

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ProfilePage()),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Lỗi: $e")),
          );
        }
      } finally {
        if (mounted) {
          setState(() => load = false);
        }
      }
    }
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  User? u = AuthProvider.user;

  void logout() {
    AuthProvider.token = null;
    AuthProvider.user = null;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Hồ sơ người dùng"),
          actions: [
            IconButton(icon: const Icon(Icons.logout), onPressed: logout)
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.person), text: "Cá nhân"),
              Tab(icon: Icon(Icons.accessibility), text: "Thể chất"),
              Tab(icon: Icon(Icons.location_on), text: "Địa chỉ"),
              Tab(icon: Icon(Icons.credit_card), text: "Ngân hàng"),
            ],
          ),
        ),
        body: TabBarView(
          children: [tabInfo(), tabBody(), tabAddr(), tabBank()],
        ),
      ),
    );
  }

  Widget tabInfo() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(radius: 50, backgroundImage: NetworkImage(u!.image)),
          const SizedBox(height: 10),
          Text("${u!.firstName} ${u!.lastName}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          item(Icons.email, "Email", u!.email),
          item(Icons.phone, "SĐT", u!.phone),
          item(Icons.cake, "Ngày sinh", u!.birthDate),
          item(Icons.work, "Công việc", u!.company.title),
        ],
      ),
    );
  }

  Widget tabBody() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        item(Icons.height, "Chiều cao", "${u!.height} cm"),
        item(Icons.monitor_weight, "Cân nặng", "${u!.weight} kg"),
        item(Icons.bloodtype, "Nhóm máu", u!.bloodGroup),
        item(Icons.remove_red_eye, "Màu mắt", u!.eyeColor),
        item(Icons.face, "Màu tóc", u!.hair.color),
      ],
    );
  }

  Widget tabAddr() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text("Nhà riêng", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 10),
        item(Icons.home, "Địa chỉ", u!.address.address),
        item(Icons.location_city, "Thành phố", u!.address.city),
        const SizedBox(height: 20),
        const Text("Công ty", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 10),
        item(Icons.business, "Tên cty", u!.company.name),
        item(Icons.map, "Địa chỉ cty", u!.company.address.address),
      ],
    );
  }

  Widget tabBank() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(u!.bank.cardType, style: const TextStyle(color: Colors.white, fontSize: 18)),
                const SizedBox(height: 20),
                Text(u!.bank.cardNumber, style: const TextStyle(color: Colors.white, fontSize: 22, letterSpacing: 2)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("EXP: ${u!.bank.cardExpire}", style: const TextStyle(color: Colors.white)),
                    Text(u!.bank.currency, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 20),
          item(Icons.account_balance, "IBAN", u!.bank.iban),
        ],
      ),
    );
  }

  Widget item(IconData i, String lbl, String val) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: Icon(i, color: Colors.blue),
        title: Text(lbl, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
        subtitle: Text(val, style: const TextStyle(fontSize: 16, color: Colors.black)),
      ),
    );
  }
}