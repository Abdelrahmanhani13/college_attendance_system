/// Frontend course model.
class CourseModel {
  CourseModel({
    required this.id,
    required this.courseName,
    required this.doctorId,
    this.students = const [],
    this.schedule = const [],
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] as String? ?? '',
      courseName: json['course_name'] as String? ?? '',
      doctorId: json['doctor_id'] as String? ?? '',
      students: List<String>.from(json['students'] as List? ?? []),
      schedule: (json['schedule'] as List? ?? [])
          .map((e) => Map<String, String>.from(e as Map))
          .toList(),
    );
  }

  final String id;
  final String courseName;
  final String doctorId;
  final List<String> students;
  final List<Map<String, String>> schedule;
}
