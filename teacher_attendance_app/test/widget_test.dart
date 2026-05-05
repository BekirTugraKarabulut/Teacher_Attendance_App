import 'package:flutter_test/flutter_test.dart';

import 'package:teacher_attendance_app/main.dart';

void main() {
  testWidgets('TeacherAttendanceApp starts', (WidgetTester tester) async {
    await tester.pumpWidget(const TeacherAttendanceApp());

    expect(find.text('Hoca Girişi'), findsOneWidget);
  });
}