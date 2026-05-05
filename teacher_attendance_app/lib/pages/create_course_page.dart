import 'package:flutter/material.dart';
import '../services/course_service.dart';

class CreateCoursePage extends StatefulWidget {
  const CreateCoursePage({super.key});

  @override
  State<CreateCoursePage> createState() => _CreateCoursePageState();
}

class _CreateCoursePageState extends State<CreateCoursePage> {
  final CourseService courseService = CourseService();

  final nameController = TextEditingController();
  final codeController = TextEditingController();
  final descriptionController = TextEditingController();
  final dayController = TextEditingController();
  final timeController = TextEditingController();

  bool isLoading = false;

  Future<void> createCourse() async {
    setState(() {
      isLoading = true;
    });

    final success = await courseService.createCourse(
      name: nameController.text.trim(),
      code: codeController.text.trim(),
      description: descriptionController.text.trim(),
      day: dayController.text.trim(),
      time: timeController.text.trim(),
    );

    setState(() {
      isLoading = false;
    });

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ders başarıyla oluşturuldu")),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ders oluşturulamadı")),
      );
    }
  }

  Widget customTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: const Text("Ders Oluştur"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              customTextField(
                controller: nameController,
                label: "Ders Adı",
                icon: Icons.book,
              ),

              const SizedBox(height: 14),

              customTextField(
                controller: codeController,
                label: "Ders Kodu",
                icon: Icons.code,
              ),

              const SizedBox(height: 14),

              customTextField(
                controller: descriptionController,
                label: "Açıklama",
                icon: Icons.description,
              ),

              const SizedBox(height: 14),

              customTextField(
                controller: dayController,
                label: "Gün",
                icon: Icons.calendar_month,
              ),

              const SizedBox(height: 14),

              customTextField(
                controller: timeController,
                label: "Saat",
                icon: Icons.access_time,
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: isLoading ? null : createCourse,
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : const Text("Ders Oluştur"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}