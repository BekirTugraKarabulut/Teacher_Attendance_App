import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'storage_service.dart';

class AuthService {
  final StorageService storageService = StorageService();

  Future<bool> login(String email, String password) async {

    final url = Uri.parse("${ApiConstants.baseUrl}/auth/login");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["user"]["role"] != "teacher") {
        return false;
      }
      await storageService.saveToken(data["token"]);

      return true;
    }

    return false;
  }

  Future<bool> registerTeacher({
    required String name,
    required String email,
    required String password,
    required String department,
  }) async {
    final url = Uri.parse("${ApiConstants.baseUrl}/auth/register/teacher");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
        "department": department,
      }),
    );

    return response.statusCode == 201;
  }

  Future<bool> verifyCode(String email, String code) async {
    final url = Uri.parse("${ApiConstants.baseUrl}/auth/verify");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "code": code,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await storageService.saveToken(data["token"]);
      return true;
    }

    return false;
  }
}