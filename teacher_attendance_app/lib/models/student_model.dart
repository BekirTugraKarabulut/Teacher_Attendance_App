class Student {
  final String id;
  final String name;
  final String email;
  final String studentNo;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.studentNo,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      studentNo: json['student_no'],
    );
  }
}