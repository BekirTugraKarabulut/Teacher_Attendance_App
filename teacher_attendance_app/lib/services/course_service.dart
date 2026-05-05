import 'dart:convert';
import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import '../models/course_model.dart';
import '../models/student_model.dart';
import 'storage_service.dart';

class CourseService {
  final StorageService storageService = StorageService();

  Future<List<Course>> getCourses() async {
    final token = await storageService.getToken();

    final url = Uri.parse("${ApiConstants.baseUrl}/api/courses");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List list = data["courses"];

      return list.map((e) => Course.fromJson(e)).toList();
    } else {
      throw Exception("Dersler alınamadı");
    }
  }

  Future<bool> createCourse({
    required String name,
    required String code,
    required String description,
    required String day,
    required String time,
  }) async {
    final token = await storageService.getToken();

    final url = Uri.parse("${ApiConstants.baseUrl}/api/courses");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "name": name,
        "code": code,
        "description": description,
        "schedule": {
          "day": day,
          "time": time,
        },
      }),
    );

    return response.statusCode == 201;
  }


  Future<List<Student>> getStudents(String courseId) async {
    final token = await storageService.getToken();

    final url = Uri.parse("${ApiConstants.baseUrl}/api/courses/$courseId/students");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List list = data["students"];

      return list.map((e) => Student.fromJson(e)).toList();
    } else {
      throw Exception("Öğrenciler alınamadı");
    }
  }

  Future<bool> addStudent(String courseId, String email) async {
    final token = await storageService.getToken();

    final url = Uri.parse("${ApiConstants.baseUrl}/api/courses/$courseId/students");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"email": email}),
    );

    return response.statusCode == 201;
  }

}