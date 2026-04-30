import 'package:mongo_dart/mongo_dart.dart';

/// Represents an attendance record for a student in a course.
class AttendanceModel {
  AttendanceModel({
    required this.studentId,
    required this.courseId,
    required this.date,
    required this.status,
    required this.markedBy,
    this.id,
  });

  /// Creates an AttendanceModel from a MongoDB document.
  factory AttendanceModel.fromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      id: (map['_id'] as ObjectId?)?.toHexString(),
      studentId: map['student_id'] as String? ?? '',
      courseId: map['course_id'] as String? ?? '',
      date: DateTime.tryParse(map['date'] as String? ?? '') ?? DateTime.now(),
      status: map['status'] as String? ?? 'absent',
      markedBy: map['marked_by'] as String? ?? '',
    );
  }

  final String? id;
  final String studentId;
  final String courseId;
  final DateTime date;
  final String status; // present | absent | late
  final String markedBy; // doctor ID who marked

  /// Converts this model to a MongoDB-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'student_id': studentId,
      'course_id': courseId,
      'date': date.toIso8601String(),
      'status': status,
      'marked_by': markedBy,
    };
  }

  /// Returns a JSON-friendly map with the id field.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': studentId,
      'course_id': courseId,
      'date': date.toIso8601String(),
      'status': status,
      'marked_by': markedBy,
    };
  }
}
