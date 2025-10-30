import 'dart:convert';
import 'package:skillpp_kelas12/models/LoginModel.dart';
import 'package:http/http.dart' as http;

class LoginService {
  static const String URL = 'http://192.168.110.109:8000/api';
  static Future<Map<String, dynamic>> login(LoginModel logindata) async {
    try {
      final response = await http.post(
        Uri.parse('$URL/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(logindata.toJson()),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {'success': true, 'message': 'Login Berhasil', 'data': '$data'};
      } else {
        final error = jsonDecode(response.body);
        return {'message': 'Username atau password salah : $error'};
      }
    } catch (e) {
      return {'message': 'Connection error : $e'};
    }
  }
}
