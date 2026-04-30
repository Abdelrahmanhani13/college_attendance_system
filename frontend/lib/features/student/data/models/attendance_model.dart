/// Frontend attendance record model.
class AttendanceModel {
  AttendanceModel({
    required this.id,
    required this.studentId,
    required this.courseId,
    required this.date,
    required this.status,
    required this.markedBy,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      id: json['id'] as String? ?? '',
      studentId: json['student_id'] as String? ?? '',
      courseId: json['course_id'] as String? ?? '',
      date: json['date'] as String? ?? '',
      status: json['status'] as String? ?? 'absent',
      markedBy: json['marked_by'] as String? ?? '',
    );
  }

  final String id;
  final String studentId;
  final String courseId;
  final String date;
  final String status; // present | absent | late
  final String markedBy;
}
