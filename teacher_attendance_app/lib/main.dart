import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const TeacherAttendanceApp());
}

class TeacherAttendanceApp extends StatelessWidget {
  const TeacherAttendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hoca Yoklama App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}