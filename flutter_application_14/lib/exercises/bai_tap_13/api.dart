import 'dart:convert';
import 'package:http/http.dart' as http;
import 'model/user.dart';

Future<Map<String, dynamic>> login(String username, String password) async {
  try {
    print('Đang đăng nhập với username: $username');
    
    // Bước 1: Đăng nhập để lấy token
    final loginResponse = await http.post(
      Uri.parse('https://dummyjson.com/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    print('Login Status code: ${loginResponse.statusCode}');

    if (loginResponse.statusCode == 200) {
      final loginData = jsonDecode(loginResponse.body);
      final token = loginData['accessToken'] ?? loginData['token'];
      
      if (token == null) {
        throw Exception('Không nhận được token từ server');
      }

      print('Token nhận được: ${token.substring(0, 20)}...');

      // Bước 2: Lấy thông tin user đầy đủ bằng token
      final userResponse = await http.get(
        Uri.parse('https://dummyjson.com/auth/me'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      print('User Info Status code: ${userResponse.statusCode}');
      print('User Info Response: ${userResponse.body}');

      if (userResponse.statusCode == 200) {
        final userData = jsonDecode(userResponse.body);
        
        print('=== DATA ĐẦY ĐỦ ===');
        print('Height: ${userData['height']}');
        print('Weight: ${userData['weight']}');
        print('BloodGroup: ${userData['bloodGroup']}');
        print('====================');
        
        final user = User.fromMap(userData);
        
        return {
          'token': token,
          'user': user,
        };
      } else {
        throw Exception('Không thể lấy thông tin user đầy đủ');
      }
    } else {
      try {
        final error = jsonDecode(loginResponse.body);
        throw Exception(error['message'] ?? 'Tên đăng nhập hoặc mật khẩu không đúng');
      } catch (e) {
        throw Exception('Tên đăng nhập hoặc mật khẩu không đúng');
      }
    }
  } on http.ClientException {
    throw Exception('Không thể kết nối đến server. Kiểm tra kết nối internet.');
  } catch (e) {
    if (e.toString().contains('Exception:')) {
      rethrow;
    }
    throw Exception('Lỗi không xác định: ${e.toString()}');
  }
}