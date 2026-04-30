import 'package:mongo_dart/mongo_dart.dart';

/// Represents a course in the system.
class CourseModel {
  CourseModel({
    required this.courseName,
    required this.doctorId,
    this.id,
    this.students = const [],
    this.schedule = const [],
  });

  /// Creates a CourseModel from a MongoDB document.
  factory CourseModel.fromMap(Map<String, dynamic> map) {
    return CourseModel(
      id: (map['_id'] as ObjectId?)?.toHexString(),
      courseName: map['course_name'] as String? ?? '',
      doctorId: map['doctor_id'] as String? ?? '',
      students: List<String>.from(map['students'] as List? ?? []),
      schedule: (map['schedule'] as List? ?? [])
          .map((e) => Map<String, String>.from(e as Map))
          .toList(),
    );
  }

  final String? id;
  final String courseName;
  final String doctorId;
  final List<String> students; // List of student IDs
  final List<Map<String, String>> schedule; // [{day: 'Monday', time: '10:00'}]

  /// Converts this model to a MongoDB-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'course_name': courseName,
      'doctor_id': doctorId,
      'students': students,
      'schedule': schedule,
    };
  }

  /// Returns a JSON-friendly map with the id field.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_name': courseName,
      'doctor_id': doctorId,
      'students': students,
      'schedule': schedule,
    };
  }
}
