import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../constants/api_constants.dart';
import '../models/entry_model.dart';
import 'storage_service.dart';

class SessionService {
  final StorageService storageService = StorageService();

  Future<Map<String, dynamic>?> startSession(String courseId) async {
    final token = await storageService.getToken();

    final url = Uri.parse("${ApiConstants.baseUrl}/api/sessions/start");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "courseId": courseId,
        "minDuration": 30,
        "gracePeriod": 5,
      }),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    }

    return null;
  }

  WebSocketChannel connectWebSocket(String token, String sessionId) {
    final url = "${ApiConstants.wsUrl}/ws?token=$token&sessionId=$sessionId";

    return WebSocketChannel.connect(Uri.parse(url));
  }

  Future<void> endSession(String sessionId) async {
    final token = await storageService.getToken();

    final url = Uri.parse("${ApiConstants.baseUrl}/api/sessions/$sessionId/end");

    await http.post(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }

  Future<List<Entry>> getSessionEntries(String sessionId) async {
    final token = await storageService.getToken();

    final url = Uri.parse("${ApiConstants.baseUrl}/api/sessions/$sessionId/entries");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data["entries"];

      return list.map((e) => Entry.fromJson(e)).toList();
    } else {
      throw Exception("Katılım listesi alınamadı");
    }
  }


}