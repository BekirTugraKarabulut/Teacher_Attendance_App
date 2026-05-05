class Entry {
  final String sessionId;
  final String studentId;
  final String name;
  final String studentNo;
  final int totalSeconds;
  final String status;

  Entry({
    required this.sessionId,
    required this.studentId,
    required this.name,
    required this.studentNo,
    required this.totalSeconds,
    required this.status,
  });

  factory Entry.fromJson(Map<String, dynamic> json) {
    return Entry(
      sessionId: json["sessionId"] ?? json["session_id"] ?? "",
      studentId: json["studentId"] ?? "",
      name: json["name"] ?? "",
      studentNo: json["studentNo"] ?? json["student_no"] ?? "",
      totalSeconds: json["totalSeconds"] ?? json["total_seconds"] ?? 0,
      status: json["status"] ?? "",
    );
  }
}