import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../models/entry_model.dart';
import '../services/session_service.dart';

class LiveSessionPage extends StatefulWidget {
  final String sessionId;
  final String sessionToken;

  const LiveSessionPage({
    super.key,
    required this.sessionId,
    required this.sessionToken,
  });

  @override
  State<LiveSessionPage> createState() => _LiveSessionPageState();
}

class _LiveSessionPageState extends State<LiveSessionPage> {
  final SessionService sessionService = SessionService();

  late WebSocketChannel channel;

  Map<String, Entry> studentsMap = {};

  @override
  void initState() {
    super.initState();

    loadInitialEntries();

    channel = sessionService.connectWebSocket(
      widget.sessionToken,
      widget.sessionId,
    );

    channel.stream.listen((message) {
      final data = jsonDecode(message);

      if (data["type"] == "ENTRY_UPDATE") {
        final entry = Entry.fromJson(data);

        setState(() {
          studentsMap[entry.studentId] = entry;
        });
      }
    });
  }

  Future<void> loadInitialEntries() async {
    try {
      final entries = await sessionService.getSessionEntries(widget.sessionId);

      setState(() {
        for (var entry in entries) {
          studentsMap[entry.studentId] = entry;
        }
      });
    } catch (e) {
      debugPrint("Initial entries alınamadı: $e");
    }
  }

  @override
  void dispose() {
    channel.sink.close();
    super.dispose();
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "KATILDI":
        return Colors.green;
      case "DEVAM_EDIYOR":
        return Colors.orange;
      case "KATILMADI":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final students = studentsMap.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Canlı Yoklama"),
      ),
      body: students.isEmpty
          ? const Center(child: Text("Henüz katılım yok"))
          : ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final s = students[index];

          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(
              s.name.isNotEmpty ? s.name : "Öğrenci: ${s.studentId}",
            ),
            subtitle: Text("Süre: ${s.totalSeconds} sn"),
            trailing: Text(
              s.status,
              style: TextStyle(
                color: getStatusColor(s.status),
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.red,
        onPressed: () async {
          await sessionService.endSession(widget.sessionId);

          if (!mounted) return;

          Navigator.pop(context);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Yoklama bitirildi")),
          );
        },
        label: const Text("Bitir"),
        icon: const Icon(Icons.stop),
      ),
    );
  }
}