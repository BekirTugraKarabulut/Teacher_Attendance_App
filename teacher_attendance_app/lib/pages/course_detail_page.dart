import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/course_service.dart';
import 'live_session_page.dart';
import '../services/session_service.dart';

class CourseDetailPage extends StatefulWidget {
  final String courseId;
  final String courseName;

  const CourseDetailPage({
    super.key,
    required this.courseId,
    required this.courseName,
  });

  @override
  State<CourseDetailPage> createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends State<CourseDetailPage> {
  final CourseService courseService = CourseService();
  final SessionService sessionService = SessionService();

  late Future<List<Student>> studentsFuture;

  final emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    studentsFuture = courseService.getStudents(widget.courseId);
  }

  void refreshStudents() {
    setState(() {
      studentsFuture = courseService.getStudents(widget.courseId);
    });
  }

  Future<void> addStudent() async {
    final success = await courseService.addStudent(
      widget.courseId,
      emailController.text.trim(),
    );

    if (success) {
      emailController.clear();
      refreshStudents();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Öğrenci eklendi")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Eklenemedi")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.courseName),
        centerTitle: true,
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      hintText: "Öğrenci e-postası",
                    ),
                  ),
                ),
                IconButton(
                  onPressed: addStudent,
                  icon: const Icon(Icons.add, color: Colors.indigo),
                )
              ],
            ),
          ),

          const Divider(),

          Expanded(
            child: FutureBuilder<List<Student>>(
              future: studentsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(child: Text("Hata"));
                }

                final students = snapshot.data ?? [];

                if (students.isEmpty) {
                  return const Center(child: Text("Öğrenci yok"));
                }

                return ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final s = students[index];

                    return ListTile(
                      leading: const Icon(Icons.person),
                      title: Text(s.name),
                      subtitle: Text("${s.email} • ${s.studentNo}"),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  final data = await sessionService.startSession(widget.courseId);

                  if (data != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LiveSessionPage(
                          sessionId: data["sessionId"],
                          sessionToken: data["token"],
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Yoklama başlatılamadı")),
                    );
                  }
                },
                child: const Text("Yoklamayı Başlat"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}